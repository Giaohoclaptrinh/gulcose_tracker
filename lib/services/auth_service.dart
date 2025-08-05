import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AuthServices {
  static final FirebaseAuth _auth = FirebaseAuth.instance;
  static final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Đăng ký người dùng
  static Future<User?> signUpWithEmail(String email, String password, String displayName) async {
    try {
      final UserCredential result = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      final User? user = result.user;

      if (user != null) {
        // ✅ Cập nhật displayName vào FirebaseAuth
        await user.updateDisplayName(displayName);
        await user.reload(); // cập nhật lại phiên người dùng hiện tại

        // ✅ Lưu thêm thông tin vào Firestore
        await _firestore.collection('users').doc(user.uid).set({
          'uid': user.uid,
          'email': email,
          'password': password,
          'displayName': displayName,
          'createdAt': FieldValue.serverTimestamp(),
        });

        return FirebaseAuth.instance.currentUser; // return user đã cập nhật
      }

      return null;
    } catch (e) {
      rethrow;
    }
  }


  // Đăng nhập
  static Future<User?> signInWithEmail(String email, String password) async {
    try {
      final UserCredential result = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return result.user;
    } catch (e) {
      rethrow;
    }
  }

  // Đăng xuất
  static Future<void> signOut() async {
    await _auth.signOut();
  }

  // Stream thay đổi trạng thái đăng nhập
  static Stream<User?> get userChanges => _auth.authStateChanges();
}
