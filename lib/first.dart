import 'package:flutter/material.dart';
import 'package:thub_partners_page/details.dart';
import 'package:thub_partners_page/partners.dart';
class First extends StatelessWidget {
  final List<Map<String,dynamic>> items = [
    {
      "imgUrl":"https://ts3.mm.bing.net/th?id=OIP.YdVbo6AiXfmf4fxDG-8X4wHaGE&pid=15.1",
      "details":"Pega is a low-code platform for workflow automation and CRM solutions.It helps businesses build scalable applications with minimal coding.",
      "color":Colors.blue.shade600,
    },
    {
      "imgUrl":"https://www.newsobserver.com/latest-news/8pbdnj/picture229849659/alternates/FREE_1140/Logo-RedHat-B-Color-CMYK.jpg",
      "details":"Red Hat is an open-source software company known for Red Hat Enterprise Linux (RHEL).It provides enterprise solutions in cloud computing, automation, and containerization.",
      "color":Colors.red,
    },
    {
      "imgUrl":"https://th.bing.com/th/id/OIP.y11EJj0Yh-cLsBt8zYCMegHaE8?r=0&pid=ImgDet&w=184&h=122&c=7&dpr=1.3&cb=idpwebpc1",
      "details":"Mile is a field service management and delivery optimization platform.It helps businesses manage fleets, deliveries, and customer interactions efficiently.",
      "color":Colors.lightGreen,
    }
  ];
  First({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            SizedBox(width: 60,),
            Text('Partners',style: TextStyle(color: Colors.white),),
          ],
        ),
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.green, Colors.greenAccent],
            ),
          ),
        ),
      ),
        drawer:Drawer(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(0)),
          child: ListView(
            children: [
              UserAccountsDrawerHeader(
                accountName: Text("Sivanandu Nalla"),
                accountEmail: Text("siva@gmail.com"),
                currentAccountPicture: CircleAvatar(
                    backgroundImage: NetworkImage('https://th.bing.com/th/id/OIP.eXKX-wEpZhH1rFq4Ft3upwHaHa?w=184&h=183&c=7&r=0&o=7&dpr=1.3&pid=1.7&rm=3',)
                ),
                decoration: BoxDecoration(
                  color: Colors.green.shade300,
                  borderRadius: BorderRadius.circular(10)
                ),
              ),
              ListTile(
                title: Text("My Files"),
                leading: Icon(Icons.file_copy_sharp),
                onTap: (){
                  Navigator.pop(context);
                  Navigator.push(context, MaterialPageRoute(builder: (context) => Details(name: "My Files")));
                },
              ),
              ListTile(
                title: Text("Shared with me"),
                leading: Icon(Icons.group),
                onTap: (){
                  Navigator.pop(context);
                  Navigator.push(context, MaterialPageRoute(builder: (context) => Details(name: "Shared with me")));
                },
              ),
              ListTile(
                title: Text("Starred"),
                leading: Icon(Icons.star),
                onTap: (){
                  Navigator.pop(context);
                },
              ),
              ListTile(
                title: Text("Recent"),
                leading: Icon(Icons.watch_later_outlined),
                onTap: (){
                  Navigator.pop(context);
                },
              ),
              ListTile(
                title: Text("Offline"),
                leading: Icon(Icons.offline_pin_rounded),
                onTap: (){
                  Navigator.pop(context);
                },
              ),
              ListTile(
                title: Text("Uploads"),
                leading: Icon(Icons.upload),
                onTap: (){
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        ),
        body: ListView.builder(
            itemCount: items.length,
            itemBuilder: (context,index){
              final item = items[index];
              return Partners(imgUrl: item['imgUrl']!, details: item['details']!,border_color:item['color']!);
            })
    );
  }
}
