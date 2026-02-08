import 'package:BMW/car.dart';
import 'package:BMW/pages/cardetails.dart';
import 'package:BMW/widets/car_card.dart';
import 'package:flutter/material.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int selectedindex = 0;
  final List<String> categories = [
    "All",
    "M Series",
    "Sports",
    "Electric",
    "Luxury",
  ];
  String selectedCategory = "All";
  List<Car> cars = [
    Car(
      tittle: 'BMW M2 CS',
      discription:
          'powerful twin-turbo inline-6 engine with precise rear-wheel drive dynamics',
      price: '\$68,000',
      pic: 'car2card.png',
      rating: '4.8',
      speed: '280',
      power: '450',
      tankcapacity: '52',
      gairbox: '6',
      kmh100: '4.0',
      poweralloy: '19”',
    ),
    Car(
      tittle: 'BMW M3 (G80)',
      discription:
          'twin-turbocharged inline-6 engine with precision handling for track performance.',
      price: '\$118,000',
      pic: 'car3card.png',
      rating: '4.9',
      speed: '380',
      power: '550',
      tankcapacity: '62',
      gairbox: '7',
      kmh100: '5.0',
      poweralloy: '29”',
    ),
    Car(
      tittle: 'BMW M4(G80)',
      discription:
          'twin-turbocharged inline-6 engine with precision handling for track performance.',
      price: '\$200,000',
      pic: 'car3card.png',
      rating: '4.9',
      speed: '380',
      power: '550',
      tankcapacity: '62',
      gairbox: '7',
      kmh100: '5.0',
      poweralloy: '29”',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.only(top: 75, left: 20, right: 20),
        child: SizedBox.expand(
          child: Column(
            children: [
              Row(
                children: [
                  CircleAvatar(
                    radius: 27.5,
                    backgroundColor: Color.fromRGBO(255, 255, 255, 1),
                    child: Icon(Icons.notifications_sharp, color: Colors.black),
                  ),
                  SizedBox(width: 42),
                  Column(
                    children: [
                      Text(
                        'Hello, MUHAMMAD',
                        style: TextStyle(
                          fontFamily: 'RobotoMedium',
                          fontWeight: FontWeight.w500,
                          fontSize: 11,
                          color: Color.fromRGBO(32, 32, 32, 1),
                        ),
                      ),
                      Row(
                        children: [
                          Icon(
                            Icons.location_on,
                            color: Color.fromRGBO(70, 70, 70, 1),
                            size: 14,
                          ),
                          Text(
                            'Tokyo',
                            style: TextStyle(
                              fontFamily: 'RobotoMedium',
                              fontWeight: FontWeight.w500,
                              fontSize: 9,
                              color: Color.fromRGBO(32, 32, 32, 1),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(width: 42),
                  CircleAvatar(
                    radius: 27.5,
                    backgroundColor: Color.fromRGBO(255, 255, 255, 1),
                    backgroundImage: AssetImage('images/profile.jpg'),
                  ),
                ],
              ),
              SizedBox(height: 30),
              TextField(
                decoration: InputDecoration(
                  hintText: "Search",
                  hintStyle: TextStyle(
                    fontFamily: 'RobotoRegular',
                    fontWeight: FontWeight.w400,
                    fontSize: 15,
                    color: Color.fromRGBO(124, 124, 124, 1),
                  ),
                  filled: true,
                  fillColor: Colors.white,
                  suffixIcon: TextButton(
                    onPressed: () {},
                    child: Image(image: AssetImage('icons/filter.png')),
                  ),
                  prefixIcon: Icon(
                    Icons.search,
                    color: Color.fromRGBO(126, 126, 126, 1),
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide.none,
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide.none,
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              SizedBox(height: 10),
              SizedBox(
                height: 50,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: categories.length,
                  itemBuilder: (context, index) {
                    final category = categories[index];
                    final isSelected = category == selectedCategory;

                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedCategory = category;
                        });
                      },
                      child: Container(
                        margin: EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 8,
                        ),
                        padding: EdgeInsets.symmetric(
                          horizontal: 18,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? Color.fromRGBO(50, 132, 173, 0.56)
                              : Colors.transparent,
                          border: Border.all(
                            color: isSelected
                                ? Colors.blue.shade200
                                : Colors.grey,
                          ),
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: Text(
                          category,
                          style: TextStyle(
                            fontFamily: isSelected
                                ? 'RobotoSemiBold'
                                : 'RobotoRegular',
                            color: isSelected ? Colors.black : Colors.grey,
                            fontWeight: isSelected
                                ? FontWeight.w600
                                : FontWeight.w400,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
              SizedBox(height: 30),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Popular',
                    style: TextStyle(
                      fontFamily: 'RobotoMedium',
                      fontWeight: FontWeight.w500,
                      color: Color.fromRGBO(32, 32, 32, 1),
                      fontSize: 20,
                    ),
                  ),
                  Text(
                    'View all',
                    style: TextStyle(
                      decoration: TextDecoration.underline,
                      fontFamily: 'RobotoRegular',
                      fontWeight: FontWeight.w400,
                      color: Color.fromRGBO(124, 124, 124, 1),
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
              Expanded(
                child: ListView.builder(
                  itemCount: cars.length,
                  itemBuilder: (context, index) {
                    final car = cars[index];
                    return GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => Cardetails(car: cars[index]),
                          ),
                        );
                      },
                      child: CarCard(
                        tittle: car.tittle,
                        discription: car.discription,
                        price: car.price,
                        pic: car.pic,
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
      backgroundColor: Color.fromRGBO(239, 239, 239, 1),
      bottomNavigationBar: Padding(
        padding: EdgeInsetsGeometry.fromLTRB(30, 0, 30, 30),
        child: Container(
          height: 70,
          width: 365,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(50),
            gradient: LinearGradient(
              colors: [
                Color.fromRGBO(0, 0, 0, 1),
                Color.fromRGBO(50, 132, 173, 1),
              ],
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(3.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedindex = 0;
                    });
                  },
                  child: CircleAvatar(
                    radius: 35,
                    backgroundColor: selectedindex == 0
                        ? Colors.white
                        : Colors.transparent,
                    child: Icon(
                      Icons.home_outlined,
                      color: selectedindex == 0 ? Colors.black : Colors.white,
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedindex = 1;
                    });
                  },
                  child: CircleAvatar(
                    radius: 35,
                    backgroundColor: selectedindex == 1
                        ? Colors.white
                        : Colors.transparent,
                    child: Icon(
                      Icons.grid_4x4,
                      color: selectedindex == 1 ? Colors.black : Colors.white,
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedindex = 2;
                    });
                  },
                  child: CircleAvatar(
                    radius: 35,
                    backgroundColor: selectedindex == 2
                        ? Colors.white
                        : Colors.transparent,
                    child: Icon(
                      Icons.bar_chart_outlined,
                      color: selectedindex == 2 ? Colors.black : Colors.white,
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedindex = 3;
                    });
                  },
                  child: CircleAvatar(
                    radius: 35,
                    backgroundColor: selectedindex == 3
                        ? Colors.white
                        : Colors.transparent,
                    child: Icon(
                      Icons.person_2_outlined,
                      color: selectedindex == 3 ? Colors.black : Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
