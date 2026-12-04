import 'package:evently_app/features/auth/models/app_user.dart';
import 'package:flutter/foundation.dart';
import '../../../core/services/firebase_utils.dart';

class AuthProvider extends ChangeNotifier {
  String _errorMessage = '';
  String get errorMessage => _errorMessage;
  bool isLoading = false;

  AuthProvider();

  Future<AppUser?> register(String email, String password, String name) async {
    isLoading = true;
    _errorMessage = '';
    notifyListeners();

    try {
      return await FirebaseUtils.signUp(
        email: email,
        password: password,
        name: name,
      );
    } catch (e) {
      _errorMessage = e.toString().replaceFirst('Exception: ', '');
      return null;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> signIn(String email, String password) async {
    isLoading = true;
    _errorMessage = '';
    notifyListeners();

    try {
      await FirebaseUtils.signIn(email: email, password: password);
      return true;
    } catch (e) {
      _errorMessage = e.toString().replaceFirst('Exception: ', '');
      return false;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> resetPassword({required String email}) async {
    isLoading = true;
    _errorMessage = '';
    notifyListeners();
    try {
      await FirebaseUtils.resetPassword(email: email);
    } catch (e) {
      _errorMessage = e.toString().replaceFirst('Exception: ', '');
    }
    isLoading = false;
    notifyListeners();
  }
  Future<void> logOut() async {
    isLoading = true;
    _errorMessage = '';
    notifyListeners();
    try {
      await FirebaseUtils.logOut();
    } catch (e) {
      _errorMessage = e.toString().replaceFirst('Exception: ', '');
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
