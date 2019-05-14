class User{
  String id;
  String name;
  String mobile;
  String email;
  String role;
  List<String> resources;
  String status;

  User();

  factory User.fromJson(Map<String, dynamic> parsedJson){
    return User(

    );
  }
}