import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

class AuthService {
  AuthService._();
  static final AuthService instance = AuthService._();

  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  String _niceAuthError(FirebaseAuthException e) {
    switch (e.code) {
      case 'invalid-email':
        return 'Invalid email address.';
      case 'user-not-found':
        return 'No account found for this email.';
      case 'wrong-password':
        return 'Wrong password.';
      case 'email-already-in-use':
        return 'This email is already registered.';
      case 'weak-password':
        return 'Password is too weak (try 6+ characters).';
      case 'network-request-failed':
        return 'Network error. Check your internet.';
      default:
        return e.message ?? 'Authentication failed.';
    }
  }

  Future<String?> register({
    required String name,
    required String phone,
    required String email,
    required String password,
  }) async {
    try {
      debugPrint('REGISTER START');
      final cred = await _auth.createUserWithEmailAndPassword(
        email: email.trim().toLowerCase(),
        password: password,
      );

      final uid = cred.user!.uid;
      await _db.collection('users').doc(uid).set({
        'name': name.trim(),
        'phone': phone.trim(),
        'email': email.trim().toLowerCase(),
        'createdAt': FieldValue.serverTimestamp(),
      });

      debugPrint('REGISTER OK');
      return null;
    } on FirebaseAuthException catch (e) {
      debugPrint('REGISTER ERROR: ${e.code}');
      return _niceAuthError(e);
    } catch (e) {
      debugPrint('REGISTER UNKNOWN: $e');
      return 'Registration failed.';
    }
  }

  Future<String?> login({
    required String email,
    required String password,
  }) async {
    try {
      debugPrint('LOGIN START');
      await _auth.signInWithEmailAndPassword(
        email: email.trim().toLowerCase(),
        password: password,
      );
      debugPrint('LOGIN OK');
      return null;
    } on FirebaseAuthException catch (e) {
      debugPrint('LOGIN ERROR: ${e.code}');
      return _niceAuthError(e);
    } catch (e) {
      debugPrint('LOGIN UNKNOWN: $e');
      return 'Login failed.';
    }
  }

  Future<void> logout() async {
    await _auth.signOut();
  }
}
