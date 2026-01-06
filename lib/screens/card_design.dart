import 'package:flutter/material.dart';

class CardDesign extends StatefulWidget {
  const CardDesign({Key? key}) : super(key: key);

  @override
  State<CardDesign> createState() => _CardDesignState();
}

class _CardDesignState extends State<CardDesign> {
  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    return SafeArea(
      child: Scaffold(
        body: Column(
          children: [
            Card(
              elevation: 2.0,
              child: Container(
                height: 60,
                decoration: BoxDecoration(
                    color: Colors.purple.shade300,
                    borderRadius: BorderRadius.circular(5.0)),
                child: Row(
                  children: [
                    const Image(
                      image: NetworkImage(
                          'https://cdn-icons-png.flaticon.com/512/2867/2867902.png'),
                      height: 50,
                      width: 100,
                    ),
                    Padding(
                      padding: const EdgeInsets.all(4.0),
                      child: Expanded(
                          child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: const [
                          Text(
                            "Refer Attendance App  To Your friends",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 14,
                              fontFamily: 'mono',
                            ),
                          ),
                          Text(
                            "Share Now ⬀",
                            style: TextStyle(
                              color: Colors.white,
                              fontFamily: 'mono',
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                            ),
                          ),
                        ],
                      )),
                    ),
                  ],
                ),
              ),
            ),
            Card(
              elevation: 2.0,
              child: Container(
                height: 60,
                decoration: BoxDecoration(
                    color: Colors.purple.shade300,
                    borderRadius: BorderRadius.circular(5.0)),
                child: Row(
                  children: [
                    const Image(
                      image: NetworkImage(
                          'https://cdn-icons-png.flaticon.com/512/2647/2647625.png'),
                      height: 50,
                      width: 100,
                    ),
                    Padding(
                      padding: const EdgeInsets.all(4.0),
                      child: Expanded(
                          child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: const [
                          Text(
                            "Stay Fit With Attendance App Blogs",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 14,
                              fontFamily: 'mono',
                            ),
                          ),
                          Text(
                            "Read Blogs Now ⬀",
                            style: TextStyle(
                              color: Colors.white,
                              fontFamily: 'mono',
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                            ),
                          ),
                        ],
                      )),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  GestureDetector(
                    onTap: () {},
                    child: Container(
                      decoration: BoxDecoration(
                          border: Border.all(color: Colors.purple),
                          borderRadius: BorderRadius.circular(16),
                          color: Colors.grey.shade50),
                      height: 40,
                      width: width * .28,
                      child: Row(

                        mainAxisAlignment: MainAxisAlignment.center,
                        children: const [
                          Image(
                              image: AssetImage('assets/claim.png'),
                              height: 25,
                              width: 25),
                          Text(
                            "Diagnostic",
                            style: TextStyle(
                              color: Colors.purple,
                              fontSize: 12,
                              fontFamily: 'mono',
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: () {},
                    child: Container(
                      decoration: BoxDecoration(
                          border: Border.all(color: Colors.purple),
                          borderRadius: BorderRadius.circular(16),
                          color: Colors.grey.shade50),
                      height: 40,
                      width: width * .27,
                      child: Row(

                        mainAxisAlignment: MainAxisAlignment.center,
                        children: const [
                          Image(
                              image: AssetImage('assets/claim.png'),
                              height: 25,
                              width: 25),
                          Text(
                            "Doctor",
                            style: TextStyle(
                              color: Colors.purple,
                              fontSize: 12,
                              fontFamily: 'mono',
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: () {},
                    child: Container(
                      decoration: BoxDecoration(
                          border: Border.all(color: Colors.purple),
                          borderRadius: BorderRadius.circular(16),
                          color: Colors.grey.shade50),
                      height: 40,
                      width: width * .27,
                      child: Row(

                        mainAxisAlignment: MainAxisAlignment.center,
                        children: const [
                          Image(
                              image: AssetImage('assets/claim.png'),
                              height: 25,
                              width: 25),
                          Text(
                            "Diagnostic",
                            style: TextStyle(
                              color: Colors.purple,
                              fontSize: 12,
                              fontFamily: 'mono',
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
