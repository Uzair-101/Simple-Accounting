// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AuthResult {
  User? user;
  String? error;
  AuthResult({this.user, this.error});
}

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  /// Create new user
  Future<AuthResult?> createUser(String email, String password) async {
    try {
      UserCredential userCred = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      return AuthResult(user: userCred.user);
    } on FirebaseAuthException catch (e) {
      print('Create User Error: ${e.message}');
      return AuthResult(error: e.code);
    }
  }

  /// Login existing user
  Future<AuthResult?> loginUser(String email, String password) async {
    try {
      UserCredential userCred = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return AuthResult(user: userCred.user);
    } on FirebaseAuthException catch (e) {
      print('Login Error: ${e.message}');
      return AuthResult(error: e.code);
    }
  }

  /// Logout current user
  Future<void> logoutUser() async {
    await _auth.signOut();
  }

  /// Check if user is logged in
  bool isUserLoggedIn() {
    return _auth.currentUser != null;
  }

  /// Get current user
  User? getCurrentUser() {
    return _auth.currentUser;
  }

  // Reset Password Function
  Future<AuthResult?> resetPassword(String email) async {
    try {
      await _auth.sendPasswordResetEmail(email: email.trim());
      return AuthResult(); // success, no error
    } on FirebaseAuthException catch (e) {
      print('Forgot Password Error: ${e.message}');
      return AuthResult(error: e.code);
    }
  }

  Future<AuthResult?> signInWithGoogle() async {
    try {
      // 1. Create a GoogleSignIn instance
      final GoogleSignIn googleSignIn = GoogleSignIn(scopes: ['email']);

      // 🔄 1. Sign out if a user is already signed in
      final GoogleSignInAccount? existingUser = await googleSignIn
          .signInSilently();

      if (existingUser != null) {
        print("User already signed in: ${existingUser.email}");
        await googleSignIn.disconnect();
        await FirebaseAuth.instance.signOut();
      }

      // 2. Trigger the Google Sign-In flow
      final GoogleSignInAccount? googleUser = await googleSignIn.signIn();
      print("🔹 GoogleSignInAccount:");
      print("Display Name: ${googleUser?.displayName}");
      print("Email: ${googleUser?.email}");
      print("ID: ${googleUser?.id}");

      if (googleUser == null) {
        // The user canceled the sign-in
        print('Google sign-in was cancelled.');
        return null;
      }

      // 3. Get Google Sign-In authentication tokens
      final GoogleSignInAuthentication googleAuth =
          await googleUser.authentication;

      print("\n🔹 GoogleSignInAuthentication:");
      print("Access Token: ${googleAuth.accessToken}");
      print("ID Token: ${googleAuth.idToken}");

      // 4. Create a credential to use with Firebase
      final AuthCredential credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      print(credential.providerId);

      // 5. Sign in to Firebase with the Google credential
      final UserCredential userCredential = await FirebaseAuth.instance
          .signInWithCredential(credential);

      print('Google sign-in successful: ${userCredential.user?.email}');

      print("\n🔹 Firebase UserCredential:");
      print("UID: ${userCredential.user?.uid}");
      print("Email: ${userCredential.user?.email}");
      print("Name: ${userCredential.user?.displayName}");
      print("Photo: ${userCredential.user?.photoURL}");
      print("Provider: ${userCredential.user?.providerData.first.providerId}");

      print("Is New User: ${userCredential.additionalUserInfo?.isNewUser}");

      return AuthResult(user: userCredential.user);
    } on FirebaseAuthException catch (e) {
      print('Error during Google sign-in: $e');
      return AuthResult(error: e.code);
    }
  }
}
