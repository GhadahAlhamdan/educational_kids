class AuthController {
  Future<bool> login(String username, String password) async {
    // Example logic
    await Future.delayed(const Duration(seconds: 1));
    if (username == "Nidhi12" && password == "nndd@10") {
      return true; // login success
    }
    return false; // login failed
  }

  Future<bool> signup(String username, String email, String password) async {
    if (username.isNotEmpty && email.isNotEmpty && password.isNotEmpty) {
      await Future.delayed(const Duration(seconds: 1));
      return true;
    }
    return false;
  }
}
