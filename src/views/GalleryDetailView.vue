<script setup>
import { ref, onMounted } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import { supabase } from '../supabase'

const route = useRoute()
const router = useRouter()
const item = ref(null)
const isLoading = ref(true)

// Fungsi konversi YouTube Embed
const getEmbedUrl = (url) => {
  if (!url) return ''
  const regExp = /^.*(youtu.be\/|v\/|u\/\w\/|embed\/|watch\?v=|&v=)([^#&?]*).*/
  const match = url.match(regExp)
  return (match && match[2].length === 11)
    ? `https://www.youtube.com/embed/${match[2]}`
    : url
}

// Fungsi kembali cerdas (Fallback jika history kosong dari link luar)
const goBack = () => {
  if (window.history.state && window.history.state.back) {
    router.back()
  } else {
    router.push('/galeri')
  }
}

// Ambil data berdasarkan ID dari URL
const fetchDetail = async () => {
  try {
    const { data, error } = await supabase
      .from('gallery_items')
      .select(`
        id, type, title, description, file_path, video_url, created_at,
        gallery_albums(title)
      `)
      .eq('id', route.params.id)
      .single()

    if (error) throw error
    item.value = data
  } catch (err) {
    console.error('Gagal memuat detail galeri:', err)
  } finally {
    isLoading.value = false
  }
}

onMounted(() => {
  fetchDetail()
})
</script>

<template>
  <div class="max-w-4xl mx-auto px-6 py-16">
    <!-- Tombol Kembali (Diubah dari router.back() langsung menjadi fungsi goBack) -->
    <button @click="goBack" class="inline-flex items-center text-sm font-semibold text-red-700 dark:text-red-400 hover:underline mb-8">
      &larr; Kembali ke Galeri
    </button>

    <!-- State Loading -->
    <div v-if="isLoading" class="text-center py-20 text-slate-400 animate-pulse">
      Memuat detail konten...
    </div>

    <!-- Jika Data Tidak Ditemukan -->
    <div v-else-if="!item" class="text-center py-20 bg-white dark:bg-slate-900 rounded-3xl border border-slate-100 dark:border-slate-800 text-slate-400">
      Konten galeri tidak ditemukan.
    </div>

    <!-- Konten Utama Detail -->
    <div v-else class="bg-white dark:bg-slate-900 rounded-3xl shadow-sm border border-slate-100 dark:border-slate-800 overflow-hidden">
      
      <!-- Media (YouTube / Video Lokal / Foto) -->
      <div class="w-full bg-black">
        <!-- YouTube -->
        <div v-if="item.video_url || item.type === 'youtube'" class="aspect-video w-full relative">
          <iframe 
            :src="getEmbedUrl(item.video_url)" 
            class="absolute top-0 left-0 w-full h-full"
            frameborder="0" 
            allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture" 
            allowfullscreen>
          </iframe>
        </div>
        <!-- Video Lokal -->
        <div v-else-if="item.type === 'local' || item.type === 'video' || item.type === 'mp4' || (item.file_path && item.file_path.includes('.mp4'))" class="w-full relative flex items-center justify-center">
          <video controls autoplay class="w-full max-h-[500px] object-contain">
            <source :src="item.file_path" type="video/mp4">
            Browser Anda tidak mendukung pemutaran video.
          </video>
        </div>
        <!-- Foto -->
        <div v-else class="w-full max-h-[600px] overflow-hidden flex items-center justify-center bg-slate-900">
          <img :src="item.file_path" :alt="item.title" class="w-full h-auto object-contain max-h-[600px]" />
        </div>
      </div>

      <!-- Informasi Teks -->
      <div class="p-8 md:p-12 space-y-6">
        <div class="flex items-center justify-between flex-wrap gap-4">
          <span class="inline-block px-3 py-1 bg-red-50 dark:bg-red-950/50 text-red-700 dark:text-red-400 text-xs font-bold rounded-md uppercase tracking-wider">
            {{ item.gallery_albums?.title || 'Dokumentasi' }}
          </span>
          <span class="text-xs text-slate-400 font-medium">
            Dipublikasikan pada {{ new Date(item.created_at).toLocaleDateString('id-ID', { day: 'numeric', month: 'long', year: 'numeric' }) }}
          </span>
        </div>

        <h1 class="text-2xl md:text-4xl font-extrabold text-slate-900 dark:text-white leading-tight">
          {{ item.title }}
        </h1>

        <div class="text-slate-600 dark:text-slate-300 text-base md:text-lg leading-relaxed whitespace-pre-line border-t border-slate-100 dark:border-slate-800 pt-6">
          {{ item.description }}
        </div>
      </div>

    </div>
  </div>
</template>