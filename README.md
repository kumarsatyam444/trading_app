# 📈 Real-Time Trading App

A beautiful and performant Flutter application that displays real-time stock prices with smooth animations and an intuitive user interface.

![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white)
![License](https://img.shields.io/badge/License-MIT-green.svg?style=for-the-badge)

## ✨ Features

### 🎯 **Core Features**
- **Real-time Stock Updates**: 50 stocks updating every 500ms via WebSocket simulation
- **Live Trading Dashboard**: Beautiful dark theme with gradient backgrounds
- **Dynamic Sorting**: Sort by Symbol, Price, or Change percentage with animated indicators
- **Performance Optimized**: Efficient ListView.builder with fixed item heights
- **Responsive Design**: Adapts to different screen sizes and orientations

### 🎨 **UI/UX Excellence**
- **Sliding Tab Indicator**: Red gradient slider that smoothly animates between sorting tabs
- **Price Change Animations**: Color flash animations when stock prices change
- **Connection Status**: Live indicator showing WebSocket connection status
- **Shimmer Loading**: Elegant loading animations while data is being fetched
- **Trend Icons**: Visual indicators for price movements (up/down arrows)

### 🚀 **Performance Features**
- **Optimized Rendering**: Only rebuilds changed components using Provider state management
- **Smooth Animations**: 60fps animations with proper animation controllers
- **Memory Efficient**: Smart widget recycling and minimal memory footprint
- **Fast Scrolling**: BouncingScrollPhysics for natural iOS-style scrolling

## 📱 Screenshots

| Dashboard | Sorting | Live Updates |
|-----------|---------|--------------|
| ![Dashboard](screenshots/dashboard.png) | ![Sorting](screenshots/sorting.png) | ![Updates](screenshots/updates.png) |

*Note: Add actual screenshots to the `screenshots/` folder*

## 🏗️ Technical Architecture

### **State Management**
- **Provider Pattern**: Centralized state management for stock data
- **ChangeNotifier**: Efficient rebuilds only when necessary
- **Consumer Widgets**: Selective UI updates for optimal performance

### **Data Layer**
```
├── models/
│   └── stock.dart              # Stock data model
├── services/
│   └── websocket_service.dart  # WebSocket simulation service
└── providers/
    └── stock_provider.dart     # State management
```

### **UI Architecture**
```
├── screens/
│   └── trading_screen.dart     # Main trading screen
├── widgets/
│   └── stock_list_item.dart    # Individual stock item widget
└── theme/
    └── app_theme.dart          # App-wide theming
```

## 🛠️ Installation & Setup

### **Prerequisites**
- Flutter SDK (^3.8.1)
- Dart SDK (^3.8.1)
- Android Studio / VS Code
- Git

### **Getting Started**

1. **Clone the repository**
```bash
git clone https://github.com/yourusername/trading_app.git
cd trading_app
```

2. **Install dependencies**
```bash
flutter pub get
```

3. **Run the app**
```bash
# For development
flutter run

# For specific platform
flutter run -d windows
flutter run -d chrome
flutter run -d android
```

4. **Build for production**
```bash
# Android APK
flutter build apk

# Windows
flutter build windows

# Web
flutter build web
```

## 📦 Dependencies

### **Core Dependencies**
```yaml
dependencies:
  flutter: sdk: flutter
  provider: ^6.1.1          # State management
  web_socket_channel: ^2.4.5 # WebSocket communication
  http: ^1.2.0              # HTTP requests
  
  # UI Enhancement
  shimmer: ^3.0.0           # Loading animations
  animate_do: ^3.3.4        # Animation library
  google_fonts: ^6.1.0     # Custom fonts
  cupertino_icons: ^1.0.8   # iOS style icons
```

### **Dev Dependencies**
```yaml
dev_dependencies:
  flutter_test: sdk: flutter
  flutter_lints: ^5.0.0     # Linting rules
```

## 🎯 Usage

### **Basic Navigation**
1. **Launch the app** - The trading dashboard will load automatically
2. **View live data** - 50 stocks update in real-time every 500ms
3. **Sort stocks** - Tap on Symbol, Price, or Change tabs to sort
4. **Monitor connection** - Check the LIVE/OFFLINE indicator in the header

### **Sorting Options**
- **Symbol**: Alphabetical sorting by stock symbol (AAPL, GOOGL, etc.)
- **Price**: Sort by current stock price (ascending/descending)
- **Change**: Sort by percentage change (gains/losses)

### **Visual Indicators**
- 🟢 **Green**: Positive price changes (gains)
- 🔴 **Red**: Negative price changes (losses)
- ⚡ **Flash Animation**: Indicates real-time price updates
- 🔴 **Sliding Tab**: Shows currently active sorting method

## 📁 Project Structure

```
lib/
├── main.dart                   # App entry point
├── models/
│   └── stock.dart             # Stock data model
├── services/
│   └── websocket_service.dart # Real-time data service
├── providers/
│   └── stock_provider.dart    # State management
├── screens/
│   └── trading_screen.dart    # Main UI screen
├── widgets/
│   └── stock_list_item.dart   # Stock item widget
└── theme/
    └── app_theme.dart         # App theming
```

## ⚡ Performance Optimizations

### **ListView Optimization**
- **Fixed itemExtent**: `88px` height for consistent scrolling performance
- **ValueKey**: Proper widget recycling for 50+ items
- **Builder Pattern**: Only visible items are rendered

### **State Management Efficiency**
- **Selective Updates**: Only changed stocks trigger rebuilds
- **Provider Pattern**: Minimal widget tree rebuilds
- **Smart Sorting**: In-memory sorting without API calls

### **Animation Performance**
- **Animation Controllers**: Proper disposal to prevent memory leaks
- **Optimized Curves**: easeInOut for smooth transitions
- **Color Animations**: Hardware-accelerated color transitions

## 🧪 Testing

```bash
# Run all tests
flutter test

# Run with coverage
flutter test --coverage

# Widget tests
flutter test test/widget_test.dart
```

## 🤝 Contributing

1. **Fork the repository**
2. **Create your feature branch** (`git checkout -b feature/AmazingFeature`)
3. **Commit your changes** (`git commit -m 'Add some AmazingFeature'`)
4. **Push to the branch** (`git push origin feature/AmazingFeature`)
5. **Open a Pull Request**

### **Development Guidelines**
- Follow [Effective Dart](https://dart.dev/guides/language/effective-dart) guidelines
- Add tests for new features
- Update documentation for API changes
- Use meaningful commit messages






## 👏 Acknowledgments

- **Flutter Team** - For the amazing framework
- **Provider Package** - For efficient state management
- **Google Fonts** - For beautiful typography
- **Community** - For inspiration and feedback

---

<div align="center">

**⭐ Star this repository if you found it helpful!**

Made with ❤️ using Flutter

[Report Bug](https://github.com/yourusername/trading_app/issues) | [Request Feature](https://github.com/yourusername/trading_app/issues) | [Documentation](https://github.com/yourusername/trading_app/wiki)

</div>
