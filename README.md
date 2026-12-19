<!-- Dil Seçimi / Language Selection -->

<p align="center">
   <a href="https://github.com/mertguner/sound_generator/raw/master/README.md">🇬🇧 English</a> | <a href="https://github.com/mertguner/sound_generator/raw/master/README_TR.md">🇹🇷 Türkçe</a>
</p>

---

## 🇬🇧 English

### Sound Generator

Community-maintained fork of [mertguner/sound_generator](https://github.com/mertguner/sound_generator), republished as **`sound_generator_advanced`** on [pub.dev](https://pub.dev/packages/sound_generator_advanced). Maintained by [Nafis Kabbo](https://github.com/nafiskabbo). Issues and pull requests are welcome at [nafiskabbo/sound_generator_advanced](https://github.com/nafiskabbo/sound_generator_advanced).

**Sound Generator** is a procedural audio plugin for Flutter applications. It enables smooth frequency transitions and allows users to visualize signal waveforms in real-time.

### 🔧 Features

- Procedural sound generation with seamless frequency changes.
- Real-time waveform visualization.
- Supports various waveform types: sine, square, triangle, and sawtooth.
- Cross-platform support for Android and iOS (with Swift Package Manager support via AudioKit 5 + SoundpipeAudioKit on iOS 13+).
- Includes an example application for demonstration purposes.

### 🚀 Getting Started

1. Add the plugin to your `pubspec.yaml` file:
   ```yaml
   dependencies:
     sound_generator_advanced: ^2.0.0
   ```

2. Run **flutter pub get** to fetch the package.

3. Import and utilize the plugin in your Dart code:
   ```dart
   import 'package:sound_generator_advanced/sound_generator.dart';
   import 'package:sound_generator_advanced/wave_types.dart';
   ```

### Migrating from `sound_generator`

Replace `sound_generator` with `sound_generator_advanced` in your `pubspec.yaml` and update your imports from `package:sound_generator/...` to `package:sound_generator_advanced/...`. In `2.0.0+`, `waveTypes.dart` / `waveTypes` were renamed to `wave_types.dart` / `WaveTypes`.

> **Note (iOS):** Because AudioKit 5 is distributed via Swift Package Manager only, your Flutter project must have Flutter Swift Package Manager enabled (default in Flutter 3.44+).

📸 Screenshot
<p>
  <img src="https://github.com/mertguner/sound_generator/raw/master/Screenshot.png" width="350" title="hover text" alt="">
</p>

📄 License
This project is licensed under the MIT License.
