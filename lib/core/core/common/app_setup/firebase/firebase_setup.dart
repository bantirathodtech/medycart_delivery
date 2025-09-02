import 'package:firebase_core/firebase_core.dart';

Future<void> initializeFirebase() async {
  await Firebase.initializeApp();
  // Add additional Firebase setup (e.g., Crashlytics, Analytics) here
}
