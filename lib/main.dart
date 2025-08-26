import 'package:flutter/material.dart';
import 'package:device_preview/device_preview.dart';
import 'package:thub_partners_page/first.dart';

void main(){
  runApp(DevicePreview(builder: (context) => MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: HomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Image.network('https://th.bing.com/th/id/OIP.iKpDbx1qKUhljNZdmXP4RAHaLH?r=0&pid=ImgDet&w=184&h=276&c=7&dpr=1.3&cb=idpwebpc1',
          height: double.infinity,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
          Positioned(
            bottom: 50,
            left: 0,
            right: 0,
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(95.0),
                child: ElevatedButton(onPressed: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=>First()));
                },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(14.0),
                    child: Row(
                      children: [
                        Text("Let's Go...",style: TextStyle(color: Colors.white,fontSize: 20),),
                        // SizedBox(width: 5,),
                        Icon(Icons.keyboard_double_arrow_right,size: 30,color: Colors.white,),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}


