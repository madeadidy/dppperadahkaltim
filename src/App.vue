<script setup>
import { ref, onMounted } from 'vue'

const isDarkMode = ref(false)
const isMobileMenuOpen = ref(false)

// Fungsi untuk toggle Dark Mode
const toggleDarkMode = () => {
  isDarkMode.value = !isDarkMode.value
  if (isDarkMode.value) {
    document.documentElement.classList.add('dark')
    localStorage.setItem('theme', 'dark')
  } else {
    document.documentElement.classList.remove('dark')
    localStorage.setItem('theme', 'light')
  }
}

onMounted(() => {
  // Selalu mulai dengan Light Mode, kecuali user pernah klik tombol toggle ke dark mode
  const savedTheme = localStorage.getItem('theme')
  if (savedTheme === 'dark') {
    isDarkMode.value = true
    document.documentElement.classList.add('dark')
  } else {
    isDarkMode.value = false
    document.documentElement.classList.remove('dark')
  }
})
</script>

<template>
  <div class="min-h-screen bg-slate-50 dark:bg-slate-950 font-sans text-slate-800 dark:text-slate-100 transition-colors duration-300 flex flex-col justify-between">
    
    <div>
      <!-- Navbar dengan Logo Kustom, Menu Desktop, Hamburger Mobile, dan Dark Mode Toggle -->
      <header class="bg-white/80 dark:bg-slate-900/80 backdrop-blur-md border-b border-slate-100 dark:border-slate-800 sticky top-0 z-50">
        <div class="max-w-7xl mx-auto px-6 h-20 flex items-center justify-between">
          
          <!-- Bagian Logo & Nama -->
          <router-link to="/" class="flex items-center space-x-3 group">
            <img src="@/assets/LOGO_PERADAH.png" alt="Logo PERADAH Kaltim" class="w-10 h-10 object-contain" />
            <span class="text-xl font-bold tracking-tight text-slate-900 dark:text-white group-hover:text-red-700 transition">
              PERADAH Kaltim
            </span>
          </router-link>

          <!-- Navigasi Menu Desktop (Tersembunyi di Mobile) -->
          <nav class="hidden md:flex space-x-8 font-medium text-slate-600 dark:text-slate-300">
            <router-link to="/" class="hover:text-red-700 dark:hover:text-red-400 transition" active-class="text-red-700 dark:text-red-400 font-semibold">Beranda</router-link>
            <router-link to="/profil" class="hover:text-red-700 dark:hover:text-red-400 transition" active-class="text-red-700 dark:text-red-400 font-semibold">Profil</router-link>
            <router-link to="/berita" class="hover:text-red-700 dark:hover:text-red-400 transition" active-class="text-red-700 dark:text-red-400 font-semibold">Berita</router-link>
            <router-link to="/galeri" class="hover:text-red-700 dark:hover:text-red-400 transition" active-class="text-red-700 dark:text-red-400 font-semibold">Galeri</router-link>
            <router-link to="/kontak" class="hover:text-red-700 dark:hover:text-red-400 transition" active-class="text-red-700 dark:text-red-400 font-semibold">Kontak</router-link>
          </nav>

          <!-- Bagian Kanan: Tombol Dark Mode & Tombol Hamburger Mobile -->
          <div class="flex items-center space-x-3">
            <!-- Tombol Toggle Dark Mode -->
            <button @click="toggleDarkMode" class="p-2.5 rounded-xl bg-slate-100 dark:bg-slate-800 text-slate-700 dark:text-slate-200 hover:bg-slate-200 dark:hover:bg-slate-700 transition" aria-label="Toggle Dark Mode">
              <!-- Ikon Matahari (Dark Mode Aktif) -->
              <svg v-if="isDarkMode" class="w-5 h-5 text-amber-400" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 3v1m0 16v1m9-9h-1M4 12H3m15.364 6.364l-.707-.707M6.343 6.343l-.707-.707m12.728 0l-.707.707M6.343 17.657l-.707.707M16 12a4 4 0 11-8 0 4 4 0 018 0z"/></svg>
              <!-- Ikon Bulan (Light Mode Aktif) -->
              <svg v-else class="w-5 h-5 text-slate-700" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M20.354 15.354A9 9 0 018.646 3.646 9.003 9.003 0 0012 21a9.003 9.003 0 008.354-5.646z"/></svg>
            </button>

            <!-- Tombol Hamburger (Hanya Tampil di HP / md:hidden) -->
            <button 
              @click="isMobileMenuOpen = !isMobileMenuOpen" 
              class="md:hidden p-2.5 rounded-xl bg-slate-100 dark:bg-slate-800 text-slate-700 dark:text-slate-200 hover:bg-slate-200 dark:hover:bg-slate-700 transition"
              aria-label="Toggle Mobile Menu"
            >
              <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path v-if="!isMobileMenuOpen" stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 6h16M4 12h16M4 18h16" />
                <path v-else stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12" />
              </svg>
            </button>
          </div>

        </div>

        <!-- Menu Dropdown Mobile (Muncul saat tombol hamburger diklik) -->
        <div v-if="isMobileMenuOpen" class="md:hidden bg-white dark:bg-slate-900 border-b border-slate-100 dark:border-slate-800 px-6 py-4 space-y-3 shadow-lg">
          <router-link 
            to="/" 
            @click="isMobileMenuOpen = false"
            class="block py-2 text-slate-700 dark:text-slate-200 hover:text-red-700 dark:hover:text-red-400 font-medium"
          >
            Beranda
          </router-link>
          <router-link 
            to="/profil" 
            @click="isMobileMenuOpen = false"
            class="block py-2 text-slate-700 dark:text-slate-200 hover:text-red-700 dark:hover:text-red-400 font-medium"
          >
            Profil
          </router-link>
          <router-link 
            to="/berita" 
            @click="isMobileMenuOpen = false"
            class="block py-2 text-slate-700 dark:text-slate-200 hover:text-red-700 dark:hover:text-red-400 font-medium"
          >
            Berita
          </router-link>
          <router-link 
            to="/galeri" 
            @click="isMobileMenuOpen = false"
            class="block py-2 text-slate-700 dark:text-slate-200 hover:text-red-700 dark:hover:text-red-400 font-medium"
          >
            Galeri
          </router-link>
          <router-link 
            to="/kontak" 
            @click="isMobileMenuOpen = false"
            class="block py-2 text-slate-700 dark:text-slate-200 hover:text-red-700 dark:hover:text-red-400 font-medium"
          >
            Kontak
          </router-link>
        </div>
      </header>

      <!-- Tempat Halaman Berubah Dinamis (Home / Gallery / Profil / dll) -->
      <router-view />
    </div>

    <!-- Footer -->
    <footer class="bg-slate-900 dark:bg-slate-950 text-slate-400 py-12 px-6 text-center text-sm border-t border-slate-800 dark:border-slate-900">
      <p>&copy; 2026 PERADAH Indonesia Provinsi Kalimantan Timur. All rights reserved.</p>
    </footer>

  </div>
</template>