# AI Academy

A premium, multilingual Flutter learning app for practical Artificial Intelligence education.

## Product direction
- Premium dark-first interface with vivid violet/blue gradients, glass-like surfaces, generous spacing and polished motion.
- Pashto-first RTL experience, with Dari and English language choices.
- Learning paths: AI foundations, prompt engineering, AI image/video/audio creation, machine learning, deep learning, Python, automation and practical projects.
- No ChatGPT-specific learning course.
- Course discovery, learning progress, quizzes, prompt library, AI tools directory, student community and profile.
- Firebase-ready architecture; backend credentials are intentionally not committed.

## Run locally
```bash
flutter create --platforms=android .
flutter pub get
flutter run
```

## Build APK
GitHub Actions workflow: **Android APK**. Push to the default branch or run it manually. The workflow creates Android platform scaffolding if it is not present, then builds a release APK.

## Next milestones
1. Firebase Authentication and Firestore integration.
2. Admin content management and course publishing.
3. Lesson playback, downloads, quiz scoring and certificates.
4. Community moderation and user profiles.
