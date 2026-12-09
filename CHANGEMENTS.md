# Corrections pour Flutter 3.44.4 et Google Play

## Nouveaux identifiants

| Application | Android (applicationId / namespace) | iOS (Bundle ID) |
|---|---|---|
| Doctor | `com.docpatcare.doctor` | `com.docpatcare.doctor` |
| Patient | `com.docpatcare.patient` | `com.docpatcare.patient` |

Modifiés dans : `android/app/build.gradle.kts` (namespace + applicationId), dossier Kotlin de
`MainActivity.kt` (`android/app/src/main/kotlin/com/docpatcare/...`), `ios/Runner.xcodeproj/project.pbxproj`,
`android/app/google-services.json`, `ios/Runner/GoogleService-Info.plist`.

**Firebase (à faire avant la mise en production)** : dans la console Firebase (projet `doctor-flutter-b8ff2`),
ajoutez deux applis Android (`com.docpatcare.doctor`, `com.docpatcare.patient`) avec les empreintes
SHA-1/SHA-256 (clé d'upload **et** clé de signature Google Play), et deux applis iOS avec les mêmes Bundle ID,
puis remplacez `google-services.json` et `GoogleService-Info.plist`. Les fichiers fournis ont seulement été
renommés pour que le build passe ; ils doivent être régénérés.

## Version (Android)

À incrémenter uniquement dans `android/app/build.gradle.kts` :

```kotlin
val appVersionCode = 1       // doit être supérieur au dernier versionCode publié
val appVersionName = "1.0.0" // version visible par les utilisateurs
```

Le champ `version` de `pubspec.yaml` ne sert plus que pour iOS.

## Pages mémoire de 16 Ko

- `packaging.jniLibs.useLegacyPackaging = false` : .so non compressées et alignées sur 16 Ko dans l'AAB.
- NDK `flutter.ndkVersion` (r28) ; `jni` est compilé avec `-z max-page-size=16384`.
- Bibliothèques natives contrôlées (segments PT_LOAD ≥ 16 Ko, arm64-v8a et x86_64) : moteur Flutter 3.44.4,
  Agora 4.6.4 + iris (agora_rtc_engine 6.6.4), Fresco 3.6 (Stripe, Patient).
- La tâche `verifier16Ko` revérifie automatiquement après chaque `flutter build appbundle --release`.

## Gradle / Android

- Passage aux scripts Kotlin (`.kts`) du modèle Flutter 3.44 : AGP 9.1.1, Gradle 9.3.1, Kotlin 2.3.20,
  google-services 4.4.4, Java 17.
- compileSdk 37 (exigé par flutter_local_notifications 23 et permission_handler), targetSdk 36, minSdk Flutter (24).
- Signature release via `android/key.properties` (storePassword, keyPassword, keyAlias, storeFile).
  Sans ce fichier, le build release est signé en debug et sera refusé par Google Play.
- Désucrage Java (`desugar_jdk_libs 2.1.4`), symboles natifs dans l'AAB, découpage ABI de l'AAB.
- Namespace attribué automatiquement aux anciens plugins qui n'en déclarent pas (flutter_app_badger).
- Patient : attribut `package` retiré de l'AndroidManifest (interdit depuis AGP 8).

## Dart / dépendances

- Contrainte SDK passée à `>=3.0.0 <4.0.0` (Doctor bloquait sur `<3.0.0`).
- Toutes les dépendances mises à jour vers des versions compatibles Flutter 3.44.4 (Firebase, Agora,
  flutter_local_notifications 23, permission_handler 13, Stripe 14.2, etc.).
- Code adapté aux nouvelles API : flutter_local_notifications (`initialize(settings:)`, `show(id:, ...)`),
  Flutterwave 1.1 (`charge(context)`), `withOpacity` → `withValues(alpha:)`, import en mauvaise casse
  (`Widget/` → `widget/`) qui cassait le build Doctor sous Linux/Windows.
- Patient : `flutter_paystack` (abandonné, incompatible) remplacé par la page de paiement officielle
  Paystack ouverte dans une WebView (flutter_inappwebview). Le montant est envoyé en sous-unités (×100)
  et le portefeuille n'est crédité que si Paystack confirme `status = success`.
- Patient : dépendances non utilisées retirées (geolocator, mailer, twilio_flutter, sendgrid_mailer,
  file_picker) et `dependency_overrides` supprimés.
- `flutter analyze` : 0 erreur, 0 avertissement.

## iOS

- Deployment target iOS 15.0 partout (exigé par Firebase 12) ; `AppFrameworkInfo.plist` au format Flutter 3.44.
- Patient : `@UIApplicationMain` → `@main` ; `Podfile.lock` supprimé (à régénérer par `pod install`).

## Commandes

```bash
flutter clean
flutter pub get
flutter build appbundle --release
```
