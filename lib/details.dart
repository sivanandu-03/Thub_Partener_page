import 'package:flutter/material.dart';

class Details extends StatelessWidget {
  final String name;
  const Details({super.key,required this.name});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepPurpleAccent,
        title: Center(
          child: Text(name,style: TextStyle(color: Colors.white,fontSize: 30),),
        ),
      ),
      body: Center(
        child: Text(name,style: TextStyle(fontSize: 60),),
      ),
    );
  }
}
