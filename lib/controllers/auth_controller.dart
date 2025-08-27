class AuthController {
  static bool login(String email, String password) {
    return email.isNotEmpty && password.isNotEmpty;
  }

  static bool register(String email, String password) {
    return email.isNotEmpty && password.isNotEmpty;
  }
}
