import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(
    theme: ThemeData.dark(),
    debugShowCheckedModeBanner: false,
    home: HomePage(),
  ));
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    List car_images = [
      'assets/audi.png',
      'assets/honda.png',
      'assets/hyundai.png',
      'assets/isuzu.png',
      'assets/kia.png',
      'assets/mg.png',
      'assets/suzuki.png',
      'assets/changan.png',
      'assets/toyota.jpg',
      'assets/chery.png',
      'assets/dfsk.png',
      'assets/haval.png',
      'assets/mercedes.png',
      'assets/proton.png',
    ];
    List<String> carBrandsInPakistan = [
      "SUZUKI",
      "TOYOTA",
      "HONDA",
      "HYUNDAI",
      "KIA",
      "CHANGAN",
      "MG",
      "HAVAL",
      "PROTON",
      "CHERY",
      "DFSK",
      "ISUZU",
      "BMW",
      "MERCEDES",
      "AUDI"
    ];
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black, 
        title: Center(
          child: Text(
            'CAR RENTAL',
            style: TextStyle(
              color: Colors.redAccent, 
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            child: Image.asset(
              'image_1.jpg',
              fit: BoxFit.cover,
            ),
            height: 300,
            width: 1200,
          ),
          Padding(
            padding:
                const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
            child: Text(
              'AVAILABLE CARS',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.redAccent, // Red heading
              ),
            ),
          ),
          SizedBox(
            height: 60,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: carBrandsInPakistan.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.black, // Dark background for list
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: Colors.white, // White border like logo
                        width: 2.5,
                      ),
                    ),
                    alignment: Alignment.center,
                    padding:
                        const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                    child: Row(
                      children: [
                        Icon(
                          Icons.car_rental,
                          color: Colors.white, // White icon
                          size: 22,
                        ),
                        SizedBox(width: 6),
                        Text(
                          carBrandsInPakistan[index],
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.redAccent, // Red text
                            fontFamily: 'Roboto',
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          SizedBox(
            height: 400, // keep a good height for zoomed images
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: car_images.length,
              itemBuilder: (context, index) {
                return Container(
                  margin: EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                  width: 200,
                  height: 300,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10), // smooth edges
                  ),
                  child: Center(
                    child: Image.asset(
                      car_images[index],
                      fit: BoxFit.cover, // zooms in and fills box
                      height: 300,
                      width: 230,
                    ),
                  ),
                );
              },
            ),
          )
        ],
      ),
 bottomNavigationBar: BottomNavigationBar(
  currentIndex: 0,
  selectedItemColor: Colors.red, // 🔴 selected item color
  unselectedItemColor: Colors.grey, // optional: grey for unselected
  items: [
    BottomNavigationBarItem(
      icon: Icon(Icons.home),
      label: 'HOME',
    ),
    BottomNavigationBarItem(
      icon: Icon(Icons.person),
      label: 'ABOUT',
    ),
  ],
),


    );
  }
}
