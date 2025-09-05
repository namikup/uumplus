import 'dart:developer';
import 'package:firebase_auth/firebase_auth.dart';

import 'package:flutter/material.dart'; // Added for BuildContext and Navigator
import 'package:google_sign_in/google_sign_in.dart';
import 'package:uumplus/screens/home_page.dart';
//import 'package:sign_in_with_apple/sign_in_with_apple.dart';
import 'package:uumplus/services/database.dart';


class AuthService {
  final _auth = FirebaseAuth.instance;

  Future<User?> createUserWithEmailAndPassword(
      String email, String password) async {
    try {
      final cred = await _auth.createUserWithEmailAndPassword(
          email: email, password: password);
      return cred.user;
    } catch (e) {
      log("Something went wrong creating user: $e");
    }
    return null;
  }

  Future<User?> loginUserWithEmailAndPassword(
      String email, String password) async {
    try {
      final cred = await _auth.signInWithEmailAndPassword(
          email: email, password: password);
      return cred.user;
    } catch (e) {
      log("Something went wrong logging in: $e");
    }
    return null;
  }

  Future<void> signInWithGoogle(BuildContext context) async {

    // Corrected initialization

    final GoogleSignIn googleSignIn = GoogleSignIn(

      scopes: <String>['email'],

    );

    try {

      final GoogleSignInAccount? googleUser = await googleSignIn.signIn();

      if (googleUser == null) {

        // User cancelled the sign-in

        log("Google sign in cancelled by user.");

        return;

      }

      final GoogleSignInAuthentication googleAuth =

      await googleUser.authentication;

      final AuthCredential credential = GoogleAuthProvider.credential(

        idToken: googleAuth.idToken,

        accessToken: googleAuth.accessToken,

      );

      UserCredential result = await _auth.signInWithCredential(credential);

      User? userDetails = result.user;

      if (userDetails != null) {

        Map<String, dynamic> userInfoMap = {

          "email": userDetails.email,

          "name": userDetails.displayName,

          "imgUrl": userDetails.photoURL,

          "id": userDetails.uid,

        };

        //Optional: Save to your Firestore database

        await DatabaseMethods()

            .addUser(userDetails.uid, userInfoMap)

            .then((value) {

          Navigator.pushReplacement(

            context,

            MaterialPageRoute(builder: (context) => HomeScreen()),

          );

        });

        log(" Google sign in successful for ${userDetails.email}");

      }

    } catch (e) {

      log(" Google sign in error: $e");

  //     Optionally show a snackbar or dialog in the UI
  //
    }

   }


   /*Future<User?> signInWithApple({List<Scope> scopes = const []}) async {
    try {
      // Ensure TheAppleSignIn, AppleIdRequest, Scope are imported from your apple sign in package
      final result = await TheAppleSignIn.performRequests(
          [AppleIdRequest(requestedScopes: scopes)]);
      switch (result.status) {
        // Ensure AuthorizationStatus is imported
        case AuthorizationStatus.authorized:
          final appleIdCredential = result.credential!; // Renamed to follow convention
          final oAuthCredential = OAuthProvider('apple.com');
          final credential = oAuthCredential.credential(
              idToken: String.fromCharCodes(appleIdCredential.identityToken!));
          // Renamed and used _auth
          final userCredential = await _auth.signInWithCredential(credential);
          final firebaseUser = userCredential.user!;
          // if (scopes.contains(Scope.fullName)) { // Ensure Scope is defined and imported
          //   final fullName = appleIdCredential.fullName;
          //   if (fullName != null &&
          //       fullName.givenName != null &&
          //       fullName.familyName != null) {
          //     final displayName = '${fullName.givenName}${fullName.familyName}';
          //     await firebaseUser.updateDisplayName(displayName);
          //   }
          // }
          return firebaseUser;
        case AuthorizationStatus.error:
          throw PlatformException(
              code: 'ERROR_AUTHORIZATION_DENIED',
              message: result.error.toString());

        case AuthorizationStatus.cancelled:
          throw PlatformException(
              code: 'ERROR_ABORTED_BY_USER', message: 'Sign in aborted by user');
        default:
          throw UnimplementedError('Apple Sign In status not handled: ${result.status}');
      }
    } catch (e) {
      log("Apple sign in error: $e");
      return null;
    }
  }*/

  Future<void> signout() async {
    try {
      await _auth.signOut();
      // Also sign out from Google and Apple if necessary
      // await GoogleSignIn().signOut(); // Corrected constructor call here if needed
      log("User signed out successfully.");
    } catch (e) {
      log("Something went wrong during sign out: $e");
    }
  }
}
