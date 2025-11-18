import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';


class AddList extends StatefulWidget {
  const AddList({super.key});

  @override
  State<AddList> createState() => _AddListState();
}

class _AddListState extends State<AddList> {
  late List<String> imageList;
  late int selectedItem;
  late TextEditingController textEditingController;

  var value = Get.arguments ?? '____';

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    textEditingController = TextEditingController();
    imageList = [
      'images/cart.png',
      'images/clock.png',
      'images/pencil.png',
    ];
    selectedItem = 0;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Add View')),
      body: Center(
        child: Column(
          children: [
            SizedBox(
              width: 300,
              height: 250,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Image.asset(imageList[selectedItem], width: 100,),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: SizedBox(
                      width: 150,
                      height: 100,
                      child: CupertinoPicker(
                        itemExtent: 50, 
                        scrollController: FixedExtentScrollController(initialItem: 0),
                        onSelectedItemChanged: (value) {
                          selectedItem = value;
                          setState(() {});
                        }, 
                        children: List.generate(
                          3, 
                          (index) => Center(
                            child: Image.asset(
                              imageList[index],
                              width: 50,
                            ),
                          ),
                        )
                      ),
                    ),
                  ),
                ],
              ),
            ),
            
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: TextField(
                controller: textEditingController,
                decoration: InputDecoration(
                  labelText: '목록을 입력하세요',
                  border: UnderlineInputBorder(),
                ),
                keyboardType: TextInputType.text,
              ),
            ),
            ElevatedButton(
              onPressed: () => addList(), 
              child: Text('OK')
              ),
          ],
        ),
      ),
    );
  } // build

  // ----- Functions -----

  addList() {
    if (textEditingController.text.trim().isNotEmpty) {
      Get.back(result: [imageList[selectedItem], textEditingController.text]);
      setState(() {});
    } else {
      errorSnackBar();
    }
  }

  errorSnackBar() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('글자를 입력하세요'),
        duration: Duration(seconds: 2),
        backgroundColor: Colors.red,
      ),
    );
  }
}
