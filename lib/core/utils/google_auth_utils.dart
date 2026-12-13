import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

import '../../firebase_utils.dart';
import '../../model/my_user.dart';

class GoogleAuthUtils {
  static bool _initialized = false;

  static Future<void> _init() async {
    if (_initialized) return;
    await GoogleSignIn.instance.initialize(
      serverClientId:
      '163598376953-u41v6qmbgoc5iu1tfi0qrj2sufjo61df.apps.googleusercontent.com',
    );
    _initialized = true;
  }

  static Future<MyUser?> signInWithGoogle() async {
    await _init();
    try {
      final googleUser = await GoogleSignIn.instance.authenticate();
      final idToken = googleUser.authentication.idToken;
      final credential = GoogleAuthProvider.credential(idToken: idToken);

      final userCredential =
      await FirebaseAuth.instance.signInWithCredential(credential);
      final firebaseUser = userCredential.user!;

      MyUser? myUser =
      await FirebaseUtils.readUserFromFireStore(firebaseUser.uid);
      if (myUser == null) {
        myUser = MyUser(
          id: firebaseUser.uid,
          name: firebaseUser.displayName ?? '',
          email: firebaseUser.email ?? '',
        );
        await FirebaseUtils.addUserInFireStore(myUser);
      }
      return myUser;
    } on GoogleSignInException catch (e) {
      print('GOOGLE SIGN-IN EXCEPTION code=${e.code} description=${e.description}');
      if (e.code == GoogleSignInExceptionCode.canceled) return null;
      rethrow;
    }
  }
}