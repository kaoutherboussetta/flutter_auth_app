class Client {
  final String id;
  final String name;
  final String email;

  Client({
    required this.id,
    required this.name,
    required this.email,
  });

  factory Client.fromJson(Map<String, dynamic> json) {
    return Client(
      id: json['_id'] ?? '',
      name: json['name'] ?? '',
      email: json['email'] ?? '',
    );
  }
}