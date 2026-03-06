import 'package:flutter/material.dart';

/// Turkish / English app strings based on current locale.
class AppStrings {
  static String _lang(BuildContext context) =>
      Localizations.localeOf(context).languageCode;

  static bool get isTurkish => false; // use with context: _lang(context) == 'tr'

  static String appName(BuildContext context) => _lang(context) == 'tr' ? 'FNVISOR' : 'FNVISOR';
  static String tagline(BuildContext context) =>
      _lang(context) == 'tr' ? 'Şeffaf finansal analiz' : 'Transparent financial analysis';

  // Login
  static String signIn(BuildContext context) =>
      _lang(context) == 'tr' ? 'Giriş Yap' : 'Sign in';
  static String email(BuildContext context) =>
      _lang(context) == 'tr' ? 'E-posta' : 'Email';
  static String password(BuildContext context) =>
      _lang(context) == 'tr' ? 'Şifre' : 'Password';
  static String language(BuildContext context) =>
      _lang(context) == 'tr' ? 'Dil' : 'Language';
  static String turkish(BuildContext context) =>
      _lang(context) == 'tr' ? 'Türkçe' : 'Turkish';
  static String english(BuildContext context) =>
      _lang(context) == 'tr' ? 'İngilizce' : 'English';
  static String createAccount(BuildContext context) =>
      _lang(context) == 'tr' ? 'Hesap oluştur' : 'Create account';
  static String signInWithGoogle(BuildContext context) =>
      _lang(context) == 'tr' ? 'Google ile giriş yap' : 'Sign in with Google';
  static String confirmPassword(BuildContext context) =>
      _lang(context) == 'tr' ? 'Şifre tekrar' : 'Confirm password';
  static String register(BuildContext context) =>
      _lang(context) == 'tr' ? 'Kayıt ol' : 'Register';
  static String name(BuildContext context) =>
      _lang(context) == 'tr' ? 'Ad' : 'Name';
  static String alreadyHaveAccount(BuildContext context) =>
      _lang(context) == 'tr' ? 'Zaten hesabınız var mı? Giriş yapın' : 'Already have an account? Sign in';
  static String noAccountYet(BuildContext context) =>
      _lang(context) == 'tr' ? 'Hesabınız yok mu? Oluşturun' : "Don't have an account? Create one";
  static String errorInvalidCredentials(BuildContext context) =>
      _lang(context) == 'tr' ? 'E-posta veya şifre hatalı' : 'Invalid email or password';
  static String errorEmailExists(BuildContext context) =>
      _lang(context) == 'tr' ? 'Bu e-posta zaten kayıtlı' : 'This email is already registered';
  static String errorPasswordTooShort(BuildContext context) =>
      _lang(context) == 'tr' ? 'Şifre en az 6 karakter olmalı' : 'Password must be at least 6 characters';
  static String errorPasswordsDontMatch(BuildContext context) =>
      _lang(context) == 'tr' ? 'Şifreler eşleşmiyor' : 'Passwords do not match';
  static String errorGoogleSignIn(BuildContext context) =>
      _lang(context) == 'tr' ? 'Google girişi başarısız' : 'Google sign-in failed';
  static String errorConnection(BuildContext context) =>
      _lang(context) == 'tr'
          ? 'Sunucuya bağlanılamadı. Backend\'in çalıştığından emin olun (http://localhost:8000).'
          : 'Cannot connect to server. Make sure the backend is running (http://localhost:8000).';
  static String logOut(BuildContext context) =>
      _lang(context) == 'tr' ? 'Çıkış yap' : 'Log out';

  // Home
  static String dashboard(BuildContext context) =>
      _lang(context) == 'tr' ? 'Panel' : 'Dashboard';
  static String speculationScore(BuildContext context) =>
      _lang(context) == 'tr' ? 'Spekülasyon skoru' : 'Speculation score';
  static String education(BuildContext context) =>
      _lang(context) == 'tr' ? 'Eğitim' : 'Education';
  static String educationSubtitle(BuildContext context) =>
      _lang(context) == 'tr' ? 'Spekülasyon ve risk hakkında bilgi edinin' : 'Learn about speculation and risk';
  static String contributors(BuildContext context) =>
      _lang(context) == 'tr' ? 'Katkılar' : 'Contributors';

  // Education
  static String microLessons(BuildContext context) =>
      _lang(context) == 'tr' ? 'Mikro dersler' : 'Micro-lessons';
  static String lessonWhatIsSpeculation(BuildContext context) =>
      _lang(context) == 'tr' ? 'Spekülasyon nedir?' : 'What is speculation?';
  static String lessonWhatIsSpeculationSub(BuildContext context) =>
      _lang(context) == 'tr'
          ? 'Spekülasyonun temel değerden nasıl farklılaştığını öğrenin.'
          : 'Learn how speculation differs from fundamental value.';
  static String lessonHowToReadScore(BuildContext context) =>
      _lang(context) == 'tr' ? 'Skoru nasıl okunur?' : 'How to read the score';
  static String lessonHowToReadScoreSub(BuildContext context) =>
      _lang(context) == 'tr'
          ? '0–100 spekülasyon skoru ve katkıları anlayın.'
          : 'Understand the 0–100 speculation score and contributors.';
  static String completedPercent(BuildContext context, int percent) =>
      _lang(context) == 'tr' ? '%$percent tamamlandı' : '$percent% completed';

  // Disclaimer
  static String disclaimer(BuildContext context) =>
      _lang(context) == 'tr'
          ? 'Bu yatırım tavsiyesi değildir. Skorlar ve sinyaller yalnızca bilgilendirme amaçlıdır.'
          : 'This is not investment advice. Scores and signals are for information only.';

  // Levels
  static String levelHigh(BuildContext context) =>
      _lang(context) == 'tr' ? 'yüksek' : 'high';
  static String levelMedium(BuildContext context) =>
      _lang(context) == 'tr' ? 'orta' : 'medium';
  static String levelLow(BuildContext context) =>
      _lang(context) == 'tr' ? 'düşük' : 'low';
}
