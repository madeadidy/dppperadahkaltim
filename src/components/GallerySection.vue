<script setup>
import { ref, computed, onMounted } from 'vue'
import { supabase } from '../supabase'

const galleryItems = ref([])
const activeTab = ref('all') // Filter: 'all', 'video', 'photo'
const isLoading = ref(true)

// Fungsi untuk mengubah URL YouTube biasa menjadi URL Embed (iframe)
const getEmbedUrl = (url) => {
  if (!url) return ''
  const regExp = /^.*(youtu.be\/|v\/|u\/\w\/|embed\/|watch\?v=|&v=)([^#&?]*).*/
  const match = url.match(regExp)
  return (match && match[2].length === 11)
    ? `https://www.youtube.com/embed/${match[2]}`
    : url
}

// Tarik data galeri yang albumnya berstatus is_published = true
const fetchGallery = async () => {
  try {
    const { data, error } = await supabase
      .from('gallery_items')
      .select(`
        id, type, title, description, file_path, video_url, created_at,
        gallery_albums!inner(title, is_published)
      `)
      .eq('gallery_albums.is_published', true)
      .order('created_at', { ascending: false })

    if (error) {
      console.error('Error fetching gallery:', error)
    } else {
      galleryItems.value = data
    }
  } catch (err) {
    console.error('Gagal memuat galeri:', err)
  } finally {
    isLoading.value = false
  }
}

// Filter item berdasarkan tab yang dipilih (Tab 'video' mencakup youtube & local)
const filteredItems = computed(() => {
  if (activeTab.value === 'all') return galleryItems.value
  if (activeTab.value === 'video') {
    return galleryItems.value.filter(item => item.type === 'youtube' || item.type === 'local' || item.type === 'video')
  }
  return galleryItems.value.filter(item => item.type === 'photo')
})

onMounted(() => {
  fetchGallery()
})
</script>

<template>
  <section class="max-w-6xl mx-auto px-6 py-16">
    <div class="text-center mb-10">
      <span class="text-red-700 dark:text-red-400 font-bold uppercase tracking-widest text-xs block mb-2">Dokumentasi & Publikasi</span>
      <h2 class="text-3xl md:text-4xl font-extrabold text-slate-900 dark:text-white mb-4">Galeri Kegiatan & Video</h2>
      
      <!-- Filter Tab Buttons -->
      <div class="flex justify-center gap-2 mt-6">
        <button 
          @click="activeTab = 'all'"
          :class="['px-5 py-2 rounded-full font-medium text-sm transition', activeTab === 'all' ? 'bg-red-700 text-white shadow-md' : 'bg-slate-200 dark:bg-slate-800 text-slate-600 dark:text-slate-300 hover:bg-slate-300 dark:hover:bg-slate-700']"
        >
          Semua
        </button>
        <button 
          @click="activeTab = 'video'"
          :class="['px-5 py-2 rounded-full font-medium text-sm transition', activeTab === 'video' ? 'bg-red-700 text-white shadow-md' : 'bg-slate-200 dark:bg-slate-800 text-slate-600 dark:text-slate-300 hover:bg-slate-300 dark:hover:bg-slate-700']"
        >
          Video
        </button>
        <button 
          @click="activeTab = 'photo'"
          :class="['px-5 py-2 rounded-full font-medium text-sm transition', activeTab === 'photo' ? 'bg-red-700 text-white shadow-md' : 'bg-slate-200 dark:bg-slate-800 text-slate-600 dark:text-slate-300 hover:bg-slate-300 dark:hover:bg-slate-700']"
        >
          Foto Kegiatan
        </button>
      </div>
    </div>

    <!-- State Loading -->
    <div v-if="isLoading" class="text-center py-20 text-slate-400 animate-pulse">
      Memuat galeri...
    </div>

    <!-- State Kosong -->
    <div v-else-if="filteredItems.length === 0" class="text-center py-20 bg-white dark:bg-slate-900 rounded-3xl border border-slate-100 dark:border-slate-800 shadow-sm text-slate-400">
      Belum ada konten galeri untuk kategori ini.
    </div>

    <!-- Grid Layout Galeri -->
    <div v-else class="grid md:grid-cols-2 lg:grid-cols-3 gap-8">
      <div v-for="item in filteredItems" :key="item.id" class="bg-white dark:bg-slate-900 rounded-2xl shadow-md overflow-hidden border border-slate-100 dark:border-slate-800 flex flex-col">
        
        <!-- 1. Jika Tipe Video YouTube -->
        <div v-if="item.type === 'youtube' || (item.type === 'video' && item.video_url)" class="aspect-video w-full bg-black relative">
          <iframe 
            :src="getEmbedUrl(item.video_url)" 
            class="absolute top-0 left-0 w-full h-full"
            frameborder="0" 
            allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture" 
            allowfullscreen>
          </iframe>
        </div>

        <!-- 2. Jika Tipe Video Lokal (File .mp4 dari Supabase Storage) -->
        <!-- 2. Jika Tipe Video Lokal (File .mp4 dari Supabase Storage) -->
        <div v-else-if="item.type === 'local'" class="w-full bg-black relative flex items-center justify-center">
          <video controls preload="metadata" class="w-full h-auto max-h-[250px] object-contain">
            <source :src="item.file_path" type="video/mp4">
            Browser Anda tidak mendukung pemutaran video.
          </video>
        </div>

        <!-- 3. Jika Tipe Foto -->
        <div v-else class="aspect-video w-full bg-slate-100 dark:bg-slate-800 relative overflow-hidden">
          <img :src="item.file_path" :alt="item.title" class="w-full h-full object-cover hover:scale-105 transition duration-500" />
        </div>

        <!-- Keterangan & Judul -->
        <div class="p-6 flex-1 flex flex-col justify-between">
          <div>
            <span class="inline-block px-2.5 py-1 bg-red-50 dark:bg-red-950/50 text-red-700 dark:text-red-400 text-xs font-bold rounded-md uppercase tracking-wider mb-3">
              {{ item.gallery_albums?.title }}
            </span>
            <h3 class="text-xl font-bold text-slate-800 dark:text-white mb-2 leading-snug">
              {{ item.title }}
            </h3>
            <p class="text-slate-600 dark:text-slate-300 text-sm leading-relaxed line-clamp-2 whitespace-pre-line">
              {{ item.description }}
            </p>
          </div>

          <!-- Bagian Bawah Kartu: Tanggal & Tombol Selengkapnya -->
          <div class="mt-6 pt-4 border-t border-slate-100 dark:border-slate-800 flex items-center justify-between">
            <span class="text-xs text-slate-400 font-medium">
              {{ new Date(item.created_at).toLocaleDateString('id-ID', { day: 'numeric', month: 'long', year: 'numeric' }) }}
            </span>
            
            <!-- Tombol Selengkapnya -->
            <router-link 
              :to="`/galeri/${item.id}`" 
              class="inline-flex items-center text-xs font-bold text-red-700 dark:text-red-400 hover:text-red-800 dark:hover:text-red-300 transition"
            >
              Selengkapnya &rarr;
            </router-link>
          </div>
        </div>

      </div>
    </div>
  </section>
</template>