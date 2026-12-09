import { NextResponse } from 'next/server';
import type { NextRequest } from 'next/server';

type ValidRole = 'admin' | 'staff' | 'mahasiswa';

function getValidSessionRole(request: NextRequest): ValidRole | null {
  const userRole = request.cookies.get('user_role')?.value;
  const userSession = request.cookies.get('user_session')?.value;

  if (
    !userRole ||
    (userRole !== 'admin' && userRole !== 'staff' && userRole !== 'mahasiswa') ||
    !userSession
  ) {
    return null;
  }

  try {
    const parsed = JSON.parse(decodeURIComponent(userSession));
    if (!parsed || parsed.role !== userRole || (!parsed.id && !parsed.id_user)) {
      return null;
    }
    return userRole;
  } catch {
    return null;
  }
}

function redirectToRoleDashboard(request: NextRequest, role: ValidRole) {
  return NextResponse.redirect(new URL(`/${role}`, request.url));
}

function redirectToLoginAndClearCookies(request: NextRequest, pathname: string) {
  const loginUrl = new URL('/login', request.url);
  loginUrl.searchParams.set('redirect', pathname);
  const res = NextResponse.redirect(loginUrl);
  res.cookies.set('user_role', '', { path: '/', maxAge: 0 });
  res.cookies.set('user_session', '', { path: '/', maxAge: 0 });
  res.cookies.set('bridge_token', '', { path: '/', maxAge: 0 });
  return res;
}

/**
 * Next.js 16 Proxy (formerly middleware)
 * Protects administrative and authenticated role portals at the edge/server level.
 * - Unauthenticated users accessing protected routes are redirected to /login.
 * - Authenticated users attempting cross-role access (e.g. mahasiswa -> /admin)
 *   are redirected back to their own role dashboard without destroying their session.
 * - Authenticated users visiting /login are redirected to their role dashboard.
 */
export function proxy(request: NextRequest) {
  const { pathname, searchParams } = request.nextUrl;
  const activeRole = getValidSessionRole(request);

  // Protect /admin routes
  if (pathname.startsWith('/admin')) {
    if (!activeRole) {
      return redirectToLoginAndClearCookies(request, pathname);
    }
    if (activeRole !== 'admin') {
      return redirectToRoleDashboard(request, activeRole);
    }
  }

  // Protect /staff routes
  if (pathname.startsWith('/staff')) {
    if (!activeRole) {
      return redirectToLoginAndClearCookies(request, pathname);
    }
    if (activeRole !== 'staff') {
      return redirectToRoleDashboard(request, activeRole);
    }
  }

  // Protect /mahasiswa routes
  if (pathname.startsWith('/mahasiswa')) {
    if (!activeRole) {
      return redirectToLoginAndClearCookies(request, pathname);
    }
    if (activeRole !== 'mahasiswa') {
      return redirectToRoleDashboard(request, activeRole);
    }
  }

  // If already logged in and visiting /login directly, redirect to role dashboard
  if (pathname === '/login' && activeRole) {
    const statusParam = searchParams.get('status');
    if (statusParam !== 'deleted' && statusParam !== 'account_deleted' && statusParam !== 'inactive') {
      return redirectToRoleDashboard(request, activeRole);
    }
  }

  const response = NextResponse.next();

  // Enforce zero cache on protected pages to disable browser bfcache and back/forward leak
  if (
    pathname.startsWith('/admin') ||
    pathname.startsWith('/staff') ||
    pathname.startsWith('/mahasiswa')
  ) {
    response.headers.set('Cache-Control', 'no-store, no-cache, must-revalidate, proxy-revalidate');
    response.headers.set('Pragma', 'no-cache');
    response.headers.set('Expires', '0');
  }

  return response;
}

export const config = {
  matcher: [
    '/',
    '/informasi',
    '/persyaratan',
    '/timeline',
    '/pengumuman/:path*',
    '/admin/:path*',
    '/staff/:path*',
    '/mahasiswa/:path*',
    '/login',
  ],
};
