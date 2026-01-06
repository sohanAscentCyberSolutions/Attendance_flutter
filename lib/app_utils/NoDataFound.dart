import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class NoDataFound extends StatefulWidget {
  final String text;

  const NoDataFound({Key? key, required this.text}) : super(key: key);

  @override
  State<NoDataFound> createState() => _NoDataFoundState();
}

class _NoDataFoundState extends State<NoDataFound> {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Lottie.asset('assets/no_data_found.json', height: 120, width: 120),
          Text(
            widget.text,
            style:const TextStyle(
                fontWeight: FontWeight.bold,
                fontFamily: 'mono',
                fontSize: 16.0,
                color: Colors.blue),
          )
        ],
      ),
    );
  }
}
