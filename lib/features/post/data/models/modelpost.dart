class PostsModel {
  int id, userId;
  String title, body;
  PostsModel({required this.id, required this.userId, required this.title, required this.body});
  factory PostsModel.fromMap(Map<String, dynamic> map) {
    return PostsModel(
      id: map['id'] as int,
      userId: map['userId'] as int,
      title: map['title'] as String,
      body: map['body'] as String,
    );
  }
  Map<String, dynamic> toMap(){
    return {
      'id': id,
      'userId':userId,
      'title':title,
      'body':body
    } as Map<String, dynamic>;
  }
}