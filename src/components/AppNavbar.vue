<script setup>
import { ref } from 'vue'

const isOpen = ref(false)
</script>

<template>
  <header class="bg-white dark:bg-slate-900 border-b border-slate-100 dark:border-slate-800 sticky top-0 z-50 transition-colors duration-300">
    <div class="max-w-6xl mx-auto px-6 h-20 flex items-center justify-between">
      
      <!-- Logo & Brand -->
      <router-link to="/" class="flex items-center space-x-3">
        <img src="/LOGO.png" alt="Logo Peradah" class="w-10 h-10 object-contain" />
        <span class="font-extrabold text-slate-900 dark:text-white text-lg tracking-wide">PERADAH Kaltim</span>
      </router-link>

      <!-- Menu Desktop (Tersembunyi di Mobile, Tampil di Layar Menengah ke Atas) -->
      <nav class="hidden md:flex items-center space-x-8 text-sm font-semibold text-slate-600 dark:text-slate-300">
        <router-link to="/" class="hover:text-red-700 dark:hover:text-red-400 transition">Beranda</router-link>
        <router-link to="/profil" class="hover:text-red-700 dark:hover:text-red-400 transition">Profil</router-link>
        <router-link to="/berita" class="hover:text-red-700 dark:hover:text-red-400 transition">Berita</router-link>
        <router-link to="/galeri" class="hover:text-red-700 dark:hover:text-red-400 transition">Galeri</router-link>
        <router-link to="/kontak" class="hover:text-red-700 dark:hover:text-red-400 transition">Kontak</router-link>
      </nav>

      <!-- Tombol Hamburger (Hanya Tampil di Mobile / md:hidden) -->
      <button 
        @click="isOpen = !isOpen" 
        class="md:hidden p-2 rounded-lg text-slate-700 dark:text-slate-200 hover:bg-slate-100 dark:hover:bg-slate-800 focus:outline-none transition"
        aria-label="Toggle Menu"
      >
        <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <!-- Ikon Garis Tiga (Hamburger) jika menu tertutup -->
          <path v-if="!isOpen" stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 6h16M4 12h16M4 18h16" />
          <!-- Ikon Silang (X) jika menu terbuka -->
          <path v-else stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12" />
        </svg>
      </button>
    </div>

    <!-- Menu Dropdown Mobile (Muncul hanya jika isOpen bernilai true) -->
    <div v-if="isOpen" class="md:hidden bg-white dark:bg-slate-900 border-t border-slate-100 dark:border-slate-800 px-6 py-4 space-y-3 shadow-lg transition-colors">
      <router-link 
        to="/" 
        @click="isOpen = false"
        class="block py-2 text-slate-700 dark:text-slate-200 hover:text-red-700 dark:hover:text-red-400 font-medium"
      >
        Beranda
      </router-link>
      <router-link 
        to="/profil" 
        @click="isOpen = false"
        class="block py-2 text-slate-700 dark:text-slate-200 hover:text-red-700 dark:hover:text-red-400 font-medium"
      >
        Profil
      </router-link>
      <router-link 
        to="/berita" 
        @click="isOpen = false"
        class="block py-2 text-slate-700 dark:text-slate-200 hover:text-red-700 dark:hover:text-red-400 font-medium"
      >
        Berita
      </router-link>
      <router-link 
        to="/galeri" 
        @click="isOpen = false"
        class="block py-2 text-slate-700 dark:text-slate-200 hover:text-red-700 dark:hover:text-red-400 font-medium"
      >
        Galeri
      </router-link>
      <router-link 
        to="/kontak" 
        @click="isOpen = false"
        class="block py-2 text-slate-700 dark:text-slate-200 hover:text-red-700 dark:hover:text-red-400 font-medium"
      >
        Kontak
      </router-link>
    </div>
  </header>
</template>