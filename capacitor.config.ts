import { CapacitorConfig } from '@capacitor/cli';

const config: CapacitorConfig = {
  appId: 'io.ionic.starter',
  appName: 'library-app',
  webDir: 'dist',
  server: {
    androidScheme: 'http',  // อนุญาตให้ใช้ http
    cleartext: true,        // ปลดล็อกการบล็อกเว็บทั่วไป
    allowNavigation: ['*']  // อนุญาตให้วิ่งไปหาทุกเว็บ
  }
};

export default config;