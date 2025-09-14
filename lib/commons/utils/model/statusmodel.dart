class StatusModel {
  String uid;
  String statusid;
  String username;
  String profilepic;
  String phonenumber;
  DateTime createdAt;
  List<String> statuses;
  List<String> whocansee;

  StatusModel({
    required this.uid,
    required this.statusid,
    required this.username,
    required this.profilepic,
    required this.phonenumber,
    required this.createdAt,
    required this.statuses,
    required this.whocansee,
  });

//toMap
  Map<String, dynamic> toMap() {
    return {
      "uid": uid,
      "statusid": statusid,
      "username": username,
      "profilepic": profilepic,
      "phonenumber": phonenumber,
      "createdAt": createdAt,
      "statuses": statuses,
      "whocansee": whocansee,
    };
  }

//fromMap
  factory StatusModel.fromMap(Map<String, dynamic> map) {
    return StatusModel(
      uid: map["uid"] ?? "",
      statusid: map["statusid"] ?? "",
      username: map["username"] ?? "",
      profilepic: map["profilepic"] ?? "",
      phonenumber: map["phonenumber"] ?? "",
      createdAt: DateTime.fromMillisecondsSinceEpoch(map["createdAt"]),
      statuses: List<String>.from(map["statuses"]),
      whocansee: List<String>.from(map["whocansee"]),
    );
  }
}
