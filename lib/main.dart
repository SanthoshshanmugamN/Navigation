import 'package:flutter/material.dart';

void main(){ // entry point
  runApp(const MyApp());
}

class MyApp extends StatelessWidget{
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: MyFirstScreen(),
    );
  }
}

class MyFirstScreen extends StatelessWidget{
  const MyFirstScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("FirstScreen"),
        centerTitle: true,
      ),
      body: Center(
        child: ElevatedButton(onPressed:(){
          Navigator.push(context, MaterialPageRoute(builder: (context)=> SecondScreen()));
        }, child: const Text("Go to SecondScreen")),
      ),
    );
  }
}

class SecondScreen extends StatelessWidget{
  const SecondScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ElevatedButton(onPressed : (){
          Navigator.pop(context);
        }, child: const Text("SecondScreen")),
      ),
    );
  }


}

