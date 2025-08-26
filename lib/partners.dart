import 'package:flutter/material.dart';

class Partners extends StatelessWidget {
  final String imgUrl;
  final String details;
  final Color border_color;
  const Partners({super.key,required this.imgUrl,required this.details,required this.border_color});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: 40),
        Padding(
          padding: const EdgeInsets.all(20.0),
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                height: 180,
                width: double.infinity,
                decoration: BoxDecoration(
                  border: Border.all(color: border_color, width: 3),
                  borderRadius: BorderRadius.only(
                    topRight: Radius.circular(80),
                  ),
                ),
                child:Padding(
                  padding: const EdgeInsets.only(top: 80,left: 10,right: 10),
                  child: Text(details),
                ),
              ),
              Positioned(
                top: -40, // Floating image above the container
                left: 20,
                child: Card(
                  color: Colors.white,
                  elevation: 5,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 30),
                    child: Image.network(imgUrl,
                      height: 90,
                      width: 100,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
