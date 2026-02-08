import 'package:BMW/car.dart';
import 'package:BMW/widets/heart.dart';
import 'package:flutter/material.dart';

class Cardetails extends StatelessWidget {
  final Car car;
  const Cardetails({super.key, required this.car});

  String carpic(String pic) {
    return pic.replaceAll('card', '');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromRGBO(239, 239, 239, 1),
      body: Padding(
        padding: EdgeInsets.only(top: 30),
        child: SizedBox.expand(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 20, right: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CircleAvatar(
                      radius: 27.5,
                      backgroundColor: Color.fromRGBO(50, 132, 173, 1),
                      child: IconButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        icon: Icon(
                          Icons.arrow_back,
                          color: Color.fromRGBO(255, 255, 255, 1),
                        ),
                      ),
                    ),
                    SizedBox(width: 84),
                    CircleAvatar(
                      radius: 27.5,
                      backgroundColor: Color.fromRGBO(50, 132, 173, 1),
                      child: Heart(),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 10),
              Container(
                decoration: BoxDecoration(
                  boxShadow: [
                    BoxShadow(
                      color: Color.fromRGBO(
                        216,
                        217,
                        219,
                        1,
                      ).withValues(alpha: 0.3),
                      blurRadius: 6,
                      offset: Offset(0, 3),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.asset(
                    'images/${carpic(car.pic)}',
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              Expanded(
                child: Container(
                  width: MediaQuery.of(context).size.width,
                  color: Color.fromRGBO(255, 255, 255, 1),
                  padding: EdgeInsets.fromLTRB(20, 20, 20, 0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        car.tittle,
                        style: TextStyle(
                          fontFamily: 'RobotoSemiBold',
                          fontWeight: FontWeight.w600,
                          fontSize: 20,
                          color: Color.fromRGBO(32, 32, 32, 1),
                        ),
                      ),
                      Text(
                        car.discription,
                        style: TextStyle(
                          fontFamily: 'RobotoRegular',
                          fontWeight: FontWeight.w400,
                          fontSize: 10,
                          color: Color.fromRGBO(124, 124, 124, 1),
                        ),
                      ),
                      SizedBox(height: 15),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            car.price,
                            style: TextStyle(
                              color: Color.fromRGBO(38, 38, 38, 1),
                              fontFamily: 'RobotoMedium',
                              fontWeight: FontWeight.w500,
                              fontSize: 20,
                            ),
                          ),
                          Row(
                            children: [
                              Icon(
                                Icons.star,
                                color: Color.fromRGBO(244, 180, 0, 1),
                              ),
                              Text(
                                car.rating,
                                style: TextStyle(
                                  color: Color.fromRGBO(126, 126, 126, 1),
                                  fontFamily: 'RobotoMedium',
                                  fontWeight: FontWeight.w500,
                                  fontSize: 16,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      SizedBox(height: 15),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            width: 105,
                            height: 90,
                            decoration: BoxDecoration(
                              color: Color.fromRGBO(244, 244, 244, 1),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(7.5),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Icon(Icons.speed, size: 24),
                                  Text(
                                    'Speed',
                                    style: TextStyle(
                                      fontFamily: 'RobotoRegular',
                                      fontWeight: FontWeight.w400,
                                      color: Color.fromRGBO(124, 124, 124, 1),
                                      fontSize: 11,
                                    ),
                                  ),
                                  Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      Text(
                                        car.speed,
                                        style: TextStyle(
                                          fontFamily: 'RobotoMedium',
                                          fontWeight: FontWeight.w500,
                                          color: Color.fromRGBO(70, 70, 70, 1),
                                          fontSize: 15,
                                        ),
                                      ),
                                      Text(
                                        ' km/h',
                                        style: TextStyle(
                                          fontFamily: 'RobotoMedium',
                                          fontWeight: FontWeight.w500,
                                          color: Color.fromRGBO(70, 70, 70, 1),
                                          fontSize: 10,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Container(
                            width: 105,
                            height: 90,
                            decoration: BoxDecoration(
                              color: Color.fromRGBO(244, 244, 244, 1),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(7.5),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Image.asset(
                                    'icons/power.PNG',
                                    height: 24,
                                    width: 24,
                                  ),
                                  Text(
                                    'Power',
                                    style: TextStyle(
                                      fontFamily: 'RobotoRegular',
                                      fontWeight: FontWeight.w400,
                                      color: Color.fromRGBO(124, 124, 124, 1),
                                      fontSize: 11,
                                    ),
                                  ),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      Text(
                                        car.power,
                                        style: TextStyle(
                                          fontFamily: 'RobotoMedium',
                                          fontWeight: FontWeight.w500,
                                          color: Color.fromRGBO(70, 70, 70, 1),
                                          fontSize: 15,
                                        ),
                                      ),
                                      Text(
                                        ' hp',
                                        style: TextStyle(
                                          fontFamily: 'RobotoMedium',
                                          fontWeight: FontWeight.w500,
                                          color: Color.fromRGBO(70, 70, 70, 1),
                                          fontSize: 10,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Container(
                            width: 105,
                            height: 90,
                            decoration: BoxDecoration(
                              color: Color.fromRGBO(244, 244, 244, 1),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(7.5),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Image.asset(
                                    'icons/gastank.PNG',
                                    height: 26,
                                    width: 25,
                                  ),
                                  Text(
                                    'Tank Capacity',
                                    style: TextStyle(
                                      fontFamily: 'RobotoRegular',
                                      fontWeight: FontWeight.w400,
                                      color: Color.fromRGBO(124, 124, 124, 1),
                                      fontSize: 11,
                                    ),
                                  ),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      Text(
                                        car.tankcapacity,
                                        style: TextStyle(
                                          fontFamily: 'RobotoMedium',
                                          fontWeight: FontWeight.w500,
                                          color: Color.fromRGBO(70, 70, 70, 1),
                                          fontSize: 15,
                                        ),
                                      ),
                                      Text(
                                        ' L',
                                        style: TextStyle(
                                          fontFamily: 'RobotoMedium',
                                          fontWeight: FontWeight.w500,
                                          color: Color.fromRGBO(70, 70, 70, 1),
                                          fontSize: 10,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            width: 105,
                            height: 90,
                            decoration: BoxDecoration(
                              color: Color.fromRGBO(244, 244, 244, 1),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(7.5),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Image.asset(
                                    'icons/gear.PNG',
                                    height: 26,
                                    width: 25,
                                  ),
                                  Text(
                                    'Gearbox',
                                    style: TextStyle(
                                      fontFamily: 'RobotoRegular',
                                      fontWeight: FontWeight.w400,
                                      color: Color.fromRGBO(124, 124, 124, 1),
                                      fontSize: 11,
                                    ),
                                  ),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      Text(
                                        car.gairbox,
                                        style: TextStyle(
                                          fontFamily: 'RobotoMedium',
                                          fontWeight: FontWeight.w500,
                                          color: Color.fromRGBO(70, 70, 70, 1),
                                          fontSize: 15,
                                        ),
                                      ),
                                      Text(
                                        ' MT',
                                        style: TextStyle(
                                          fontFamily: 'RobotoMedium',
                                          fontWeight: FontWeight.w500,
                                          color: Color.fromRGBO(70, 70, 70, 1),
                                          fontSize: 10,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Container(
                            width: 105,
                            height: 90,
                            decoration: BoxDecoration(
                              color: Color.fromRGBO(244, 244, 244, 1),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(7.5),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Image.asset(
                                    'icons/time.PNG',
                                    height: 26,
                                    width: 25,
                                  ),
                                  Text(
                                    '0–100 km/h',
                                    style: TextStyle(
                                      fontFamily: 'RobotoRegular',
                                      fontWeight: FontWeight.w400,
                                      color: Color.fromRGBO(124, 124, 124, 1),
                                      fontSize: 11,
                                    ),
                                  ),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      Text(
                                        car.kmh100,
                                        style: TextStyle(
                                          fontFamily: 'RobotoMedium',
                                          fontWeight: FontWeight.w500,
                                          color: Color.fromRGBO(70, 70, 70, 1),
                                          fontSize: 15,
                                        ),
                                      ),
                                      Text(
                                        ' S',
                                        style: TextStyle(
                                          fontFamily: 'RobotoMedium',
                                          fontWeight: FontWeight.w500,
                                          color: Color.fromRGBO(70, 70, 70, 1),
                                          fontSize: 10,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Container(
                            width: 105,
                            height: 90,
                            decoration: BoxDecoration(
                              color: Color.fromRGBO(244, 244, 244, 1),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(7.5),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Image.asset(
                                    'icons/wheelallaoy.PNG',
                                    height: 26,
                                    width: 25,
                                  ),
                                  Text(
                                    'Power',
                                    style: TextStyle(
                                      fontFamily: 'RobotoRegular',
                                      fontWeight: FontWeight.w400,
                                      color: Color.fromRGBO(124, 124, 124, 1),
                                      fontSize: 11,
                                    ),
                                  ),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      Text(
                                        car.poweralloy,
                                        style: TextStyle(
                                          fontFamily: 'RobotoMedium',
                                          fontWeight: FontWeight.w500,
                                          color: Color.fromRGBO(70, 70, 70, 1),
                                          fontSize: 15,
                                        ),
                                      ),
                                      Text(
                                        ' Alloy',
                                        style: TextStyle(
                                          fontFamily: 'RobotoMedium',
                                          fontWeight: FontWeight.w500,
                                          color: Color.fromRGBO(70, 70, 70, 1),
                                          fontSize: 10,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Container(
        color: Colors.white,
        child: Padding(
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
            child: TextButton(
              onPressed: () {},
              child: Text(
                'Reserve Your Drive',
                style: TextStyle(
                  fontFamily: 'RobotoMedium',
                  fontWeight: FontWeight.w500,
                  fontSize: 20,
                  color: Color.fromRGBO(255, 255, 255, 1),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
