# 📵 Screen Detox Challenge

**Screen Detox Challenge** is a Flutter-based digital wellbeing app designed to help users reduce phone addiction by completing screen-free challenges, building streaks, and earning rewards — all **offline** with no login or backend required.

---

## 🎯 Objective

Help users develop healthier screen habits by:
- Setting focused, screen-free challenges
- Tracking daily and long-term streaks
- Motivating users through rewards and quotes
- Keeping everything private and offline

---

## ✨ Key Features

### 🕒 Challenge System
- Predefined challenges: **30 min, 1 hr, 2 hr, 5 hr**
- Custom challenge duration
- Countdown timer runs in background
- Exiting the app before completion = challenge failed

### 🔥 Streaks & Rewards
- Daily, weekly, and longest streak tracking
- Confetti animation on successful completion
- Soft reset on failure (user-friendly)

### 💬 Motivational Quotes
- Offline quote database
- Random quote displayed after each success
- Premium quotes unlockable via Ads or IAP

### 📊 Statistics Dashboard
- Calendar view of completed detox days
- Total screen-free time
- Longest streak record

### 🔔 Notifications
- Fully offline local notifications
- Detox reminders
- Success notifications

### 🌱 Viral Growth Features
- Shareable streak cards
- Progress images for social media
- Invite-a-friend challenge (offline code-based)

---

## 🖼 App Screens (Coming Soon)
_Add screenshots here for Play Store & GitHub_

---

## 🛠 Tech Stack

- **Flutter** (Android & iOS)
- State Management: Provider / Riverpod
- Local Storage: Hive / SQLite
- Notifications: flutter_local_notifications
- Animations: Lottie
- Charts: fl_chart / charts_flutter

---

## 📁 Project Structure

lib/
├── screens/
├── widgets/
├── models/
├── services/
├── data/
└── main.dart


---

## 🚀 MVP Status

✅ Core challenge system  
✅ Streak tracking  
✅ Offline storage  
✅ Motivational rewards  
✅ Notifications  
✅ Ready for Play Store deployment  

---

## 💰 Monetization Plan

- AdMob (Interstitial & Banner Ads)
- In-App Purchases:
  - Remove Ads
  - Unlock premium quotes
  - Special long-duration challenges (e.g. Sleep Detox)

---

## 📦 Getting Started

### Prerequisites
- Flutter SDK
- Android Studio / VS Code

### Run Locally
```bash
flutter pub get
flutter run

flutter build apk --release
```

📌 Future Improvements

iOS App Store release

Advanced analytics (offline)

More challenge types

UI/UX refinements

🤝 Contributing

Contributions, ideas, and feedback are welcome!
Feel free to open issues or submit PRs.

📄 License

This project is licensed under the MIT License.

👨‍💻 Developed by

Om Mehta
Flutter Developer

---
