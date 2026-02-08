import 'package:flutter/material.dart';
import 'package:BMW/widets/heart.dart';

class CarCard extends StatefulWidget {
  final String tittle, discription, price, pic;
  const CarCard({
    super.key,
    required this.tittle,
    required this.discription,
    required this.price,
    required this.pic,
  });

  @override
  State<CarCard> createState() => _CarCardState();
}

class _CarCardState extends State<CarCard> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 260,
      width: 320,
      child: Stack(
        children: [
          Card(
            color: Color.fromRGBO(255, 255, 255, 1),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.fromLTRB(15, 15, 0, 0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Heart(),
                        SizedBox(height: 5),
                        Text(
                          widget.tittle,
                          style: TextStyle(
                            fontFamily: 'RobotoSemiBold',
                            fontWeight: FontWeight.w600,
                            color: Color.fromRGBO(32, 32, 32, 1),
                            fontSize: 15,
                          ),
                        ),
                        SizedBox(height: 5),
                        Text(
                          widget.discription,
                          softWrap: true,
                          maxLines: 4,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontFamily: 'RobotoRegular',
                            fontWeight: FontWeight.w400,
                            color: Color.from(
                              alpha: 1,
                              red: 0.486,
                              green: 0.486,
                              blue: 0.486,
                            ),
                            fontSize: 10,
                          ),
                        ),
                        SizedBox(height: 20),
                        Text(
                          widget.price,
                          style: TextStyle(
                            fontFamily: 'RobotoMedium',
                            fontWeight: FontWeight.w500,
                            color: Color.fromRGBO(32, 32, 32, 1),
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Flexible(
                  fit: FlexFit.tight,
                  child: Image.asset(
                    'images/${widget.pic}',
                    fit: BoxFit.fitHeight,
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            bottom: -10,
            left: 0,
            right: 0,
            child: Icon(
              Icons.more_horiz_outlined,
              color: Colors.grey,
              size: 60,
            ),
          ),
        ],
      ),
    );
  }
}
