import { createRouter, createWebHistory } from 'vue-router'
import HomeView from '../views/HomeView.vue'
import ProfileView from '../views/ProfileView.vue'
import BeritaView from '../views/BeritaView.vue'
import GalleryView from '../views/GalleryView.vue'
import GalleryDetailView from '../views/GalleryDetailView.vue'
import KontakView from '../views/KontakView.vue' // Sesuaikan jika nama file foldernya berbeda

const router = createRouter({
  history: createWebHistory(import.meta.env.BASE_URL),
  routes: [
    {
      path: '/',
      name: 'home',
      component: HomeView
    },
    {
      path: '/profil',
      name: 'profile',
      component: ProfileView
    },
    {
      path: '/berita',
      name: 'berita',
      component: BeritaView
    },
    {
      path: '/galeri',
      name: 'gallery',
      component: GalleryView
    },
    {
      path: '/galeri/:id',
      name: 'gallery-detail',
      component: GalleryDetailView
    },
    {
      path: '/kontak',
      name: 'kontak',
      component: KontakView
    }
  ],
  scrollBehavior() {
    return { top: 0 }
  }
})

export default router