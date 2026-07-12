import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
import 'package:fruithub/core/errors/exeption.dart';
import 'dart:developer';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:flutter/foundation.dart';

class FirebaseAuthServices {
  Future deleteUser() async {
    await FirebaseAuth.instance.currentUser!.delete();
  }

  Future<User> createUserWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    try {
      final credential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(email: email, password: password);
      return credential.user!;
    } on FirebaseAuthException catch (e) {
      if (e.code == 'weak-password') {
        throw CustomException(
          message:
              '\u0643\u0644\u0645\u0629 \u0627\u0644\u0645\u0631\u0648\u0631 \u0636\u0639\u064a\u0641\u0629',
        );
      } else if (e.code == 'email-already-in-use') {
        throw CustomException(
          message:
              '\u0647\u0630\u0627 \u0627\u0644\u0628\u0631\u064a\u062f \u0645\u0633\u062c\u0644 \u0628\u0627\u0644\u0641\u0639\u0644',
        );
      } else if (e.code == 'invalid-email') {
        throw CustomException(
          message:
              '\u0627\u0644\u0628\u0631\u064a\u062f \u0627\u0644\u0625\u0644\u0643\u062a\u0631\u0648\u0646\u064a \u063a\u064a\u0631 \u0635\u062d\u064a\u062d',
        );
      } else {
        throw CustomException(
          message:
              '\u062d\u062f\u062b \u062e\u0637\u0623\u060c \u062d\u0627\u0648\u0644 \u0645\u0631\u0629 \u0623\u062e\u0631\u0649',
        );
      }
    }
    //throw CustomException(message: 'لقد حدث خطأ ما. الرجاء المحاولة مرة اخرى');
  }

  Future<User> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    try {
      final credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return credential.user!;
    } on FirebaseAuthException catch (e) {
      log(
        "Exception in FirebaseAuthService.createUserWithEmailAndPassword:${e.toString()} and code is ${e.code}",
      );
      if (e.code == 'user-not-found' ||
          e.code == 'wrong-password' ||
          e.code == 'invalid-credential') {
        throw CustomException(
          message:
              '\u0627\u0644\u0628\u0631\u064a\u062f \u0623\u0648 \u0643\u0644\u0645\u0629 \u0627\u0644\u0645\u0631\u0648\u0631 \u063a\u064a\u0631 \u0635\u062d\u064a\u062d\u0629',
        );
      } else if (e.code == 'invalid-email') {
        throw CustomException(
          message:
              '\u0627\u0644\u0628\u0631\u064a\u062f \u0627\u0644\u0625\u0644\u0643\u062a\u0631\u0648\u0646\u064a \u063a\u064a\u0631 \u0635\u062d\u064a\u062d',
        );
      } else if (e.code == 'network-request-failed') {
        throw CustomException(
          message:
              '\u062a\u0623\u0643\u062f \u0645\u0646 \u0627\u0644\u0627\u062a\u0635\u0627\u0644 \u0628\u0627\u0644\u0625\u0646\u062a\u0631\u0646\u062a',
        );
      } else if (e.code == 'too-many-requests') {
        throw CustomException(
          message:
              '\u0645\u062d\u0627\u0648\u0644\u0627\u062a \u0643\u062b\u064a\u0631\u0629\u060c \u0627\u0646\u062a\u0638\u0631 \u0642\u0644\u064a\u0644\u0627\u064b \u062b\u0645 \u062d\u0627\u0648\u0644 \u0645\u0631\u0629 \u0623\u062e\u0631\u0649',
        );
      } else {
        throw CustomException(
          message:
              '\u062d\u062f\u062b \u062e\u0637\u0623 \u0641\u064a \u062a\u0633\u062c\u064a\u0644 \u0627\u0644\u062f\u062e\u0648\u0644',
        );
      }
    } catch (e) {
      log(
        "Exception in FirebaseAuthService.signInWithEmailAndPassword:${e.toString()}",
      );
      throw CustomException(
        message: 'لقد حدث خطأ ما. الرجاء المحاولة مرة اخرى',
      );
    }
  }

  Future<User> signInWithGoogle() async {
    try {
      if (kIsWeb) {
        return (await FirebaseAuth.instance.signInWithPopup(
          GoogleAuthProvider(),
        )).user!;
      }

      await GoogleSignIn.instance.initialize(
        clientId: null,
        serverClientId: null,
      );

      final googleUser = await GoogleSignIn.instance.authenticate(
        scopeHint: ['email', 'profile'],
      );

      final googleAuth = googleUser.authentication;
      final credential = GoogleAuthProvider.credential(
        idToken: googleAuth.idToken,
      );

      return (await FirebaseAuth.instance.signInWithCredential(
        credential,
      )).user!;
    } on FirebaseAuthException catch (e) {
      log(
        'Exception in FirebaseAuthService.signInWithGoogle:${e.toString()} and code is ${e.code}',
      );
      throw CustomException(
        message: 'Google sign-in failed. Please try again.',
      );
    } catch (e) {
      log("Exception in FirebaseAuthService.signInWithGoogle:${e.toString()}");
      throw CustomException(
        message: 'لقد حدث خطأ ما. الرجاء المحاولة مرة اخرى',
      );
    }
  }

  Future<User> signInWithFacebook() async {
    try {
      if (kIsWeb) {
        return (await FirebaseAuth.instance.signInWithPopup(
          FacebookAuthProvider(),
        )).user!;
      }

      final loginResult = await FacebookAuth.instance.login(
        permissions: ['email', 'public_profile'],
      );

      if (loginResult.status != LoginStatus.success ||
          loginResult.accessToken == null) {
        throw CustomException(
          message: 'Facebook sign-in was cancelled or failed.',
        );
      }

      final credential = FacebookAuthProvider.credential(
        loginResult.accessToken!.tokenString,
      );

      return (await FirebaseAuth.instance.signInWithCredential(
        credential,
      )).user!;
    } on FirebaseAuthException catch (e) {
      log(
        'Exception in FirebaseAuthService.signInWithFacebook:${e.toString()} and code is ${e.code}',
      );
      throw CustomException(
        message: 'Facebook sign-in failed. Please try again.',
      );
    } on CustomException {
      rethrow;
    } catch (e) {
      log(
        "Exception in FirebaseAuthService.signInWithFacebook:${e.toString()}",
      );
      throw CustomException(
        message: 'Ù„Ù‚Ø¯ Ø­Ø¯Ø« Ø®Ø·Ø§Ù” Ù…Ø§. Ø§Ù„Ø±Ø¬Ø§Ø¡ Ø§Ù„Ù…Ø­Ø§ÙˆÙ„Ø© Ù…Ø±Ø© Ø§Ø®Ø±Ù‰',
      );
    }
  }

  Future<User> signInWithGithub() async {
    try {
      final githubProvider =
          GithubAuthProvider()
            ..addScope('read:user')
            ..addScope('user:email');

      final userCredential =
          kIsWeb
              ? await FirebaseAuth.instance.signInWithPopup(githubProvider)
              : await FirebaseAuth.instance.signInWithProvider(githubProvider);

      return userCredential.user!;
    } on FirebaseAuthException catch (e) {
      log(
        'Exception in FirebaseAuthService.signInWithGithub:${e.toString()} and code is ${e.code}',
      );
      throw CustomException(
        message: 'GitHub sign-in failed. Please try again.',
      );
    } catch (e) {
      log("Exception in FirebaseAuthService.signInWithGithub:${e.toString()}");
      throw CustomException(
        message: 'Ù„Ù‚Ø¯ Ø­Ø¯Ø« Ø®Ø·Ø§Ù” Ù…Ø§. Ø§Ù„Ø±Ø¬Ø§Ø¡ Ø§Ù„Ù…Ø­Ø§ÙˆÙ„Ø© Ù…Ø±Ø© Ø§Ø®Ø±Ù‰',
      );
    }
  }
}
