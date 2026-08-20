// To parse this JSON data, do
//
//     final userWithParam = userWithParamFromJson(jsonString);

import 'dart:convert';

UserWithParam userWithParamFromJson(String str) => UserWithParam.fromJson(json.decode(str));

String userWithParamToJson(UserWithParam data) => json.encode(data.toJson());

class UserWithParam {
    List<dynamic>? users;
    int? total;
    int? skip;
    int? limit;

    UserWithParam({
        this.users,
        this.total,
        this.skip,
        this.limit,
    });

    factory UserWithParam.fromJson(Map<String, dynamic> json) => UserWithParam(
        users: json["users"] == null ? [] : List<dynamic>.from(json["users"]!.map((x) => x)),
        total: json["total"],
        skip: json["skip"],
        limit: json["limit"],
    );

    Map<String, dynamic> toJson() => {
        "users": users == null ? [] : List<dynamic>.from(users!.map((x) => x)),
        "total": total,
        "skip": skip,
        "limit": limit,
    };
}
