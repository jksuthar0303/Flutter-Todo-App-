class Validators {
  static String? email(String value) {
    if (value.isEmpty) return "Email required";
    if (!value.contains("@")) return "Invalid email";
    return null;
  }

  static String? password(String value) {
    if (value.length < 6) return "Min 6 characters required";
    return null;
  }
}
