import { NextRequest, NextResponse } from 'next/server';
import fs from 'fs/promises';
import path from 'path';

const MIME_TYPES: Record<string, string> = {
  '.pdf': 'application/pdf',
  '.jpg': 'image/jpeg',
  '.jpeg': 'image/jpeg',
  '.png': 'image/png',
  '.webp': 'image/webp',
  '.gif': 'image/gif',
  '.svg': 'image/svg+xml',
  '.doc': 'application/msword',
  '.docx': 'application/vnd.openxmlformats-officedocument.wordprocessingml.document',
  '.xls': 'application/vnd.ms-excel',
  '.xlsx': 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
  '.txt': 'text/plain; charset=utf-8',
};

export async function GET(
  _req: NextRequest,
  context: { params: Promise<{ path: string[] }> }
) {
  try {
    const { path: rawSegments } = await context.params;
    if (!Array.isArray(rawSegments) || rawSegments.length === 0) {
      return NextResponse.json({ success: false, message: 'Path berkas tidak valid' }, { status: 400 });
    }

    // Decode URI segments dan cegah path traversal
    const segments = rawSegments.map((seg) => decodeURIComponent(seg));
    if (segments.some((seg) => seg === '..' || seg.includes('/') || seg.includes('\\'))) {
      return NextResponse.json({ success: false, message: 'Akses ditolak' }, { status: 403 });
    }

    const uploadsRoot = path.resolve(process.cwd(), 'public', 'uploads');
    const resolvedPath = path.resolve(uploadsRoot, ...segments);

    // Pastikan path tetap berada di dalam public/uploads
    if (!resolvedPath.startsWith(uploadsRoot + path.sep) && resolvedPath !== uploadsRoot) {
      return NextResponse.json({ success: false, message: 'Akses ditolak' }, { status: 403 });
    }

    const fileBuffer = await fs.readFile(resolvedPath);
    const ext = path.extname(resolvedPath).toLowerCase();
    const contentType = MIME_TYPES[ext] || 'application/octet-stream';
    const fileName = path.basename(resolvedPath);

    return new NextResponse(fileBuffer, {
      status: 200,
      headers: {
        'Content-Type': contentType,
        'Content-Length': String(fileBuffer.byteLength),
        'Content-Disposition': `inline; filename="${encodeURIComponent(fileName)}"`,
        'Cache-Control': 'public, max-age=60, must-revalidate',
      },
    });
  } catch (err: unknown) {
    const code = (err as NodeJS.ErrnoException)?.code;
    if (code === 'ENOENT') {
      return NextResponse.json({ success: false, message: 'Berkas tidak ditemukan' }, { status: 404 });
    }
    console.error('Error serving uploaded file:', err);
    return NextResponse.json({ success: false, message: 'Gagal membaca berkas' }, { status: 500 });
  }
}
