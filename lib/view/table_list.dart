import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:quiz_17_app/model/todo_list.dart';
import 'package:quiz_17_app/view/add_list.dart';
import 'package:quiz_17_app/view/detail_list.dart';


class TableList extends StatefulWidget {
  const TableList({super.key});

  @override
  State<TableList> createState() => _HomeState();
}

class _HomeState extends State<TableList> {
  late List<TodoList> todoList; // 할일 저장, list 안에 들어갈 type : TodoList

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    todoList = [];
    addData();
  }

  addData() {
    todoList.add(TodoList(imageName: 'images/cart.png', workList: '책 구매'));
    todoList.add(TodoList(imageName: 'images/clock.png', workList: '철수와 약속'));
    todoList.add(
      TodoList(imageName: 'images/pencil.png', workList: '스터디 준비하기'),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Main View'),
        actions: [
          IconButton(
            onPressed: () 
              async{
                var returnValue = await Get.to(AddList());
                if(returnValue != null){
                  todoList.add(TodoList(imageName: returnValue[0], workList: returnValue[1]));
                }
                setState(() {});
              },
            icon: Icon(Icons.add),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Center(
          child: ListView.builder(
            itemCount: todoList.length,
            itemBuilder: (context, index) {
              return Dismissible(
                direction: DismissDirection.endToStart,
                key: ValueKey(todoList[index]),
                onDismissed: (direction) {
                  todoList.remove(todoList[index]);
                  setState(() {});
                },
                background: Container(
                  color: Colors.grey[300],
                  alignment: Alignment.center,
                  child: Icon(Icons.delete_outline),
                ),
                child: GestureDetector(
                  onTap: () {
                    Get.to(
                      DetailList(),
                      arguments: todoList[index]
                    );
                  },
                  child: SizedBox(
                    height: 80,
                    child: Card(
                      child: Row(
                        children: [
                          Image.asset(todoList[index].imageName),
                          Text('   ${todoList[index].workList}'),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  } // build
}