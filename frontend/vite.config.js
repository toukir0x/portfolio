// vite.config.js
import { defineConfig } from "vite";
import react from "@vitejs/plugin-react";

export default defineConfig({
  plugins: [react()],
  server: {
    port: 5173,
    // Proxy API calls to PHP dev server (XAMPP/WAMP default)
    proxy: {
      "/api": {
        target: "http://localhost",
        changeOrigin: true,
        rewrite: (path) => path.replace(/^\/api/, "/portfolio/backend/api"),
      },
    },
  },
  build: {
    outDir: "../backend/public", // serves built React from PHP root
    emptyOutDir: true,
  },
  base: "./", // relative paths for assets
});
