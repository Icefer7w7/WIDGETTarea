import 'package:flutter/material.dart';
import 'home.dart';
import 'profile.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  int selectedIndex = 0;

  final List<Widget> _pages = [
    const HomePage(),  
    const ProfilePage() 
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          flexibleSpace: Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage("assets/pika.jpg"),
                fit: BoxFit.cover,
              ),
            ),
          ),
          title: Row(
            children: [
              GestureDetector(
                onTap: () {
                  setState(() {
                    selectedIndex = 0;
                  });
                },
                child: Text(
                  "Inicio",
                  style: TextStyle(
                    fontFamily: 'Orbitron',
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: selectedIndex == 0 ? Colors.red : Colors.black,
                  ),
                ),
              ),
              const SizedBox(width: 16),
              GestureDetector(
                onTap: () {
                  setState(() {
                    selectedIndex = 1;
                  });
                },
                child: Text(
                  "Perfil",
                  style: TextStyle(
                    fontFamily: 'Orbitron',
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: selectedIndex == 1 ? Colors.red : Colors.black,
                  ),
                ),
              ),
      const Spacer(), 
      const Text(
        "POKEMON PIRATA",
        style: TextStyle(
          fontFamily: 'Orbitron',
          fontSize: 22,
          fontWeight: FontWeight.bold,
          color: Color.fromARGB(255, 0, 0, 0),
        ),
      ),
      const Spacer(flex: 1),
    ],
  ),

  actions: <Widget>[
    IconButton(
      icon: const Icon(Icons.add_alert, color: Color.fromARGB(255, 202, 5, 5)),
      onPressed: () {
        // acción
      },
    ),
    IconButton(
      icon: const Icon(Icons.settings, color: Color.fromARGB(255, 0, 0, 0)),
      onPressed: () {
        // acción
      },
    ),
  ],
),
//////////////DRAWER/////////////////////
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const UserAccountsDrawerHeader(
              accountName: Text("Ash Pirata"),
              accountEmail: Text("PirataEsBueno@pokemon.com"),
              currentAccountPicture: CircleAvatar(
                backgroundImage: AssetImage("assets/YO.png"),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.home),
              title: const Text("Inicio"),
              onTap: () {
                print("Has presionado Inicio");
              },
            ),
            ListTile(
              leading: const Icon(Icons.settings),
              title: const Text("Configuración"),
              onTap: () {
                print("Has presionado Configuración");
              },
            ),
          ],
        ),
      ),


body: _pages[selectedIndex],
      ),
    );
  }
}
