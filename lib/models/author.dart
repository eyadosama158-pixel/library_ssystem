class Author {
  final int id;
  String firstName;
  String lastName;

  Author({
    required this.id,
    required this.firstName,
    required this.lastName,
  });

  String get fullName => '$firstName $lastName';
}
