class Credentials {
  String email;
  String password;

  Credentials({
    this.email = '',
    this.password = '',
  });

  Credentials copyWith({
    String? email,
    String? password,
  }) {
    return Credentials(
      email: email ?? this.email,
      password: password ?? this.password,
    );
  }
}
