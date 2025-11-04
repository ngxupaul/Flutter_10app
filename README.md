# Personal Profile App

A clean, responsive personal portfolio app built with Flutter.

## Student Information

- **Name**: Nguyen Xuan Phong
- **Student ID**: 22IT221

## Features

- **Personal Information Display**: Showcase your name, email, phone, and location
- **Profile Picture**: Circular avatar displaying your profile image
- **Skills Section**: List your technical skills with icons
- **Social Links**: Quick access to your LinkedIn, GitHub, Twitter, and portfolio
- **Dark Mode Toggle**: Switch between light and dark themes
- **Responsive Layout**: Adapts to different screen sizes

## Technical Requirements Met

- ✅ `Column` - Used for vertical layout
- ✅ `ListTile` - Used for displaying personal info, skills, and social links
- ✅ `CircleAvatar` - Used for profile picture
- ✅ `Card` - Used for grouping information sections
- ✅ Responsive layout
- ✅ Dark mode toggle

## Getting Started

### Prerequisites

1. **Install Flutter** (if not already installed):
   - Visit [flutter.dev](https://flutter.dev/docs/get-started/install/macos) for macOS installation
   - Or install via Homebrew: `brew install --cask flutter`
   - Verify installation: `flutter doctor`

2. **Install Xcode** (for iOS development on macOS):
   - Available from the Mac App Store
   - Or install command line tools: `xcode-select --install`

3. **Set up an Emulator/Simulator** (optional):
   - For iOS: Open Xcode → Window → Devices and Simulators
   - For Android: Install Android Studio and set up an AVD

### Running the App

1. **Navigate to the project directory:**
   ```bash
   cd /Users/paul/Desktop/Moblie_vku/10App_Flutter
   ```

2. **Install dependencies:**
   ```bash
   flutter pub get
   ```

3. **Check Flutter setup:**
   ```bash
   flutter doctor
   ```

4. **Run the app:**
   ```bash
   flutter run
   ```
   
   Or specify a device:
   ```bash
   flutter run -d <device-id>  # iOS Simulator, Chrome, etc.
   ```

5. **List available devices:**
   ```bash
   flutter devices
   ```

### Alternative: Run on Web

If you want to test quickly without setting up mobile emulators:

```bash
flutter run -d chrome
```

### Alternative: Run on iOS Simulator

```bash
open -a Simulator  # Opens iOS Simulator
flutter run
```

## Screenshots

Below are screenshots of the app running:

![Home Screen](assets/Screenshot%202025-11-04%20at%2014.12.15.png)

![Details Screen](assets/Screenshot%202025-11-04%20at%2014.12.27.png)

![Screenshot](assets/Screenshot%202025-11-04%20at%2014.33.56.png)

![Screenshot](assets/Screenshot%202025-11-04%20at%2014.34.03.png)

![Screenshot](assets/Screenshot%202025-11-04%20at%2014.34.17.png)

![Screenshot](assets/Screenshot%202025-11-04%20at%2014.34.20.png)

![Screenshot](assets/Screenshot%202025-11-04%20at%2014.34.28.png)

![Screenshot](assets/Screenshot%202025-11-04%20at%2014.34.35.png)

![Screenshot](assets/Screenshot%202025-11-04%20at%2014.34.43.png)

![Screenshot](assets/Screenshot%202025-11-04%20at%2014.34.51.png)

![Screenshot](assets/Screenshot%202025-11-04%20at%2014.35.11.png)

![Screenshot](assets/Screenshot%202025-11-04%20at%2014.35.19.png)

![Screenshot](assets/Screenshot%202025-11-04%20at%2014.35.22.png)

![Screenshot](assets/Screenshot%202025-11-04%20at%2014.35.24.png)

## Customization

You can customize the app by editing `lib/main.dart`:
- Update personal information (name, email, phone, location)
- Change profile picture URL
- Modify skills list
- Update social media links
- Adjust colors and styling

