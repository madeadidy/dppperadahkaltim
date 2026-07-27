<script setup>
import { ref, onMounted } from 'vue'
import { supabase } from '../supabase'

const newsList = ref([])
const isLoading = ref(true)

// Ambil data berita dari Supabase
const fetchNews = async () => {
  try {
    const { data, error } = await supabase
      .from('news') // Pastikan nama tabel di Supabase kamu 'news' atau sesuaikan
      .select('*')
      .order('created_at', { ascending: false })

    if (error) {
      console.error('Error fetching news:', error)
    } else {
      newsList.value = data
    }
  } catch (err) {
    console.error('Gagal memuat berita:', err)
  } finally {
    isLoading.value = false
  }
}

onMounted(() => {
  fetchNews()
})
</script>

<template>
  <div class="bg-slate-50 dark:bg-slate-950 min-h-screen py-16 px-6 transition-colors duration-300">
    <div class="max-w-6xl mx-auto space-y-12">
      
      <!-- Header Berita -->
      <div class="text-center">
        <span class="text-red-700 dark:text-red-400 font-bold uppercase tracking-widest text-xs block mb-2">Informasi Terkini</span>
        <h1 class="text-3xl md:text-4xl font-extrabold text-slate-900 dark:text-white mb-4">Berita & Kegiatan PERADAH Kaltim</h1>
        <p class="text-slate-600 dark:text-slate-300 max-w-2xl mx-auto text-sm md:text-base leading-relaxed">
          Ikuti berbagai laporan kegiatan, rilis pers, dan informasi penting seputar pergerakan generasi muda Hindu Kalimantan Timur.
        </p>
      </div>

      <!-- State Loading -->
      <div v-if="isLoading" class="text-center py-20 text-slate-400 animate-pulse">
        Memuat berita...
      </div>

      <!-- State Kosong -->
      <div v-else-if="newsList.length === 0" class="text-center py-20 bg-white dark:bg-slate-900 rounded-3xl border border-slate-100 dark:border-slate-800 shadow-sm text-slate-400">
        Belum ada berita atau artikel yang dipublikasikan saat ini.
      </div>

      <!-- Grid Layout Berita -->
      <div v-else class="grid md:grid-cols-2 lg:grid-cols-3 gap-8">
        <div v-for="item in newsList" :key="item.id" class="bg-white dark:bg-slate-900 rounded-2xl shadow-md overflow-hidden border border-slate-100 dark:border-slate-800 flex flex-col group">
          
          <!-- Gambar Berita -->
          <div class="aspect-video w-full bg-slate-100 dark:bg-slate-800 relative overflow-hidden">
            <img 
              :src="item.image_url || 'https://images.unsplash.com/photo-1517486808906-6ca8b3f04846?q=80&w=800&auto=format&fit=crop'" 
              :alt="item.title" 
              class="w-full h-full object-cover group-hover:scale-105 transition duration-500" 
            />
          </div>

          <!-- Konten Teks -->
          <div class="p-6 flex-1 flex flex-col justify-between">
            <div>
              <span class="inline-block px-2.5 py-1 bg-red-50 dark:bg-red-950/50 text-red-700 dark:text-red-400 text-xs font-bold rounded-md uppercase tracking-wider mb-3">
                {{ item.category || 'Berita' }}
              </span>
              <h3 class="text-xl font-bold text-slate-800 dark:text-white mb-2 leading-snug group-hover:text-red-700 dark:group-hover:text-red-400 transition">
                {{ item.title }}
              </h3>
              <p class="text-slate-600 dark:text-slate-300 text-sm leading-relaxed line-clamp-3 whitespace-pre-line">
                {{ item.content || item.description }}
              </p>
            </div>

            <!-- Bagian Bawah: Tanggal & Tombol Detail -->
            <div class="mt-6 pt-4 border-t border-slate-100 dark:border-slate-800 flex items-center justify-between">
              <span class="text-xs text-slate-400 font-medium">
                {{ new Date(item.created_at).toLocaleDateString('id-ID', { day: 'numeric', month: 'long', year: 'numeric' }) }}
              </span>
              
              <!-- Tombol Selengkapnya (Bisa diarahkan ke halaman detail berita jika sudah ada) -->
              <router-link 
                :to="`/berita/${item.id}`" 
                class="inline-flex items-center text-xs font-bold text-red-700 dark:text-red-400 hover:text-red-800 dark:hover:text-red-300 transition"
              >
                Baca Selengkapnya &rarr;
              </router-link>
            </div>
          </div>

        </div>
      </div>

    </div>
  </div>
</template>