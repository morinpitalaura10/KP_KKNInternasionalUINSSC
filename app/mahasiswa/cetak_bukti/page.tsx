'use client';

import React, { useEffect, useState } from 'react';
import Link from 'next/link';
import {
  ArrowLeft,
  Download,
  Printer,
  RefreshCw,
  ShieldCheck,
  FileText,
  CheckCircle2,
  Clock,
  AlertTriangle,
} from 'lucide-react';
import { HeroBanner } from '@/components/ui';

interface BuktiData {
  idPendaftaran: number;
  nim: string;
  nama: string;
  email: string;
  fakultas: string;
  prodi: string;
  semester: number;
  ipk: number;
  totalSks: number;
  noHp: string;
  jenisKelamin: string;
  tempatLahir: string;
  tanggalLahir: string;
  alamat: string;
  ukuranKaos: string;
  golonganDarah: string;
  namaPeriode: string;
  tahunPeriode: number;
  statusPendaftaran: string;
  tanggalDaftar: string;
  ketuaLp2m: string;
  dokumen: {
    id_dokumen: number;
    nama_persyaratan: string;
    status: string;
    file_path: string;
  }[];
}

const STATUS_LABEL_MAP: Record<string, string> = {
  Draft: 'Draft (Belum Dikirim)',
  Menunggu_Verifikasi: 'Menunggu Verifikasi Berkas',
  Perbaikan_Dokumen: 'Perbaikan Dokumen',
  Verifikasi_Dokumen: 'Berkas Terverifikasi (Siap Wawancara)',
  Wawancara: 'Tahap Wawancara',
  Lolos: 'Lolos Seleksi',
  Tidak_Lolos: 'Tidak Lolos Seleksi',
};

