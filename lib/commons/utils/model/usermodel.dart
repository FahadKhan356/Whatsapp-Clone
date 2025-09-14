class Usermodel {
  String name;
  String uid;
  String profilephoto;
  bool isOnline;
  List<String> groupid;
  String phoneno;

  Usermodel({
    required this.name,
    required this.uid,
    required this.profilephoto,
    required this.isOnline,
    required this.groupid,
    required this.phoneno,
  });

  Map<String, dynamic> tomap() {
    return {
      'name': name,
      'uid': uid,
      'profilephoto': profilephoto,
      'isOnline': isOnline,
      'groupid': groupid,
      'phoneno': phoneno,
    };
  }

  factory Usermodel.frommap(Map<String, dynamic> map) {
    return Usermodel(
        name: map['name'] ?? '',
        uid: map['uid'] ?? '',
        profilephoto: map['profilephoto'] ?? '',
        isOnline: map['isOnline'] ?? false,
        groupid: List<String>.from(map['groupid']),
        phoneno: map['phoneno'] ?? '');
  }
}
