class CommentList {
  List<Comment>? records;

  CommentList({this.records});

  CommentList.fromJson(Map<String, dynamic> json) {
    if (json['records'] != null) {
      records = <Comment>[];
      json['records'].forEach((v) {
        records!.add(Comment.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (records != null) {
      data['records'] = records!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Comment {
  String? id;
  String? content;
  String? createdAt;
  String? userName;

  Comment({this.id, this.content, this.createdAt, this.userName});

  Comment.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    content = json['content'];
    createdAt = json['createdAt'];
    userName = json['userName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['content'] = content;
    data['createdAt'] = createdAt;
    data['userName'] = userName;
    return data;
  }
}
