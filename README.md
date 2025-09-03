# wedding_planner_app

A new Flutter project.

check the app demo video : 
https://drive.google.com/file/d/1ODAxUNSOkQArRuQ1DXq7lkB2jRJ090y9/view


# 💍 Wedding Planner App

So, here's my take on a wedding planner app—thrown together in Flutter because, well, that was the assignment (but honestly, it turned out way cooler than I expected). Helps you keep tabs on wedding chaos: tasks, venues, reminders, you name it. Slick UI. Everything stashed locally. No annoying logins or cloud nonsense.

---

## ✨ Features

### 1. Authentication
- Good old login/signup, with validation so you can't use "password123" (sorry, not sorry).
- Remembers your email and password for next time, thanks to SharedPreferences. Lazy? Me too.

### 2. Wedding Checklist
- Add, tweak, delete, or just mark stuff done. Pending/Successful badges so you know where you’re slacking.
- Priorities: High, Medium, Low—because not everything is life or death.
- Progress bar to guilt-trip you into finishing.
- Confetti blast when you actually complete everything. Yes, it’s extra. No, I won’t apologize.
- Search and filter, because scrolling forever is so last decade.
- Set reminders with local notifications. Works even if you rage-quit and close the app.

### 3. Venue/Hotel Listing
- Pretend venues (5 to 10) because I don’t have the budget for real ones.
- Each one’s got a name, spot on the map, capacity, and price tag.
- Filter by how much you wanna spend or how many people you wanna cram in.

### 4. UI & Experience
- Wedding vibes. Think modern, not tacky.
- Clean code, neat folders: models, utils, screens, widgets—all in their place.
- Animations everywhere (confetti, smooth scrolling—just feels right).
- Looks trustworthy, feels like a real app. Material design FTW.

---

## 📂 Project Structure

(You know, the usual organized chaos. Models, utils, screens, widgets... if you wanna dig in, it’s all there.)

lib/
├── models/ # Data models (ChecklistItem, EnhancedItem, Venue etc.)
├── screens/ # App screens (Login, Signup, Checklist, VenueList)
├── utils/ # Helpers (json_storage, notification_service, checklist_helpers)
├── widgets/ # Reusable UI components (ChecklistCard, dialogs, etc.)
└── main.dart # App entry point

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
