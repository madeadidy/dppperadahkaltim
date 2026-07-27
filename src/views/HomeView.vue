<script setup>
import { ref, onMounted, onUnmounted } from 'vue'
import { supabase } from '../supabase'

const carousel = ref([])
const chairman = ref(null)
const statistics = ref([])
const isLoading = ref(true)
const currentSlide = ref(0)
let slideInterval = null

onMounted(async () => {
  try {
    const { data: carouselData } = await supabase
      .from('carousel_slides')
      .select('*')
      .eq('is_active', true)
      .order('display_order', { ascending: true })
    
    if (carouselData) {
      carousel.value = carouselData
      if (carouselData.length > 1) {
        slideInterval = setInterval(() => {
          currentSlide.value = (currentSlide.value + 1) % carouselData.length
        }, 5000)
      }
    }

    const { data: chairmanData } = await supabase
      .from('chairman_messages')
      .select('*')
      .eq('is_active', true)
      .limit(1)
      .single()
    
    if (chairmanData) chairman.value = chairmanData

    const { data: statsData } = await supabase
      .from('statistics')
      .select('*')
      .eq('is_active', true)
      .order('display_order', { ascending: true })
    
    if (statsData) statistics.value = statsData

  } catch (err) {
    console.error('Error memuat beranda:', err)
  } finally {
    isLoading.value = false
  }
})

onUnmounted(() => {
  if (slideInterval) clearInterval(slideInterval)
})
</script>

