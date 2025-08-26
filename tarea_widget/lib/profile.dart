import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 37, 19, 63),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [

              const CircleAvatar(
                radius: 70,
                backgroundImage: AssetImage("assets/YO.png"),
              ),
              const SizedBox(height: 20),

              const Text(
                "Ash Pirata", 
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 20),


              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 350), 
                child: const Text(
                  "¿Quién soy? Una simple persona que quiere que todo el mundo pueda disfrutar de los juegos de pokemon sin tener que gastar mucho dinero. Recuerden, la pirateria es para nosotros que no tenemos chamba." 
                  
                  ,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.white70,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
