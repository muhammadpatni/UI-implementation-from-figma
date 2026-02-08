import 'package:flutter/material.dart';
import 'package:slide_to_act/slide_to_act.dart';
import 'package:BMW/pages/home.dart';

class Starter extends StatefulWidget {
  const Starter({super.key});

  @override
  State<Starter> createState() => _StarterState();
}

class _StarterState extends State<Starter> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromRGBO(239, 239, 239, 1),
      body: Container(
        color: Color.fromRGBO(239, 239, 239, 1),
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 69, left: 70),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  CircleAvatar(
                    backgroundColor: Color.fromARGB(255, 239, 239, 239),
                    radius: 34,
                    child: Image.asset('images/logo.png'),
                  ),
                  Text(
                    'BMW M4',
                    style: TextStyle(
                      fontFamily: 'RobotoSemiBold',
                      fontSize: 30,
                      fontWeight: FontWeight.w600,
                      color: Color.fromARGB(255, 32, 32, 32),
                    ),
                  ),
                  Text(
                    'Discover cars that fit your lifestyle',
                    style: TextStyle(
                      fontFamily: 'RobotoRegular',
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      color: const Color.fromARGB(255, 124, 124, 124),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 30),
            Image.asset('images/car1.png', width: 330, height: 450),
            SizedBox(height: 30),
            Padding(
              padding: EdgeInsets.only(left: 30, right: 20),
              child: SizedBox(
                height: 70,
                width: 290,
                child: SlideAction(
                  key: GlobalKey<SlideActionState>(),
                  innerColor: Colors.transparent,
                  outerColor: Color.fromARGB(255, 49, 70, 87),
                  sliderButtonIcon: Icon(
                    Icons.double_arrow,
                    weight: 50,
                    size: 30,
                    color: Colors.white,
                  ),
                  sliderButtonIconPadding: 18,
                  submittedIcon: null,
                  animationDuration: Duration.zero,
                  child: Container(
                    height: double.infinity,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(50),
                      gradient: LinearGradient(
                        colors: [
                          Color.fromRGBO(0, 0, 0, 1),
                          Color.fromRGBO(50, 132, 173, 1),
                        ],
                      ),
                    ),
                    child: Center(
                      child: Text(
                        "Swipe to Explore",
                        style: TextStyle(
                          fontFamily: 'RobotoMedium',
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: Color.fromRGBO(255, 255, 255, 1),
                        ),
                      ),
                    ),
                  ),
                  onSubmit: () {
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(builder: (context) => Home()),
                      (Route<dynamic> route) => false,
                    );
                    return;
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
