//  "user": {
//         "id": 1,
//         "name": "ra",
//         "email": "rathavun449@gmail.com",
//         "email_verified_at": null,
//         "image": "users/tqFPeIQody6e2EcYyI3lxGsXgSL7g3olTIDcDVIP.png",
//         "created_at": "2026-08-05T03:49:14.000000Z",
//         "updated_at": "2026-08-05T03:49:14.000000Z"
//     },
//     "token": "2|g4t7su78pjQFXbpWyGcKcAWWBlEUGKHHeqK1WBGh669c206a"

class User {
  final int id;
  final String name;
  final String email;
  final String image;
  User(
      {required this.id,
      required this.name,
      required this.email,
      required this.image});

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
        id: json['id'],
        name: json['name'],
        email: json['email'],
        image: json['image']);
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'name': name, 'email': email, 'image': image};
  }
}