<template>
  <div>
    <!-- State Loading -->
    <div v-if="isLoading" class="text-center py-32 text-slate-400 animate-pulse">
      Menyiapkan Beranda PERADAH Kaltim...
    </div>

    <!-- Konten Utama Beranda -->
    <main v-else>
      
      <!-- 1. HERO / CAROUSEL SECTION -->
      <section class="bg-slate-900 text-white h-[550px] px-6 relative overflow-hidden flex items-center justify-center">
        <div v-if="carousel.length > 0" class="absolute inset-0 z-0">
          <img :src="carousel[currentSlide]?.image_path" class="w-full h-full object-cover opacity-40" />
          <div class="absolute inset-0 bg-gradient-to-t from-slate-900 via-slate-900/60 to-transparent"></div>
        </div>

        <div class="max-w-4xl w-full mx-auto text-center relative z-10 flex flex-col items-center justify-center">
          <span class="inline-block px-4 py-1.5 bg-red-600/20 text-red-400 text-sm font-semibold rounded-full mb-4 border border-red-500/30 backdrop-blur-sm">
            Perhimpunan Pemuda Hindu Dharma Indonesia
          </span>
          
          <h1 class="text-3xl md:text-5xl font-extrabold tracking-tight mb-4 leading-tight drop-shadow-md line-clamp-2">
            {{ carousel[currentSlide]?.title || 'Selamat Datang di Website Resmi PERADAH Kaltim' }}
          </h1>
          
          <p class="text-base md:text-lg text-slate-200 mb-8 max-w-2xl mx-auto drop-shadow line-clamp-2">
            {{ carousel[currentSlide]?.description || 'Menghimpun, membina, dan mengarahkan potensi pemuda Hindu dalam bingkai Dharma dan Negara.' }}
          </p>

          <div class="flex justify-center gap-4">
            <router-link to="/galeri" class="px-8 py-3.5 bg-red-700 hover:bg-red-800 text-white font-semibold rounded-xl shadow-lg transition">
              {{ carousel[currentSlide]?.button_text || 'Jelajahi Galeri' }}
            </router-link>
          </div>

          <div v-if="carousel.length > 1" class="flex justify-center items-center space-x-2 mt-8">
            <button 
              v-for="(slide, index) in carousel" 
              :key="slide.id"
              @click="currentSlide = index"
              :class="['h-2.5 rounded-full transition-all duration-300', currentSlide === index ? 'w-8 bg-red-600' : 'w-2.5 bg-white/40 hover:bg-white/60']"
              :aria-label="`Slide ${index + 1}`"
            ></button>
          </div>
        </div>
      </section>

      <!-- 2. SAMBUTAN KETUA SECTION -->
      <section class="max-w-6xl mx-auto px-6 py-20">
        <div class="grid md:grid-cols-12 gap-12 items-start">
          <div class="md:col-span-4 flex justify-center">
            <div class="w-full max-w-[280px] aspect-[3/4] bg-slate-200 dark:bg-slate-800 rounded-3xl overflow-hidden shadow-xl border-4 border-white dark:border-slate-800 flex items-center justify-center text-slate-400">
              <img v-if="chairman?.photo_path" :src="chairman.photo_path" class="w-full h-full object-cover" />
              <span v-else class="text-sm font-medium">Foto Ketua DPD</span>
            </div>
          </div>

          <div class="md:col-span-8">
            <span class="text-red-700 dark:text-red-400 font-bold uppercase tracking-widest text-xs block mb-2">Sambutan Ketua Pimpinan</span>
            <h2 class="text-3xl md:text-4xl font-extrabold text-slate-900 dark:text-white mb-1">
              {{ chairman?.leader_name || 'Ketua DPD PERADAH Kaltim' }}
            </h2>
            <p class="text-xs font-semibold text-slate-400 mb-6 uppercase tracking-wider">
              {{ chairman?.leader_position }} 
              <span v-if="chairman?.period">• Periode {{ chairman.period }}</span>
            </p>
            
            <div class="text-slate-600 dark:text-slate-300 leading-relaxed whitespace-pre-line text-base md:text-lg space-y-4 text-justify">
              {{ chairman?.message || 'Belum ada pesan sambutan yang diterbitkan.' }}
            </div>
          </div>
        </div>
      </section>

      <!-- 3. STATISTIK SECTION -->
      <section class="max-w-6xl mx-auto px-6 pb-20">
        <div class="bg-red-900 dark:bg-red-950 text-white rounded-3xl p-8 md:p-12 shadow-xl bg-gradient-to-br from-red-900 to-slate-900 dark:from-red-950 dark:to-slate-900 border border-red-800/30">
          <div class="grid grid-cols-2 md:grid-cols-4 gap-8 text-center">
            <div v-for="stat in statistics" :key="stat.id" class="space-y-1">
              <div class="text-3xl md:text-5xl font-extrabold text-red-400">
                {{ stat.value }}{{ stat.suffix }}
              </div>
              <div class="text-xs md:text-sm font-medium text-slate-300 uppercase tracking-wider">
                {{ stat.label }}
              </div>
            </div>
          </div>
        </div>
      </section>

      <!-- 4. BIDANG ORGANISASI SECTION -->
      <section class="max-w-6xl mx-auto px-6 pb-24">
        <div class="text-center mb-12">
          <span class="text-red-700 dark:text-red-400 font-bold uppercase tracking-widest text-xs block mb-2">Struktur Organisasi</span>
          <h2 class="text-3xl md:text-4xl font-extrabold text-slate-900 dark:text-white">Bidang-Bidang DPP PERADAH Kaltim</h2>
        </div>

        <div class="grid md:grid-cols-3 gap-6">
          
          <!-- 1. Organisasi dan Keanggotaan -->
          <div class="bg-white dark:bg-slate-900 p-6 rounded-2xl shadow-sm border border-slate-100 dark:border-slate-800 hover:shadow-md transition">
            <div class="w-12 h-12 bg-red-50 dark:bg-red-950/50 text-red-700 dark:text-red-400 rounded-xl flex items-center justify-center mb-4">
              <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17 20h5v-2a3 3 0 00-5.356-1.857M17 20H7m10 0v-2c0-.656-.126-1.283-.356-1.857M7 20H2v-2a3 3 0 015.356-1.857M7 20v-2c0-.656.126-1.283.356-1.857m0 0a5.002 5.002 0 019.288 0M15 7a3 3 0 11-6 0 3 3 0 016 0zm6 3a2 2 0 11-4 0 2 2 0 014 0zM7 10a2 2 0 11-4 0 2 2 0 014 0z"/></svg>
            </div>
            <h3 class="font-bold text-lg text-slate-900 dark:text-white mb-2">Organisasi & Keanggotaan</h3>
            <p class="text-sm text-slate-600 dark:text-slate-400 leading-relaxed">Pengembangan internal organisasi, kaderisasi, serta pendataan anggota se-Kalimantan Timur.</p>
          </div>

          <!-- 2. Pendidikan dan Pengembangan SDM -->
          <div class="bg-white dark:bg-slate-900 p-6 rounded-2xl shadow-sm border border-slate-100 dark:border-slate-800 hover:shadow-md transition">
            <div class="w-12 h-12 bg-red-50 dark:bg-red-950/50 text-red-700 dark:text-red-400 rounded-xl flex items-center justify-center mb-4">
              <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 14l9-5-9-5-9 5 9 5z"/><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 14l6.16-3.422a12.083 12.083 0 01.665 6.479A11.952 11.952 0 0012 20.055a11.952 11.952 0 00-6.824-2.998 12.078 12.078 0 01.665-6.479L12 14z"/></svg>
            </div>
            <h3 class="font-bold text-lg text-slate-900 dark:text-white mb-2">Pendidikan & Pengembangan SDM</h3>
            <p class="text-sm text-slate-600 dark:text-slate-400 leading-relaxed">Peningkatan kapasitas intelektual, pelatihan, dan pengembangan kualitas sumber daya manusia muda Hindu.</p>
          </div>

          <!-- 3. Pengembangan Kewirausahaan -->
          <div class="bg-white dark:bg-slate-900 p-6 rounded-2xl shadow-sm border border-slate-100 dark:border-slate-800 hover:shadow-md transition">
            <div class="w-12 h-12 bg-red-50 dark:bg-red-950/50 text-red-700 dark:text-red-400 rounded-xl flex items-center justify-center mb-4">
              <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M21 13.255A23.931 23.931 0 0112 15c-3.183 0-6.22-.62-9-1.745M16 6V4a2 2 0 00-2-2h-4a2 2 0 00-2 2v2m4 6h.01M5 20h14a2 2 0 002-2V8a2 2 0 00-2-2H5a2 2 0 00-2 2v10a2 2 0 002 2z"/></svg>
            </div>
            <h3 class="font-bold text-lg text-slate-900 dark:text-white mb-2">Pengembangan Kewirausahaan</h3>
            <p class="text-sm text-slate-600 dark:text-slate-400 leading-relaxed">Mendorong kemandirian ekonomi pemuda melalui pelatihan bisnis, UMKM, dan kreativitas mandiri.</p>
          </div>

          <!-- 4. Informasi dan Komunikasi -->
          <div class="bg-white dark:bg-slate-900 p-6 rounded-2xl shadow-sm border border-slate-100 dark:border-slate-800 hover:shadow-md transition">
            <div class="w-12 h-12 bg-red-50 dark:bg-red-950/50 text-red-700 dark:text-red-400 rounded-xl flex items-center justify-center mb-4">
              <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M11 5.882V19.24a1.76 1.76 0 01-3.417.592l-2.147-6.15M18 13a3 3 0 100-6M5.436 13.683A4.001 4.001 0 017 6h1.832c4.1 0 7.625-1.234 9.168-3v14c-1.543-1.766-5.067-3-9.168-3H7a3.988 3.988 0 01-1.564-.317z"/></svg>
            </div>
            <h3 class="font-bold text-lg text-slate-900 dark:text-white mb-2">Informasi & Komunikasi</h3>
            <p class="text-sm text-slate-600 dark:text-slate-400 leading-relaxed">Pengelolaan media publikasi digital, dokumentasi kegiatan, serta kehumasan organisasi.</p>
          </div>

          <!-- 5. Kebudayaan dan Keagamaan -->
          <div class="bg-white dark:bg-slate-900 p-6 rounded-2xl shadow-sm border border-slate-100 dark:border-slate-800 hover:shadow-md transition">
            <div class="w-12 h-12 bg-red-50 dark:bg-red-950/50 text-red-700 dark:text-red-400 rounded-xl flex items-center justify-center mb-4">
              <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 21V5a2 2 0 00-2-2H7a2 2 0 00-2 2v16m14 0h2m-2 0h-5m-9 0H3m2 0h5M9 7h1m-1 4h1m4-4h1m-1 4h1m-5 10v-5a1 1 0 011-1h2a1 1 0 011 1v5m-4 0h4"/></svg>
            </div>
            <h3 class="font-bold text-lg text-slate-900 dark:text-white mb-2">Kebudayaan & Keagamaan</h3>
            <p class="text-sm text-slate-600 dark:text-slate-400 leading-relaxed">Pelestarian nilai-nilai budaya nusantara dan pembinaan spiritual keagamaan umat Hindu.</p>
          </div>

          <!-- 6. Sosial Kemasyarakatan -->
          <div class="bg-white dark:bg-slate-900 p-6 rounded-2xl shadow-sm border border-slate-100 dark:border-slate-800 hover:shadow-md transition">
            <div class="w-12 h-12 bg-red-50 dark:bg-red-950/50 text-red-700 dark:text-red-400 rounded-xl flex items-center justify-center mb-4">
              <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4.318 6.318a4.5 4.5 0 000 6.364L12 20.364l7.682-7.682a4.5 4.5 0 00-6.364-6.364L12 7.636l-1.318-1.318a4.5 4.5 0 00-6.364 0z"/></svg>
            </div>
            <h3 class="font-bold text-lg text-slate-900 dark:text-white mb-2">Sosial Kemasyarakatan</h3>
            <p class="text-sm text-slate-600 dark:text-slate-400 leading-relaxed">Aksi nyata kepedulian sosial, bakti masyarakat, dan pengabdian langsung kepada umat.</p>
          </div>

          <!-- 7. Seni, Olahraga dan E-sport -->
          <div class="bg-white dark:bg-slate-900 p-6 rounded-2xl shadow-sm border border-slate-100 dark:border-slate-800 hover:shadow-md transition">
            <div class="w-12 h-12 bg-red-50 dark:bg-red-950/50 text-red-700 dark:text-red-400 rounded-xl flex items-center justify-center mb-4">
              <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M14.752 11.168l-3.197-2.132A1 1 0 0010 9.87v4.263a1 1 0 001.555.832l3.197-2.132a1 1 0 000-1.664z"/><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M21 12a9 9 0 11-18 0 9 9 0 0118 0z"/></svg>
            </div>
            <h3 class="font-bold text-lg text-slate-900 dark:text-white mb-2">Seni, Olahraga & E-sport</h3>
            <p class="text-sm text-slate-600 dark:text-slate-400 leading-relaxed">Wadah pengembangan bakat seni, minat olahraga, serta kompetisi digital atau e-sport pemuda.</p>
          </div>

          <!-- 8. Hukum dan Hak Asasi Manusia -->
          <div class="bg-white dark:bg-slate-900 p-6 rounded-2xl shadow-sm border border-slate-100 dark:border-slate-800 hover:shadow-md transition">
            <div class="w-12 h-12 bg-red-50 dark:bg-red-950/50 text-red-700 dark:text-red-400 rounded-xl flex items-center justify-center mb-4">
              <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M3 6l3 1m0 0l-3 9a5.002 5.002 0 006.001 0M6 7l3 9M6 7l6-2m6 2l3-1m-3 1l-3 9a5.002 5.002 0 006.001 0M18 7l3 9m-3-9l-6-2m0-2v2m0 16V5m0 16H9m3 0h3"/></svg>
            </div>
            <h3 class="font-bold text-lg text-slate-900 dark:text-white mb-2">Hukum & Hak Asasi Manusia</h3>
            <p class="text-sm text-slate-600 dark:text-slate-400 leading-relaxed">Pengawalan regulasi, advokasi, serta pemahaman kesadaran hukum bagi kader dan masyarakat.</p>
          </div>

          <!-- 9. Penelitian dan Pengembangan -->
          <div class="bg-white dark:bg-slate-900 p-6 rounded-2xl shadow-sm border border-slate-100 dark:border-slate-800 hover:shadow-md transition">
            <div class="w-12 h-12 bg-red-50 dark:bg-red-950/50 text-red-700 dark:text-red-400 rounded-xl flex items-center justify-center mb-4">
              <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9.663 17h4.673M12 3v1m6.364 1.636l-.707.707M21 12h-1M4 12H3m3.343-5.657l-.707-.707m2.828 9.9a5 5 0 117.072 0l-.548.547A3.374 3.374 0 0014 18.469V19a2 2 0 11-4 0v-.531c0-.895-.356-1.754-.988-2.386l-.548-.547z"/></svg>
            </div>
            <h3 class="font-bold text-lg text-slate-900 dark:text-white mb-2">Penelitian & Pengembangan</h3>
            <p class="text-sm text-slate-600 dark:text-slate-400 leading-relaxed">Kajian strategis, riset kepemudaan, dan inovasi program kerja organisasi ke depan.</p>
          </div>

        </div>
      </section>

    </main>
  </div>
</template>