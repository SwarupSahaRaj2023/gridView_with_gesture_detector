import 'package:flutter/material.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Grid View'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: GridView.count(
          crossAxisCount: 3,
          mainAxisSpacing: 9,
          crossAxisSpacing: 9,
          children: List.generate(9, (index) {
            return GestureDetector(
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Single Tap Detected')));
              },
              onDoubleTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Double Tap Detected')));
              },
              onLongPress: () {
                ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Long Press Detected')));
              },
              child: Card(
                  color: Colors.green,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.phone_android,
                        color: Colors.white,
                      ),
                      SizedBox(
                        height: 12,
                      ),
                      Text(
                        'Add Cash',
                        style: TextStyle(
                            fontWeight: FontWeight.bold, color: Colors.white),
                      ),
                      Container(
                        height: 20,
                        width: 20,
                      ),
                    ],
                  )),
            );
          }),
        ),
      ),
    );
  }
}

///children: Container(
//               color: Colors.green,
//               height: 20,
//               width: 20,
//             ),
//             Container(
//               color: Colors.blueAccent,
//               height: 20,
//               width: 20,
//             ),
//             Container(
//               color: Colors.redAccent,
//               height: 20,
//               width: 20,
//             ),
//             Container(
//               color: Colors.yellowAccent,
//               height: 20,
//               width: 20,
//             ),
