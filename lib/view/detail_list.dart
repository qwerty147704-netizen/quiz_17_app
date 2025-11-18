import 'package:flutter/material.dart';
import 'package:get/get.dart';


class DetailList extends StatefulWidget {
  const DetailList({super.key});

  @override
  State<DetailList> createState() => _DetailListState();
}

class _DetailListState extends State<DetailList> {
  var value = Get.arguments ?? '_____';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Detail View'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Image.asset(value.imageName),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(value.workList),
            )
          ],
        ),
      ),

    );
  }
}