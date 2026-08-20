// To parse this JSON data, do
//
//     final userWithKeysSelected = userWithKeysSelectedFromJson(jsonString);

import 'dart:convert';

UserWithKeysSelected userWithKeysSelectedFromJson(String str) => UserWithKeysSelected.fromJson(json.decode(str));

String userWithKeysSelectedToJson(UserWithKeysSelected data) => json.encode(data.toJson());

class UserWithKeysSelected {
    List<User>? users;
    int? total;
    int? skip;
    int? limit;

    UserWithKeysSelected({
        this.users,
        this.total,
        this.skip,
        this.limit,
    });

    factory UserWithKeysSelected.fromJson(Map<String, dynamic> json) => UserWithKeysSelected(
        users: json["users"] == null ? [] : List<User>.from(json["users"]!.map((x) => User.fromJson(x))),
        total: json["total"],
        skip: json["skip"],
        limit: json["limit"],
    );

    Map<String, dynamic> toJson() => {
        "users": users == null ? [] : List<dynamic>.from(users!.map((x) => x.toJson())),
        "total": total,
        "skip": skip,
        "limit": limit,
    };
}

class User {
    int? id;
    String? username;
    String? password;

    User({
        this.id,
        this.username,
        this.password,
    });

    factory User.fromJson(Map<String, dynamic> json) => User(
        id: json["id"],
        username: json["username"],
        password: json["password"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "username": username,
        "password": password,
    };
}
