# CareHack - Premium Medical Diary App

A premium Flutter application with a futuristic, elegant aesthetic designed for personal health tracking and medical diary management.

## ✨ Premium Features

### 🎨 Design System
- **Glassmorphism Effects**: Beautiful blur effects with translucent cards
- **Pastel Gradient Backgrounds**: Soft, calming color schemes
- **Material You Icons**: Modern Cupertino-style icons throughout
- **SF Pro Display Typography**: Clean, professional typography
- **Dark/Light Theme Support**: Seamless theme switching
- **Responsive Design**: Optimized for mobile and tablet

### 🎭 Visual Effects
- **Animated Transitions**: Smooth page transitions and card animations
- **Hero Transitions**: Seamless navigation between screens
- **CustomScrollView**: Premium scrolling experience
- **Soft Shadows**: Elegant depth and layering
- **Blur Effects**: Modern backdrop filtering

### 🏗️ Architecture
- **Modular Widgets**: Reusable glassmorphism components
- **State Management**: Provider pattern for scalable state
- **Custom Animations**: Smooth, performant animations
- **Premium Components**: Glassmorphic cards, buttons, and text fields

## 🎯 Design Principles

### Personal & Calming
- Soft, pastel color palette
- Gentle animations and transitions
- Intuitive, health-focused interface
- Calming visual hierarchy

### Premium Experience
- Glassmorphism effects throughout
- Smooth, responsive interactions
- Professional typography
- Elegant spacing and layout

### Health-Focused
- Medical diary functionality
- Medication tracking
- Mood and health monitoring
- Reminder system

## 🛠️ Technical Implementation

### Theme System
```dart
// Premium theme with glassmorphism support
class AppTheme {
  static const Color primaryLight = Color(0xFF6366F1); // Indigo
  static const Color primaryDark = Color(0xFF8B5CF6); // Purple
  
  // Glassmorphism colors
  static Color glassLight = Colors.white.withOpacity(0.25);
  static Color glassDark = Colors.black.withOpacity(0.25);
}
```

### Glassmorphism Components
```dart
// Reusable glassmorphic card
class GlassmorphicCard extends StatelessWidget {
  // Backdrop filter with blur effects
  // Translucent backgrounds
  // Elegant borders and shadows
}
```

### Animation System
```dart
// Smooth page transitions
class PageTransitions {
  static PageRouteBuilder<T> glassmorphic<T>({
    required Widget child,
    Duration duration = const Duration(milliseconds: 400),
  })
}
```

## 📱 Screens

### Home Dashboard
- **Welcome Section**: Personalized greeting with user avatar
- **Daily Summary**: Health metrics with animated cards
- **Quick Actions**: Grid of journal entry options
- **Today's Reminders**: Horizontal scrolling reminder cards

### Journal Features
- **Text Entries**: Rich text journaling
- **Photo Entries**: Camera and gallery integration
- **Audio Entries**: Voice recording (coming soon)
- **Mood Tracking**: Emotional state monitoring

### Navigation
- **Custom Bottom Nav**: Glassmorphic navigation bar
- **Smooth Transitions**: Hero animations between screens
- **Responsive Layout**: Adapts to different screen sizes

## 🎨 Color Palette

### Light Theme
- **Primary**: Indigo (#6366F1)
- **Secondary**: Cyan (#06B6D4)
- **Accent**: Amber (#F59E0B)
- **Background**: Soft gradient from light blue to yellow

### Dark Theme
- **Primary**: Purple (#8B5CF6)
- **Secondary**: Emerald (#10B981)
- **Accent**: Red (#EF4444)
- **Background**: Deep slate gradient

## 🚀 Getting Started

### Prerequisites
- Flutter 3.0+
- Dart 2.17+
- Android Studio / VS Code

### Installation
```bash
# Clone the repository
git clone https://github.com/your-username/carehack.git

# Navigate to project directory
cd carehack

# Install dependencies
flutter pub get

# Run the app
flutter run
```

### Dependencies
```yaml
dependencies:
  flutter:
    sdk: flutter
  provider: ^6.0.0
  image_picker: ^0.8.0
  http: ^0.13.0
  cupertino_icons: ^1.0.0
```

## 🎯 Key Features

### ✅ Implemented
- [x] Premium glassmorphism design system
- [x] Dark/light theme support
- [x] Animated transitions and page navigation
- [x] Custom glassmorphic components
- [x] Responsive design for mobile and tablets
- [x] Journal text and photo entries
- [x] Medication tracking interface
- [x] Health insights and analytics
- [x] Reminder system
- [x] Profile and settings

### 🚧 Coming Soon
- [ ] Audio recording functionality
- [ ] Advanced mood tracking
- [ ] Health data visualization
- [ ] Medication reminders
- [ ] Export and backup features
- [ ] Cloud synchronization

## 🎨 Design Inspiration

This app draws inspiration from premium health and journaling apps like:
- **Day One**: Personal journaling excellence
- **Reflectly**: Mood tracking and reflection
- **Apple Health**: Clean, medical-focused design
- **Material You**: Modern Android design principles

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## 📞 Support

For support, email support@carehack.com or join our Slack channel.

---

**CareHack** - Your premium medical diary companion ✨
