// "userId": 1,
//  "id": 1,
//  "title": "delectus aut autem",
//  "completed": false

class Todo {
  final int userId;
  final int id;
  final String title;
  final bool completed;

  Todo({
    required this.userId,
    required this.id,
    required this.title,
    required this.completed,
  });
  // factory는 생성자 앞에 붙는 키워드로 새로운 인스턴스를 무조건 생성하는 것이 아니라 재사용 또는 자식 클래스 인스턴스를 반환
  // 예) JSON 데이터를 객체로 변환할 떄 가장 많이 사용 함
  factory Todo.fromJson(Map<String, dynamic> json) {
    return Todo(
      userId: json['userId'],
      id: json['id'],
      title: json['title'],
      completed: json['completed'],
    );
  }
}
