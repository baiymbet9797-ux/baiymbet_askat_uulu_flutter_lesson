class AppUser {
  final String name;
  final String phone;
  final String pointName;
  final String marketName;
  final String password;
  final bool isAgent;

  AppUser({
    required this.name,
    required this.phone,
    required this.marketName,
    required this.pointName,
    required this.password,
    this.isAgent = false,
  });
}
