import 'package:flutter04_network/todos/Todo.dart';
import 'package:flutter04_network/todos/TodoRepository.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(TodoTest02());
}

class TodoTest02 extends StatefulWidget {
  const TodoTest02({super.key});

  @override
  State<TodoTest02> createState() => _TodoTest02State();
}

class _TodoTest02State extends State<TodoTest02> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text('TodoTest02 - Network')),
        body: FutureBuilder(
          //비동기작업(Future)의 상태에 따라 UI를 동적으로 빌드해 주는 위젯
          future: TodoRepository().findAll(),
          builder: (BuildContext context, AsyncSnapshot snapshot) {
            if (snapshot.hasData) {
              List<Todo> todoList = snapshot.data;
              return ListView.separated(
                itemCount: snapshot.data.length,
                separatorBuilder: (context, index) {
                  return Divider(color: Colors.grey, height: 1, thickness: 1);
                },
                itemBuilder: (context, index) {
                  return Container(
                    padding: EdgeInsets.all(15),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("UserID : ${todoList[index].userId.toString()}"),
                        Text("ID : ${todoList[index].id.toString()}"),
                        Text("Title : ${todoList[index].title}"),
                        Text("completed : ${todoList[index].completed}"),
                      ],
                    ),
                  );
                },
              );
            } else if (snapshot.hasError) {
              return Center(
                child: Text("Error!!", style: TextStyle(color: Colors.red)),
              );
            } else {
              return Center(child: CircularProgressIndicator(strokeWidth: 2));
            }
          },
        ),
      ),
    );
  }
}
