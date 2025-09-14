class Chatmodel {
  final String name;
  final String profilPic;
  final String contactId;
  final DateTime timeSent;
  final String lastMessage;

  Chatmodel({
    required this.name,
    required this.profilPic,
    required this.contactId,
    required this.timeSent,
    required this.lastMessage,
  });

//tomap
  Map<String, dynamic> tomap() {
    return {
      'name': name,
      'profilePic': profilPic,
      'contactId': contactId,
      'timeSent': timeSent.millisecondsSinceEpoch,
      'lastMessage': lastMessage,
    };
  }

//frommap

  factory Chatmodel.frommap(Map<String, dynamic> map) {
    return Chatmodel(
      name: map['name'] ?? '',
      profilPic: map['profilPic'] ?? '',
      contactId: map['contactId'] ?? '',
      timeSent: DateTime.fromMillisecondsSinceEpoch(map['timeSent']),
      lastMessage: map['lastMessage'] ?? '',
    );
  }
}
