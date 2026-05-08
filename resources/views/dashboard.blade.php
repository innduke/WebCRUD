@extends('layouts.app')

@section('title', 'Dashboard Overview')

@section('content')
    <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6 lg:gap-10">
        <!-- Total Books -->
        <div
            class="glass-warm p-8 lg:p-10 rounded-[2rem] lg:rounded-[2.5rem] relative overflow-hidden group hover:scale-[1.02] transition-all duration-500">
            <div
                class="absolute -right-6 -top-6 w-32 h-32 bg-primary/5 rounded-full blur-3xl group-hover:bg-primary/10 transition-all duration-500">
            </div>
            <div class="flex items-start justify-between">
                <div>
                    <p class="text-[9px] lg:text-[10px] font-black uppercase tracking-[0.2em] text-primary/40 mb-2">
                        Perpustakaan</p>
                    <h3 class="text-base lg:text-lg font-black text-text/80 mb-4 lg:mb-6">Total Koleksi Buku</h3>
                    <div class="flex items-baseline gap-2">
                        <span
                            class="text-4xl lg:text-5xl font-black text-primary tracking-tighter">{{ number_format($totalBuku) }}</span>
                        <span class="text-[10px] lg:text-xs font-bold text-text/40 tracking-wide uppercase">Eksemplar</span>
                    </div>
                </div>
                <div
                    class="w-12 h-12 lg:w-16 lg:h-16 glass-primary rounded-2xl lg:rounded-3xl flex items-center justify-center text-primary shadow-inner">
                    <svg class="w-6 h-6 lg:w-8 lg:h-8" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2"
                            d="M12 6.253v13m0-13C10.832 5.477 9.246 5 7.5 5S4.168 5.477 3 6.253v13C4.168 18.477 5.754 18 7.5 18s3.332.477 4.5 1.253m0-13C13.168 5.477 14.754 5 16.5 5c1.747 0 3.332.477 4.5 1.253v13C19.832 18.477 18.247 18 16.5 18c-1.746 0-3.332.477-4.5 1.253">
                        </path>
                    </svg>
                </div>
            </div>
        </div>

        <!-- Active Loans -->
        <div
            class="glass-warm p-8 lg:p-10 rounded-[2rem] lg:rounded-[2.5rem] relative overflow-hidden group hover:scale-[1.02] transition-all duration-500">
            <div
                class="absolute -right-6 -top-6 w-32 h-32 bg-secondary/5 rounded-full blur-3xl group-hover:bg-secondary/10 transition-all duration-500">
            </div>
            <div class="flex items-start justify-between">
                <div>
                    <p class="text-[8px] lg:text-[10px] font-black uppercase tracking-[0.2em] text-secondary/40 mb-2">
                        Transaksi</p>
                    <h3 class="text-base lg:text-lg font-black text-text/80 mb-4 lg:mb-6">Buku Dipinjam</h3>
                    <div class="flex items-baseline gap-2">
                        <span
                            class="text-4xl lg:text-5xl font-black text-secondary tracking-tighter">{{ number_format($totalPeminjaman) }}</span>
                        <span class="text-[10px] lg:text-xs font-bold text-text/40 tracking-wide uppercase">Aktif</span>
                    </div>
                </div>
                <div
                    class="w-12 h-12 lg:w-16 lg:h-16 bg-secondary/10 border border-secondary/20 rounded-2xl lg:rounded-3xl flex items-center justify-center text-secondary shadow-inner backdrop-blur-sm">
                    <svg class="w-6 h-6 lg:w-8 lg:h-8" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2"
                            d="M8 7h12m0 0l-4-4m4 4l-4 4m0 6H4m0 0l4 4m-4-4l4-4"></path>
                    </svg>
                </div>
            </div>
        </div>

        <!-- New Members -->
        <div
            class="glass-warm p-8 lg:p-10 rounded-[2rem] lg:rounded-[2.5rem] relative overflow-hidden group hover:scale-[1.02] transition-all duration-500">
            <div
                class="absolute -right-6 -top-6 w-32 h-32 bg-text/5 rounded-full blur-3xl group-hover:bg-text/10 transition-all duration-500">
            </div>
            <div class="flex items-start justify-between">
                <div>
                    <p class="text-[8px] lg:text-[10px] font-black uppercase tracking-[0.2em] text-text/20 mb-2">Keanggotaan
                    </p>
                    <h3 class="text-base lg:text-lg font-black text-text/80 mb-4 lg:mb-6">Anggota Baru</h3>
                    <div class="flex items-baseline gap-2">
                        <span
                            class="text-4xl lg:text-5xl font-black text-text tracking-tighter">{{ number_format($totalSiswaBaru) }}</span>
                        <span class="text-[10px] lg:text-xs font-bold text-text/40 tracking-wide uppercase">Bulan Ini</span>
                    </div>
                </div>
                <div
                    class="w-12 h-12 lg:w-16 lg:h-16 bg-text/5 border border-text/10 rounded-2xl lg:rounded-3xl flex items-center justify-center text-text shadow-inner backdrop-blur-sm">
                    <svg class="w-6 h-6 lg:w-8 lg:h-8" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2"
                            d="M12 4.354a4 4 0 110 5.292M15 21H3v-1a6 6 0 0112 0v1zm0 0h6v-1a6 6 0 00-9-5.197M13 7a4 4 0 11-8 0 4 4 0 018 0z">
                        </path>
                    </svg>
                </div>
            </div>
        </div>
    </div>

    <div class="mt-8 lg:mt-12 grid grid-cols-1 xl:grid-cols-2 gap-6 lg:gap-10">
        <div class="glass-warm p-8 lg:p-10 rounded-[2.5rem] lg:rounded-[3rem]">
            <div class="flex items-center justify-between mb-8">
                <h3 class="text-lg lg:text-xl font-black tracking-tight">Aktivitas Terkini</h3>
                <a href="{{ route('peminjaman.index') }}"
                    class="text-[9px] lg:text-[10px] font-black uppercase tracking-widest text-primary hover:underline">Lihat
                    Semua</a>
            </div>
            <div class="space-y-4 lg:space-y-6">
                @forelse($recentActivity as $activity)
                    <div
                        class="flex items-center gap-4 lg:gap-6 p-3 lg:p-4 rounded-2xl lg:rounded-3xl hover:bg-primary/5 transition-all duration-300">
                        <div
                            class="w-10 h-10 lg:w-14 lg:h-14 {{ $activity->status === 'dipinjam' ? 'bg-secondary/20 text-secondary' : 'bg-green-500/20 text-green-600' }} rounded-xl lg:rounded-2xl flex items-center justify-center font-black shadow-inner">
                            <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                @if($activity->status === 'dipinjam')
                                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2"
                                        d="M17 8l4 4m0 0l-4 4m4-4H3"></path>
                                @else
                                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7"></path>
                                @endif
                            </svg>
                        </div>
                        <div class="flex-1 min-w-0">
                            <h4 class="text-xs lg:text-sm font-black text-text/90 truncate">{{ $activity->siswa->nama ?? '-' }}
                            </h4>
                            <p
                                class="text-[9px] lg:text-[11px] font-bold text-text/50 uppercase tracking-widest mt-0.5 lg:mt-1 truncate">
                                {{ $activity->status === 'dipinjam' ? 'Meminjam' : 'Mengembalikan' }}
                                "{{ $activity->buku->judul ?? '-' }}"
                            </p>
                        </div>
                        <div class="text-right hidden sm:block flex-shrink-0">
                            <p class="text-[9px] lg:text-[10px] font-black text-primary/50 uppercase tracking-widest">
                                {{ $activity->created_at->diffForHumans() }}
                            </p>
                        </div>
                    </div>
                @empty
                    <div class="text-center py-10">
                        <p class="text-sm font-bold text-text/30">Belum ada aktivitas</p>
                    </div>
                @endforelse
            </div>
        </div>

        <div
            class="bg-primary p-8 lg:p-12 rounded-[2.5rem] lg:rounded-[3.5rem] text-accent relative overflow-hidden shadow-2xl">
            <div class="absolute -right-20 -bottom-20 w-80 h-80 bg-white/5 rounded-full blur-3xl"></div>
            <div class="relative z-10">
                <h3 class="text-xl lg:text-2xl font-black leading-tight mb-4">Selamat
                    Datang<br>{{ Auth::user()->name ?? 'Admin' }}!</h3>
                <p class="text-xs lg:text-sm font-bold opacity-60 mb-8 lg:mb-10 max-w-xs leading-relaxed">Kelola
                    perpustakaan
                    dengan mudah. Akses katalog buku, data siswa, dan transaksi peminjaman.</p>
                <div class="flex flex-col sm:flex-row gap-4">
                    <a href="{{ route('peminjaman.create') }}"
                        class="w-full sm:flex-1 bg-accent text-primary px-6 lg:px-8 py-3.5 lg:py-4 rounded-xl lg:rounded-2xl text-[10px] lg:text-xs font-black tracking-widest uppercase hover:scale-[1.02] transition-all active:scale-[0.98] text-center">Pinjam
                        Buku</a>
                    <a href="{{ route('buku.index') }}"
                        class="w-full sm:flex-1 border-2 border-accent/20 px-6 lg:px-8 py-3.5 lg:py-4 rounded-xl lg:rounded-2xl text-[10px] lg:text-xs font-black tracking-widest uppercase hover:bg-accent/10 transition-all active:scale-[0.98] text-center">Katalog</a>
                </div>
            </div>
        </div>
    </div>
@endsection