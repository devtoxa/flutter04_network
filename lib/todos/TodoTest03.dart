import 'package:flutter04_network/todos/Todo.dart';
import 'package:flutter04_network/todos/TodoRepository.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(TodoTest03());
}

class TodoTest03 extends StatefulWidget {
  const TodoTest03({super.key});

  @override
  State<TodoTest03> createState() => _TodoTest03State();
}

class _TodoTest03State extends State<TodoTest03> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text('TodoTest03 - Network/Dialog')),
        body: FutureBuilder(
          //비동기작업(Future)의 상태에 따라 UI를 동적으로 빌드해 주는 위젯
          future: TodoRepository().findAll(),
          builder: (BuildContext context, AsyncSnapshot snapshot) {
            if (snapshot.hasData) {
              List<Todo> todoList = snapshot.data;
              return ListView.separated(
                //구분선 추가
                itemCount: snapshot.data.length,
                separatorBuilder: (context, index) {
                  return Divider(color: Colors.grey, height: 1, thickness: 1);
                },
                itemBuilder: (context, index) {
                  return Container(
                    padding: EdgeInsets.all(15),
                    child: GestureDetector(
                      onTap: () {
                        showDialog(
                          context: context,
                          builder: (dialogContext) {
                            return AlertDialog(
                              title: const Text('클릭내용'),
                              content: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    "UserID : ${todoList[index].userId.toString()}",
                                  ),
                                  Text("ID : ${todoList[index].id.toString()}"),
                                  Text("Title : ${todoList[index].title}"),
                                  Text(
                                    "completed : ${todoList[index].completed}",
                                  ),
                                ],
                              ),
                              actions: [
                                TextButton(
                                  onPressed: () =>
                                      Navigator.of(dialogContext).pop(),
                                  child: const Text('닫기'),
                                ),
                              ],
                            );
                          },
                        );
                      },
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("UserID : ${todoList[index].userId.toString()}"),
                          Text("ID : ${todoList[index].id.toString()}"),
                          Text("Title : ${todoList[index].title}"),
                          Row(
                            children: [
                              Text('completed:'),
                              Checkbox(
                                value: todoList[index].completed,
                                onChanged: null,
                              ),
                            ],
                          ),
                        ],
                      ),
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
