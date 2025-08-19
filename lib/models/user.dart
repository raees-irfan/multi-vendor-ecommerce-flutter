import 'dart:convert';

class User {
  final String id;
  final String fullName;
  final String email;
  final String state;
  final String city;
  final String locality;
  final String password;
  final String? token;

  User({required this.id, required this.fullName, required this.email, required this.state, required this.city, required this.locality, required this.password,  this.token});

  Map<String, dynamic> toMap() {
    return <String , dynamic>{
      'id': id,
      'fullName': fullName,
      'email': email,
      'state': state,
      'city': city,
      'locality': locality,
      'password': password,
      'token': token
    };}
    //serialization: convert Map to json String
    //encodes the data from the map into json string

    //json.encode converts dart  object into json string making it suitable for communication
  String toJson() => json.encode(toMap()); 
  
// deserialization: convert json string to Map
// it can be esily manupulated and use the application for example we might want to display the user within applicattion
// users data
  factory User.fromMap(Map<String, dynamic> map) {
    return User(
      id: map['id'] as String? ?? "",
      fullName: map['fullName'] as String? ?? "",
      email: map['email'] as String? ?? "",
      state: map['state'] as String? ?? "",
      city: map['city'] as String? ?? "",
      locality: map['locality'] as String? ?? "",
      password: map['password'] as String? ?? "",
      token: map['token'] as String? ?? "",
    );

  }
  factory User.fromJson(String source) => User.fromMap(json.decode(source) as Map<String, dynamic>);
}