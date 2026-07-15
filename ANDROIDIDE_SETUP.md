# ውህደት - NEXUS በ AndroidIDE ውስጥ ግንባታ

## AndroidIDE Setup ደረጃ በደረጃ

### ደረጃ 1: Requirements
- AndroidIDE ታተም ስሪት
- Java 17 ወይም ከላይ
- ኢንተርኔት ግንኙነት (ሥራ መግኔ)
- ቢያንስ 2GB ነፃ ቦታ

### ደረጃ 2: ፋይሎች ቅርጫታ
1. NEXUS project ZIP ፋይልን ወርድ
2. AndroidIDE ታቅፉ ሐውልት ውስጥ ተጣብቁ
   ```
   /storage/emulated/0/AndroidIDE/projects/nexus_complete/
   ```
3. ZIP ዝሙቱ (አንድሮይድ IDE ውስጥ)

### ደረጃ 3: Flutter ውስጥ ገቢ
1. AndroidIDE መክፈት
2. "New Project" → "Import Project"
3. `nexus_complete` ፉል ምረጥ
4. Android ብቻ ምረጥ

### ደረጃ 4: Gradle Configuration
```bash
# AndroidIDE Terminal ውስጥ
cd /storage/emulated/0/AndroidIDE/projects/nexus_complete

# Flutter dependencies ሪያ
flutter pub get

# ወይም Dart ብቻ
pub get
```

### ደረጃ 5: Build Configuration

#### ለ AndroidIDE Build:
```bash
# Debug APK
flutter build apk --debug

# Release APK
flutter build apk --release
```

#### Gradle Settings (محلی):
```gradle
// android/build.gradle
def localProperties = new Properties()
localProperties.load(new FileInputStream(file('local.properties')))

flutter.compileSdkVersion = 33
flutter.minSdkVersion = 21
flutter.targetSdkVersion = 33
```

### ደረጃ 6: Firebaseወደ
google-services.json አስቀድሞ በ `android/app/` ውስጥ ነው

ከሆነ አይቶ ይዋጋ:
```
google-services.json path:
android/app/google-services.json
```

### ደረጃ 7: Building for Device

#### Debug ግንባታ:
```bash
# Terminal: AndroidIDE ውስጥ
cd /storage/emulated/0/AndroidIDE/projects/nexus_complete
flutter clean
flutter pub get
flutter build apk --debug

# APK ስቶር ጊዜ:
# build/app/outputs/apk/debug/app-debug.apk
```

#### Release ግንባታ:
```bash
flutter build apk --release

# APK ስቶር ጊዜ:
# build/app/outputs/apk/release/app-release.apk
```

### ደረጃ 8: Offline ግንባታ (DNS ስህተት ከሆነ)

```bash
# 1. Gradle offline mode:
export GRADLE_OPTS="-Dorg.gradle.java.home=/opt/java/jdk-17.0.19+10 --offline"

# 2. Gradle wrapper ይፃፍ:
cd android
./gradlew assembleDebug --offline

# 3. ወይም ሙሉ መንገድ:
gradle build --offline -Dorg.gradle.java.home=/opt/java/jdk-17.0.19+10
```

### ደረጃ 9: APK ማስታወቅ

```bash
# በቀጣይ ሕብረታ:
adb install -r build/app/outputs/apk/debug/app-debug.apk

# ወይም ዝጋ በእጅ:
# 1. በ Android settings ውስጥ "Unknown sources" ፍቅደት
# 2. APK ወደ ሕብረታ ላኩ
# 3. ጥቂት ጊዜዮች ጠብቁ ለዓንስክሪብ
```

### ደረጃ 10: Troubleshooting

#### Issue: `gradle-wrapper.jar not found`
**ስሌህ:**
```bash
# gradle wrapper ዋጋ:
cd android/gradle/wrapper
wget https://services.gradle.org/distributions/gradle-7.4-all.zip
unzip gradle-7.4-all.zip
```

#### Issue: `compileSdkVersion error`
**ስሌህ:**
```gradle
// android/app/build.gradle
android {
    compileSdkVersion 33  // እንደገና አቅዶ
}
```

#### Issue: `Java path error`
**ስሌህ:**
```bash
# Java 17 ይመስረት:
export JAVA_HOME=/opt/java/jdk-17.0.19+10
export PATH=$JAVA_HOME/bin:$PATH
```

#### Issue: `Firebase dependencies not found`
**ስሌህ:**
```bash
flutter pub get --offline
# ወይም
gradle build -x test
```

#### Issue: `permission denied on gradlew`
**ስሌህ:**
```bash
chmod +x android/gradlew
./android/gradlew --version
```

### ደረጃ 11: AndroidIDE Emulator (ምርጫ)

```bash
# Device list ተክታ:
adb devices

# ዘመናዊ ሙከራ:
flutter run -d <device_id>
```

### ደረጃ 12: APK Distribution

#### በGitHub Releases:
```bash
# 1. github repo ፍጠር
# 2. Release ውስጥ APK ፃፍ
# 3. ጥቂት ተካፋ
```

#### በGDrive:
```bash
# 1. Google Drive ውስጥ ፋይል ወርድ
# 2. link ጥቂት ተካፋ
```

### Important File Locations

```
/storage/emulated/0/AndroidIDE/projects/nexus_complete/
├── lib/                    # Flutter source code
├── android/                # Android configuration
│   ├── app/
│   │   ├── build.gradle   # Build config
│   │   ├── google-services.json  # Firebase
│   │   └── src/main/AndroidManifest.xml
│   └── build.gradle
├── pubspec.yaml            # Dependencies
└── build/                  # Build output
    └── app/outputs/apk/    # APK files
```

### Gradle Wrapper Fix (PhantomEye ስሌህ)

إذا كان لديك مشاكل مع gradlew:

```bash
# Copy from PhantomEye:
cp /storage/internal_new/project/PhantomEye/gradle/wrapper/gradle-wrapper.jar \
   /storage/emulated/0/AndroidIDE/projects/nexus_complete/gradle/wrapper/

# ወይም ቀጥተኛ ወርድ:
wget -O gradle-7.4-all.zip \
  https://services.gradle.org/distributions/gradle-7.4-all.zip
unzip gradle-7.4-all.zip -d android/gradle/
```

### Performance Tips

1. **Incremental Build:**
   ```bash
   flutter build apk --incremental
   ```

2. **Parallel Gradle:**
   ```bash
   export GRADLE_OPTS="-Dorg.gradle.parallel=true"
   ```

3. **Skip Tests:**
   ```bash
   gradle build -x test
   ```

4. **Cache Management:**
   ```bash
   rm -rf .gradle build/ android/.gradle
   flutter clean
   ```

### Testing በ AndroidIDE

```bash
# Run tests
flutter test

# Run specific test
flutter test test/services/game_service_test.dart

# Coverage
flutter test --coverage
```

### Debug Mode

```bash
# Debug APK with logging
flutter run --debug -v

# Logcat monitoring
adb logcat | grep flutter
```

---

**ማስታወሪያ:**
- सभी commands AndroidIDE Terminal ውስጥ ረክቱ
- Java 17 ጥቅጥቅ ነው
- Internet ያስፈልጋል (ስላይሊ ምንድነዉ offline=offline flag)
- APK ወይዘ ዝቡ: `build/app/outputs/apk/`

Happy building! 🚀