export default function CetakBuktiPendaftaranPage() {
  const [isLoading, setIsLoading] = useState(true);
  const [isGeneratingPdf, setIsGeneratingPdf] = useState(false);
  const [bukti, setBukti] = useState<BuktiData | null>(null);
  const [errorMsg, setErrorMsg] = useState<string | null>(null);

  useEffect(() => {
    async function loadData() {
      let userId: string | null = null;
      if (typeof window !== 'undefined') {
        const stored = localStorage.getItem('currentUser');
        if (stored) {
          try {
            const parsed = JSON.parse(stored);
            userId = String(parsed.id_user || parsed.id || '');
          } catch {
            // ignore
          }
        }
      }

      if (!userId) {
        setErrorMsg('Sesi login tidak ditemukan. Silakan login ulang.');
        setIsLoading(false);
        return;
      }

      try {
        const [initRes, dashRes] = await Promise.all([
          fetch(`/api/mahasiswa/form-init?userId=${userId}`),
          fetch(`/api/mahasiswa/dashboard?userId=${userId}`),
        ]);
        const initJson = await initRes.json();
        const dashJson = await dashRes.json();

        if (!initJson.success || !initJson.data?.existingPendaftaran) {
          setErrorMsg('Anda belum memiliki data pendaftaran pada periode aktif.');
          setIsLoading(false);
          return;
        }

        const { student, activePeriode, existingPendaftaran } = initJson.data;
        const dashDocs = dashJson.success && Array.isArray(dashJson.data?.dokumen)
          ? dashJson.data.dokumen
          : [];

        setBukti({
          idPendaftaran: existingPendaftaran.id_pendaftaran,
          nim: student.nim || '-',
          nama: student.nama || '-',
          email: student.email || '-',
          fakultas: student.fakultas || '-',
          prodi: student.prodi || '-',
          semester: student.semester || 0,
          ipk: Number(existingPendaftaran.ipk || student.ipk || 0),
          totalSks: Number(existingPendaftaran.total_sks || 0),
          noHp: existingPendaftaran.no_hp || student.no_hp || '-',
          jenisKelamin: existingPendaftaran.jenis_kelamin === 'L' ? 'Laki-laki' : 'Perempuan',
          tempatLahir: existingPendaftaran.tempat_lahir || student.tempat_lahir || '-',
          tanggalLahir: existingPendaftaran.tanggal_lahir || student.tanggal_lahir || '-',
          alamat: existingPendaftaran.alamat || student.alamat || '-',
          ukuranKaos: existingPendaftaran.ukuran_kaos || '-',
          golonganDarah: existingPendaftaran.golongan_darah || '-',
          namaPeriode: activePeriode?.nama_periode || 'KKN Internasional',
          tahunPeriode: activePeriode?.tahun || new Date().getFullYear(),
          statusPendaftaran:
            STATUS_LABEL_MAP[existingPendaftaran.status_pendaftaran] ||
            existingPendaftaran.status_pendaftaran ||
            'Terdaftar',
          tanggalDaftar: new Date().toLocaleDateString('id-ID', {
            day: 'numeric',
            month: 'long',
            year: 'numeric',
          }),
          ketuaLp2m: 'Dr. Faqiuddin Abdul Kodir, MA',
          dokumen: dashDocs,
        });
      } catch (err) {
        console.error('Gagal memuat bukti pendaftaran:', err);
        setErrorMsg('Gagal memuat data pendaftaran dari server.');
      } finally {
        setIsLoading(false);
      }
    }

    loadData();
  }, []);

  const fetchLogoBase64 = async (): Promise<string> => {
    try {
      const res = await fetch('/uinssc.png');
      if (!res.ok) return '';
      const blob = await res.blob();
      return new Promise((resolve) => {
        const reader = new FileReader();
        reader.onloadend = () => resolve((reader.result as string) || '');
        reader.onerror = () => resolve('');
        reader.readAsDataURL(blob);
      });
    } catch {
      return '';
    }
  };

  const handleDownloadPdf = async () => {
    if (!bukti) return;
    setIsGeneratingPdf(true);
    try {
      const { jsPDF } = await import('jspdf');
      const logoBase64 = await fetchLogoBase64();
      const pdf = new jsPDF({ orientation: 'portrait', unit: 'mm', format: 'a4' });

      const regNumber = `REG-${String(bukti.idPendaftaran).padStart(4, '0')}/LP2M/KKN-INT/${bukti.tahunPeriode}`;

      if (logoBase64) {
        try {
          pdf.addImage(logoBase64, 'PNG', 18, 14, 24, 24);
        } catch {
          // ignore logo error
        }
      }

      pdf.setFont('times', 'bold');
      pdf.setFontSize(11);
      pdf.setTextColor(15, 23, 42);
      pdf.text('KEMENTERIAN AGAMA REPUBLIK INDONESIA', 118, 17.5, { align: 'center' });
      pdf.setFontSize(11.5);
      pdf.text('UNIVERSITAS ISLAM NEGERI SIBER SYEKH NURJATI CIREBON', 118, 23, { align: 'center' });
      pdf.setFontSize(11);
      pdf.text('LEMBAGA PENELITIAN DAN PENGABDIAN MASYARAKAT', 118, 28.5, { align: 'center' });

      pdf.setFont('times', 'normal');
      pdf.setFontSize(8.5);
      pdf.setTextColor(30, 41, 59);
      pdf.text('Alamat: Jl. Perjuangan ByPass Sunyaragi Cirebon 45132', 118, 33, { align: 'center' });
      pdf.text('Telepon (0231) 481264 Faksimili (0231) 489926', 118, 37, { align: 'center' });
      pdf.setFontSize(8);
      pdf.text('Website: www.lp2m.uinssc.ac.id Email: lp2m@uinssc.ac.id', 118, 41, { align: 'center' });

      pdf.setDrawColor(0, 0, 0);
      pdf.setLineWidth(0.85);
      pdf.line(18, 44, 192, 44);
      pdf.setLineWidth(0.25);
      pdf.line(18, 45.3, 192, 45.3);

      pdf.setFont('times', 'bold');
      pdf.setFontSize(12);
      pdf.setTextColor(15, 23, 42);
      pdf.text('SURAT BUKTI PENDAFTARAN PESERTA', 105, 54, { align: 'center' });
      pdf.setFontSize(10);
      pdf.text(`PROGRAM KULIAH KERJA NYATA (KKN) INTERNASIONAL TAHUN ${bukti.tahunPeriode}`, 105, 59.5, { align: 'center' });
      pdf.setFontSize(9.5);
      pdf.setTextColor(14, 74, 62);
      pdf.text(`NOMOR REGISTRASI: ${regNumber}`, 105, 65.5, { align: 'center' });

      pdf.setFont('times', 'normal');
      pdf.setFontSize(10);
      pdf.setTextColor(30, 41, 59);
      const intro = `Menerangkan bahwa mahasiswa di bawah ini telah resmi terdaftar sebagai calon peserta pada penyelenggaraan ${bukti.namaPeriode} Universitas Islam Negeri Siber Syekh Nurjati Cirebon dengan rincian data sebagai berikut:`;
      pdf.text(pdf.splitTextToSize(intro, 174), 18, 75);

      pdf.setFillColor(248, 250, 252);
      pdf.setDrawColor(203, 213, 225);
      pdf.roundedRect(18, 88, 174, 76, 3, 3, 'FD');

      const rows: [string, string][] = [
        ['Nama Lengkap', `: ${bukti.nama.toUpperCase()}`],
        ['NIM', `: ${bukti.nim}`],
        ['Fakultas / Program Studi', `: ${bukti.fakultas} / ${bukti.prodi}`],
        ['Semester / IPK / SKS', `: Semester ${bukti.semester} | IPK ${bukti.ipk.toFixed(2)} | ${bukti.totalSks} SKS`],
        ['No. HP / Email', `: ${bukti.noHp} / ${bukti.email}`],
        ['Ukuran Kaos / Gol. Darah', `: ${bukti.ukuranKaos} / ${bukti.golonganDarah}`],
        ['Periode Pendaftaran', `: ${bukti.namaPeriode} (${bukti.tahunPeriode})`],
        ['Status Pendaftaran', `: ${bukti.statusPendaftaran}`],
      ];

      rows.forEach(([label, val], idx) => {
        const y = 96 + idx * 8.5;
        pdf.setFont('times', 'bold');
        pdf.setTextColor(71, 85, 105);
        pdf.text(label, 24, y);
        pdf.setFont('times', idx === 0 || idx === 7 ? 'bold' : 'normal');
        pdf.setTextColor(idx === 7 ? 14 : 15, idx === 7 ? 74 : 23, idx === 7 ? 62 : 42);
        pdf.text(pdf.splitTextToSize(val, 108)[0] || val, 78, y);
      });

      const validDocs = bukti.dokumen.filter((d) => d.status === 'Valid').length;
      pdf.setFillColor(221, 242, 232);
      pdf.setDrawColor(14, 74, 62);
      pdf.setLineWidth(0.5);
      pdf.roundedRect(18, 170, 174, 18, 3, 3, 'FD');
      pdf.setFont('times', 'bold');
      pdf.setFontSize(9.5);
      pdf.setTextColor(14, 74, 62);
      pdf.text('KELENGKAPAN BERKAS PERSYARATAN', 105, 177, { align: 'center' });
      pdf.setFontSize(10.5);
      pdf.text(
        `${bukti.dokumen.length} Dokumen Terunggah (${validDocs} Valid / Terverifikasi)`,
        105,
        183.5,
        { align: 'center' }
      );

      pdf.setFont('times', 'normal');
      pdf.setFontSize(9.5);
      pdf.setTextColor(30, 41, 59);
      const note =
        'Surat bukti pendaftaran ini merupakan dokumen sah sebagai tanda keikutsertaan pendaftaran seleksi KKN Internasional UIN Siber Syekh Nurjati Cirebon. Harap simpan surat ini untuk ditunjukkan pada tahapan verifikasi maupun seleksi wawancara.';
      pdf.text(pdf.splitTextToSize(note, 174), 18, 197);

      pdf.setFontSize(10);
      pdf.text(`Cirebon, ${bukti.tanggalDaftar}`, 145, 222, { align: 'center' });
      pdf.setFont('times', 'bold');
      pdf.text('Panitia KKN Internasional LP2M', 145, 228, { align: 'center' });
      pdf.text(bukti.ketuaLp2m, 145, 255, { align: 'center' });

      pdf.save(`Bukti_Pendaftaran_KKN_Internasional_${bukti.nim}.pdf`);
    } catch (err) {
      console.error('Gagal generate PDF bukti pendaftaran:', err);
    } finally {
      setIsGeneratingPdf(false);
    }
  };

  if (isLoading) {
    return (
      <div className="max-w-4xl mx-auto py-16 flex flex-col items-center justify-center text-slate-400 gap-2">
        <RefreshCw className="w-6 h-6 animate-spin text-[#0E4A3E]" />
        <span className="text-xs font-semibold">Menyiapkan surat bukti pendaftaran...</span>
      </div>
    );
  }

  if (errorMsg || !bukti) {
    return (
      <div className="kkn-page-container font-sans">
        <div className="bg-white rounded-3xl border border-slate-200 p-8 sm:p-10 text-center max-w-xl mx-auto space-y-4 shadow-xs">
          <div className="w-14 h-14 rounded-2xl bg-amber-50 border border-amber-200 text-amber-600 flex items-center justify-center mx-auto">
            <FileText className="w-7 h-7" />
          </div>
          <h2 className="text-lg font-extrabold text-slate-800">Bukti Pendaftaran Belum Tersedia</h2>
          <p className="text-xs sm:text-sm text-slate-600">{errorMsg}</p>
          <div className="flex items-center justify-center gap-2 pt-2">
            <Link
              href="/mahasiswa/form_pendaftaran"
              className="inline-flex items-center gap-2 px-5 py-2.5 bg-[#0E4A3E] hover:bg-[#08362d] text-white rounded-full text-xs font-bold"
            >
              Isi Formulir Pendaftaran
            </Link>
            <Link
              href="/mahasiswa/status_pendaftaran"
              className="inline-flex items-center gap-2 px-5 py-2.5 border border-slate-300 text-slate-700 hover:bg-slate-50 rounded-full text-xs font-bold"
            >
              <ArrowLeft className="w-3.5 h-3.5" />
              Kembali
            </Link>
          </div>
        </div>
      </div>
    );
  }

  const regNumber = `REG-${String(bukti.idPendaftaran).padStart(4, '0')}/LP2M/KKN-INT/${bukti.tahunPeriode}`;

  return (
    <div className="kkn-page-container font-sans space-y-6 pb-12">
      <div className="print:hidden space-y-4">
        <HeroBanner
          badgeIcon={<ShieldCheck className="w-3.5 h-3.5 text-[#C0E6D8]" />}
          badgeText="Dokumen Resmi Pendaftaran KKN Internasional"
          title="Surat Bukti Pendaftaran Peserta"
          description="Unduh atau cetak surat bukti resmi keikutsertaan pendaftaran KKN Internasional UIN Siber Syekh Nurjati Cirebon."
          action={
            <div className="shrink-0 flex flex-wrap items-center gap-2 self-start md:self-auto">
              <Link
                href="/mahasiswa/status_pendaftaran"
                className="inline-flex items-center gap-1.5 px-4 py-2.5 bg-white/10 hover:bg-white/20 border border-white/20 text-white rounded-full text-xs font-bold transition-all"
              >
                <ArrowLeft className="w-3.5 h-3.5" />
                <span>Kembali</span>
              </Link>
              <button
                type="button"
                onClick={handleDownloadPdf}
                disabled={isGeneratingPdf}
                className="inline-flex items-center gap-2 px-4 py-2.5 bg-white/15 hover:bg-white/25 border border-white/25 disabled:opacity-60 text-white rounded-full text-xs font-bold transition-all cursor-pointer"
              >
                <Download className="w-4 h-4 text-[#C0E6D8]" />
                <span>{isGeneratingPdf ? 'Menyiapkan PDF...' : 'Unduh Surat (PDF)'}</span>
              </button>
              <button
                type="button"
                onClick={() => window.print()}
                className="inline-flex items-center gap-2 px-4 py-2.5 bg-[#C0E6D8] hover:bg-[#a6d9c6] text-[#0E4A3E] rounded-full text-xs font-extrabold transition-all cursor-pointer shadow-xs"
              >
                <Printer className="w-4 h-4" />
                <span>Cetak Surat</span>
              </button>
            </div>
          }
        />
      </div>

      {/* Printable Official Letter Card */}
      <div
        id="printable-bukti-pendaftaran"
        style={{ fontFamily: "'Times New Roman', Times, serif" }}
        className="max-w-[210mm] mx-auto bg-white p-6 sm:p-12 rounded-2xl border border-slate-200 shadow-sm print:shadow-none print:border-none print:rounded-none print:p-6 print:m-0 print:w-full print:max-w-none text-slate-900 leading-relaxed"
      >
        {/* Kop Surat */}
        <div className="flex items-center gap-4 pb-3">
          <div className="w-20 h-20 sm:w-24 sm:h-24 shrink-0 flex items-center justify-center">
            {/* eslint-disable-next-line @next/next/no-img-element */}
            <img src="/uinssc.png" alt="Logo UINSSC" className="w-20 h-20 sm:w-24 sm:h-24 object-contain" />
          </div>
          <div className="flex-1 text-center pr-2">
            <h3 className="text-xs sm:text-sm font-bold uppercase tracking-wider text-slate-900 leading-tight">
              KEMENTERIAN AGAMA REPUBLIK INDONESIA
            </h3>
            <h2 className="text-sm sm:text-base font-bold uppercase text-slate-900 leading-tight mt-0.5">
              UNIVERSITAS ISLAM NEGERI SIBER SYEKH NURJATI CIREBON
            </h2>
            <h4 className="text-xs sm:text-sm font-bold uppercase text-slate-900 leading-tight mt-0.5">
              LEMBAGA PENELITIAN DAN PENGABDIAN MASYARAKAT
            </h4>
            <p className="text-[10px] sm:text-[11px] text-slate-700 mt-1 leading-tight">
              Alamat: Jl. Perjuangan ByPass Sunyaragi Cirebon 45132
              <br />
              Telepon (0231) 481264 Faksimili (0231) 489926
              <br />
              Website: www.lp2m.uinssc.ac.id Email: lp2m@uinssc.ac.id
            </p>
          </div>
        </div>
        <div className="border-b-[2.5px] border-b-black" />
        <div className="border-b-[0.75px] border-b-black mt-[1.5px] mb-5" />

        {/* Judul */}
        <div className="text-center mb-6 space-y-1">
          <h2 className="text-sm sm:text-base font-black text-slate-900 uppercase underline tracking-wide">
            SURAT BUKTI PENDAFTARAN PESERTA
          </h2>
          <p className="text-xs font-bold text-slate-700 uppercase">
            PROGRAM KULIAH KERJA NYATA (KKN) INTERNASIONAL TAHUN {bukti.tahunPeriode}
          </p>
          <div className="inline-flex items-center gap-1.5 mt-2 px-3.5 py-1 bg-[#DDF2E8] border border-[#9ed4c0] rounded-full text-[11px] font-extrabold text-[#0E4A3E]">
            <ShieldCheck className="w-3.5 h-3.5 text-[#0E4A3E]" />
            <span>NOMOR REGISTRASI: {regNumber}</span>
          </div>
        </div>

        <p className="text-xs sm:text-sm text-slate-800 text-justify mb-4">
          Dengan ini menerangkan bahwa mahasiswa Universitas Islam Negeri Siber Syekh Nurjati Cirebon di bawah ini telah resmi terdaftar sebagai peserta seleksi pada penyelenggaraan{' '}
          <strong>{bukti.namaPeriode}</strong>:
        </p>

        {/* Tabel Data Mahasiswa */}
        <div className="my-5 p-4 sm:p-5 rounded-xl bg-slate-50 border border-slate-300">
          <table className="w-full text-xs sm:text-sm text-slate-800 border-collapse">
            <tbody>
              <tr className="border-b border-slate-200">
                <td className="py-2 font-bold text-slate-600 w-44">Nama Lengkap</td>
                <td className="py-2 font-black text-slate-900 uppercase">: {bukti.nama}</td>
              </tr>
              <tr className="border-b border-slate-200">
                <td className="py-2 font-bold text-slate-600">NIM</td>
                <td className="py-2 font-bold text-slate-900 font-mono">: {bukti.nim}</td>
              </tr>
              <tr className="border-b border-slate-200">
                <td className="py-2 font-bold text-slate-600">Fakultas / Program Studi</td>
                <td className="py-2 font-semibold text-slate-800">: {bukti.fakultas} / {bukti.prodi}</td>
              </tr>
              <tr className="border-b border-slate-200">
                <td className="py-2 font-bold text-slate-600">Semester / IPK / SKS</td>
                <td className="py-2 text-slate-800">
                  : Semester {bukti.semester} &nbsp;|&nbsp; IPK <strong>{bukti.ipk.toFixed(2)}</strong> &nbsp;|&nbsp; {bukti.totalSks} SKS
                </td>
              </tr>
              <tr className="border-b border-slate-200">
                <td className="py-2 font-bold text-slate-600">No. HP / Email</td>
                <td className="py-2 text-slate-800">: {bukti.noHp} / {bukti.email}</td>
              </tr>
              <tr className="border-b border-slate-200">
                <td className="py-2 font-bold text-slate-600">Periode Penyelenggaraan</td>
                <td className="py-2 font-semibold text-slate-800">
                  : {bukti.namaPeriode} ({bukti.tahunPeriode})
                </td>
              </tr>
              <tr>
                <td className="py-2 font-bold text-slate-600">Status Pendaftaran</td>
                <td className="py-2 font-black text-[#0E4A3E] uppercase">: {bukti.statusPendaftaran}</td>
              </tr>
            </tbody>
          </table>
        </div>

        {/* Ringkasan Berkas */}
        {bukti.dokumen.length > 0 && (
          <div className="my-5">
            <h4 className="text-xs font-bold uppercase text-slate-700 mb-2">
              Daftar Berkas Persyaratan Terunggah ({bukti.dokumen.length} Dokumen)
            </h4>
            <div className="border border-slate-300 rounded-xl overflow-hidden">
              <table className="w-full text-xs text-slate-800 border-collapse">
                <thead className="bg-slate-100 border-b border-slate-300">
                  <tr>
                    <th className="py-2 px-3 text-left w-10">No</th>
                    <th className="py-2 px-3 text-left">Nama Dokumen Persyaratan</th>
                    <th className="py-2 px-3 text-center w-36">Status</th>
                  </tr>
                </thead>
                <tbody className="divide-y divide-slate-200">
                  {bukti.dokumen.map((doc, idx) => (
                    <tr key={doc.id_dokumen || idx}>
                      <td className="py-1.5 px-3 text-center font-bold">{idx + 1}</td>
                      <td className="py-1.5 px-3 font-medium">{doc.nama_persyaratan}</td>
                      <td className="py-1.5 px-3 text-center">
                        <span className="inline-flex items-center gap-1 font-bold text-[11px]">
                          {doc.status === 'Valid' ? (
                            <>
                              <CheckCircle2 className="w-3 h-3 text-emerald-700" />
                              <span className="text-emerald-800">Valid</span>
                            </>
                          ) : doc.status === 'Revisi' ? (
                            <>
                              <AlertTriangle className="w-3 h-3 text-rose-700" />
                              <span className="text-rose-800">Perlu Revisi</span>
                            </>
                          ) : (
                            <>
                              <Clock className="w-3 h-3 text-amber-700" />
                              <span className="text-amber-800">Menunggu</span>
                            </>
                          )}
                        </span>
                      </td>
                    </tr>
                  ))}
                </tbody>
              </table>
            </div>
          </div>
        )}

        <p className="text-xs sm:text-sm text-slate-800 text-justify mb-6">
          Surat bukti pendaftaran ini merupakan tanda keikutsertaan resmi pendaftaran seleksi KKN Internasional UIN Siber Syekh Nurjati Cirebon. Simpan dokumen ini sebagai bukti sah pada tahapan verifikasi administrasi dan seleksi wawancara.
        </p>

        {/* Tanda Tangan */}
        <div className="grid grid-cols-2 gap-8 text-center text-xs text-slate-800 pt-4">
          <div className="flex flex-col items-center justify-center">
            <div className="p-2.5 border border-slate-300 rounded-xl bg-slate-50 flex flex-col items-center">
              <span className="text-[9px] font-bold text-slate-600 uppercase">VALIDASI REGISTRASI DIGITAL</span>
              <span className="text-[10px] font-black text-[#0E4A3E] font-mono mt-1">{regNumber}</span>
              <span className="text-[9px] text-slate-500 mt-0.5">NIM: {bukti.nim}</span>
            </div>
          </div>

          <div className="flex flex-col items-center justify-between min-h-[120px]">
            <div>
              <p className="text-[11px] text-slate-700">Cirebon, {bukti.tanggalDaftar}</p>
              <p className="font-bold mt-1 text-slate-900">Ketua LP2M,</p>
            </div>
            <div className="pt-12">
              <p className="font-bold text-slate-900">{bukti.ketuaLp2m}</p>
            </div>
          </div>
        </div>

        <div className="pt-6 mt-6 border-t border-slate-200 flex justify-between items-center text-[9px] text-slate-400">
          <span>Dicetak resmi dari Sistem KKN Internasional UIN Siber Syekh Nurjati Cirebon</span>
          <span>{regNumber}</span>
        </div>
      </div>
    </div>
  );
}
