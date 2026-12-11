import 'package:dio/dio.dart';
import 'package:flutter04_network/todos/Todo.dart';

class Todorepository {
  final dio = Dio();
  Future<Todo> findAll() async {
    Response responseFT = await dio.get(
      "https://jsonplaceholder.typicode.com/todos",
    );
    List<dynamic> responseBody = responseFT.data; // dynamic 컴파일 시점에 타입 검사를 끄고, 실행 (런타임) 중에 타입을 검사하거나 할당
    List<Todo> todoList = responseBody.map((e) => ).toList();
    return todoList;
  }
}
