class ChatModel {
  
  final String name;
  final String lastMessage;
  final String time;
  final String profilePic;
  final bool isGroup;

  ChatModel({
    required this.name,
    required this.lastMessage,
    required this.time,
    required this.profilePic,
    this.isGroup = false,
  });

  // 👇 Enhancement: Add copyWith method
  ChatModel copyWith({
    String? name,
    String? lastMessage,
    String? time,
    String? profilePic,
    bool? isGroup,
  }) {
    return ChatModel(
      name: name ?? this.name,
      lastMessage: lastMessage ?? this.lastMessage,
      time: time ?? this.time,
      profilePic: profilePic ?? this.profilePic,
      isGroup: isGroup ?? this.isGroup,
    );
  }
}