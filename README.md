# Zync: Perfectly Synced. Simply Smart.

**Zync** is a professional-grade smart home management platform designed for seamless control over Tuya-powered hardware. Built with a high-performance Flutter frontend and a robust Supabase backend, Zync offers a centralized command center for modern automation.

![Zync App Icon Mockup](file:///Users/pasindupriyashan/.gemini/antigravity/brain/5b993b0d-3239-4252-a8a1-8d74a40b9031/zync_app_icon_1776337585888.png)

## 🚀 Project Overview
* **Target Platform:** Android, iOS (Flutter)
* **Backend:** Supabase (PostgreSQL, Auth, Edge Functions)
* **IoT Integration:** Tuya Cloud & SDK
* **Architecture:** Clean Architecture + Repository Pattern

## ✨ Core Features
- **Universal Pairing:** Support for Tuya EZ (Wi-Fi) and AP mode pairing.
- **Real-time Control:** Low-latency switching, dimming, and mode adjustment.
- **Group Actions:** Control multiple devices with a single tap.
- **User Authentication:** Secure Email/Password and Social Login via Supabase Auth.
- **Advanced Automation:** Custom "If-This-Then-That" (IFTTT) logic and scheduling.
- **System Architecture:** Supabase Edge Functions acting as a secure bridge to Tuya Cloud.

## 🛠 Technical Stack
- **Frontend:** Flutter (Dart)
- **State Management:** Riverpod
- **Navigation:** GoRouter
- **Database:** PostgreSQL (Supabase)
- **Logic Layer:** Supabase Edge Functions (Deno / TypeScript)

## 📡 Git Information
- **Repository:** `https://github.com/adppriyashan/Zync.git`
- **Branch Strategy:** `main` for production-ready code.

## 🏗 Industrial Architecture
This project follows **Clean Architecture** principles to ensure scalability and maintainability:
- **Presentation:** UI components and Riverpod providers.
- **Domain:** Business logic and entity definitions.
- **Data:** Repository implementations and data sources.

---
*Developed with ❤️ for the future of Smart Homes.*
