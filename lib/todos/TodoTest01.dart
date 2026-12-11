import 'package:flutter04_network/todos/Todo.dart';
import 'package:flutter04_network/todos/TodoRepository.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(TodoTest01());
}

class TodoTest01 extends StatefulWidget {
  const TodoTest01({super.key});

  @override
  State<TodoTest01> createState() => _TodoTest01State();
}

class _TodoTest01State extends State<TodoTest01> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text('TodoTest01 - Networ')),
        body: FutureBuilder(
          //비동기작업(Future)의 상태에 따라 UI를 동적으로 빌드해 주는 위젯
          future: TodoRepository().findAll(),
          builder: (BuildContext context, AsyncSnapshot snapshot) {
            if (snapshot.hasData) {
              List<Todo> todoList = snapshot.data;
              return ListView.builder(
                itemCount: snapshot.data.length,
                itemBuilder: (context, index) {
                  return Container(
                    padding: EdgeInsets.all(15),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("UserID : ${todoList[index].userId.toString()}"),
                        Text("ID : ${todoList[index].id.toString()}"),
                        Text("Title : ${todoList[index].title.toString()}"),
                        Text(
                          "Completed : ${todoList[index].completed.toString()}",
                        ),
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
