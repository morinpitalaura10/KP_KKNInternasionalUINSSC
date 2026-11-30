'use client';

import React, { useState, useEffect, useCallback, useRef } from 'react';
import { ShieldCheck, RefreshCw, CheckCircle2 } from 'lucide-react';

interface SliderPuzzleCaptchaProps {
  onSuccess: () => void;
  onReset?: () => void;
  onEnter?: () => void;
}

export default function SliderPuzzleCaptcha({
  onSuccess,
  onReset,
  onEnter,
}: SliderPuzzleCaptchaProps) {
  const [num1, setNum1] = useState(6);
  const [num2, setNum2] = useState(4);
  const [operator, setOperator] = useState<'+' | '-'>('+');
  const [userAnswer, setUserAnswer] = useState('');
  const [isVerified, setIsVerified] = useState(false);

  // Gunakan ref agar perubahan fungsi prop dari parent tidak memicu re-render / acak ulang
  const onSuccessRef = useRef(onSuccess);
  onSuccessRef.current = onSuccess;
  const onResetRef = useRef(onReset);
  onResetRef.current = onReset;

  const generateCaptcha = useCallback(() => {
    const isPlus = Math.random() > 0.25; // 75% penjumlahan, 25% pengurangan
    const n1 = Math.floor(Math.random() * 12) + 2; // 2 - 13
    const n2 = Math.floor(Math.random() * 9) + 1;  // 1 - 9

    if (isPlus) {
      setNum1(n1);
      setNum2(n2);
      setOperator('+');
    } else {
      setNum1(Math.max(n1, n2));
      setNum2(Math.min(n1, n2));
      setOperator('-');
    }

    setUserAnswer('');
    setIsVerified(false);
    if (onResetRef.current) onResetRef.current();
  }, []);

  // Soal HANYA dibuat 1 kali saat komponen pertama kali dimuat di layar (mount)
  useEffect(() => {
    generateCaptcha();
  }, [generateCaptcha]);

  const handleChange = (e: React.ChangeEvent<HTMLInputElement>) => {
    const val = e.target.value.trim();
    setUserAnswer(val);

    const parsed = parseInt(val, 10);
    const correctAnswer = operator === '+' ? num1 + num2 : num1 - num2;

    if (!isNaN(parsed) && parsed === correctAnswer) {
      setIsVerified(true);
      if (onSuccessRef.current) onSuccessRef.current();
    } else {
      if (isVerified) {
        setIsVerified(false);
        if (onResetRef.current) onResetRef.current();
      }
    }
  };

  return (
    <div
      className={`w-full max-w-[320px] mx-auto rounded-xl border p-2.5 transition-all font-sans ${
        isVerified
          ? 'bg-emerald-50/90 border-emerald-400 shadow-sm'
          : 'bg-slate-50 border-slate-200 shadow-xs'
      }`}
    >
      {/* Header */}
      <div className="flex items-center justify-between pb-1.5 mb-2 border-b border-slate-200/80 text-[11px] font-bold text-slate-700">
        <span className="flex items-center gap-1.5 text-[#0E4A3E]">
          <ShieldCheck className="w-3.5 h-3.5 text-[#0E4A3E]" />
          Verifikasi Keamanan
        </span>
        <button
          type="button"
          onClick={generateCaptcha}
          title="Ganti Soal Matematika"
          className="text-slate-400 hover:text-[#0E4A3E] transition-colors p-1 rounded-md hover:bg-slate-200/60 cursor-pointer flex items-center gap-1 text-[10px]"
        >
          <RefreshCw className="w-3 h-3" />
          Acak Soal
        </button>
      </div>

      {/* Math Input Box */}
      <div className="flex items-center gap-2">
        {/* Soal Matematika */}
        <div className="bg-[#0E4A3E] text-white font-extrabold px-3 py-1.5 rounded-lg text-sm sm:text-base tracking-widest flex items-center justify-center min-w-[76px] shadow-inner font-mono select-none">
          {num1} {operator} {num2} =
        </div>

        {/* Input Jawaban */}
        <div className="relative flex-1">
          <input
            type="text"
            inputMode="numeric"
            pattern="[0-9]*"
            value={userAnswer}
            onChange={handleChange}
            onKeyDown={(e) => {
              if (e.key === 'Enter') {
                e.preventDefault();
                if (onEnter) onEnter();
              }
            }}
            placeholder="Jawaban..."
            className={`w-full py-1.5 px-3 text-xs sm:text-sm font-semibold rounded-lg border outline-none transition-all ${
              isVerified
                ? 'bg-emerald-100/70 border-emerald-500 text-emerald-900 font-bold'
                : 'bg-white border-slate-300 focus:border-[#0E4A3E] focus:ring-1 focus:ring-[#0E4A3E] text-slate-800'
            }`}
          />
          {isVerified && (
            <div className="absolute right-2.5 top-1/2 -translate-y-1/2 flex items-center text-emerald-600 animate-in zoom-in-75 duration-150">
              <CheckCircle2 className="w-4 h-4" />
            </div>
          )}
        </div>
      </div>

      {/* Status Bawah */}
      <div className="mt-1.5 flex items-center justify-between text-[10px]">
        {isVerified ? (
          <span className="text-emerald-700 font-semibold flex items-center gap-1">
            <CheckCircle2 className="w-3 h-3 text-emerald-600" />
            Terverifikasi, silakan klik tombol Login
          </span>
        ) : (
          <span className="text-slate-500 font-normal">
            Ketik hasil hitungan di atas untuk verifikasi
          </span>
        )}
      </div>
    </div>
  );
}
