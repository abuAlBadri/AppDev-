import 'package:flutter/material.dart';

void main() {
  runApp(Home());
}

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: Data(), debugShowCheckedModeBanner: false);
  }
}

class Data extends StatefulWidget {
  const Data({super.key});

  @override
  State<Data> createState() => _DataState();
}

class _DataState extends State<Data> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "My First App",
          style: TextStyle(
            color: const Color.fromARGB(255, 255, 255, 255),
            fontSize: 30,
          ),
        ),
        backgroundColor: const Color.fromARGB(137, 0, 0, 0),
        centerTitle: true,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 15),
            child: Icon(Icons.person_2_sharp, color: Colors.cyanAccent),
          ),
          Padding(
            padding: const EdgeInsets.only(right: 15),
            child: Icon(Icons.login_sharp, color: Colors.cyanAccent),
          ),
        ],
      ),
      drawer: Drawer(
        child: ListView(
          children: [
            DrawerHeader(
              decoration: BoxDecoration(color: Colors.blueAccent),
              child: ListTile(
                // first list tile  (header)
                title: Text("This is Drawer Header Title"),
                subtitle: Text("this is Subtitle"),
                leading: CircleAvatar(),
              ),
            ),

            ListTile(
              // second list tile
              title: Text("This is Drawer Header Title"),
              subtitle: Text("this is Subtitle"),
              trailing: CircleAvatar(
                backgroundImage: NetworkImage(
                  "https://ecart.com.pk/cdn/shop/products/Untitleddesign_4_9cd418d7-9bd7-48e4-9f63-446fce607a8a_1200x1200.png?v=1676533825",
                ),
              ),
            ),

            Divider(color: Colors.black), // to create a line

            ListTile(
              // third list tile
              title: Text("This is Drawer Header Title"),
              subtitle: Text("this is Subtitle"),
              trailing: CircleAvatar(
                backgroundImage: NetworkImage(
                  "https://vmart.pk/cdn/shop/files/Audionic-Airbud-425-Tws-Earbuds-2.webp?v=1737605978",
                ),
              ),
            ),
          ],
        ),
      ),

      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: const Color.fromARGB(137, 0, 0, 0),
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.cyanAccent,

        items: [

          BottomNavigationBarItem(
            icon: Icon(Icons.person_2_sharp),
            label: "AbuBakr",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.login_sharp),
            label: "Login",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.home_max_sharp),
            label: "Home",
          ),
          
        ],
      ),
    );
  }
}
