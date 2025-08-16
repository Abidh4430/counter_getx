import 'package:counter_getx/counter_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class CounterScreen extends StatefulWidget{
  @override
  State<CounterScreen> createState()=> _CounterScreenState();
}
class _CounterScreenState extends State<CounterScreen>{
  @override
  Widget build(BuildContext context){
    final CounterController c=Get.put(CounterController());
    return Scaffold(
      appBar: AppBar(title: Text("Counter App"),
      backgroundColor: Colors.blue,centerTitle: true,),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Obx(()=>Text("Count:${c.count}")),
            SizedBox(height: 20),
            
            Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  FloatingActionButton(onPressed: (){
                    c.increment();
                  },child: Text("+")),
                  SizedBox(width: 10),
                  FloatingActionButton(onPressed: (){
                    c.decrement();
                  },child: Text("-")),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}