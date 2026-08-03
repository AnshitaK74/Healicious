// import 'package:flutter/material.dart';
// import 'package:recepie_app/Youtiao.dart';
// import 'package:recepie_app/char%20sieu.dart';
// import 'package:recepie_app/dim.dart';
// import 'package:recepie_app/dim%20sum.dart';
// import 'package:recepie_app/friedsproing.dart';
// import 'package:recepie_app/lo%20mein.dart';
// import 'package:recepie_app/cookies.dart';
// import 'package:recepie_app/potatoes.dart';
// import 'package:recepie_app/sweet.dart';
//
// class chinajunk extends StatefulWidget {
//   const chinajunk({super.key});
//
//   @override
//   State<chinajunk> createState() => _chinajunkState();
// }
//
// class _chinajunkState extends State<chinajunk> {
//   @override
//   Widget build(BuildContext context) {
//     final screenWidth = MediaQuery.of(context).size.width;
//     final screenHeight = MediaQuery.of(context).size.height;
//
//     final imageHeight = screenHeight * 0.25;
//     final imageWidth = screenWidth * 0.4;
//     final cardRadius = screenWidth * 0.025;
//
//     final titleFontSize = screenWidth * 0.08;
//     final subtitleFontSize = screenWidth * 0.05;
//     final textFontSize = screenWidth * 0.035;
//
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(
//           'Junk Food',
//           style: TextStyle(
//             fontWeight: FontWeight.bold,
//             fontSize: titleFontSize,
//             color: Colors.green.shade800,
//           ),
//         ),
//       ),
//       body: SingleChildScrollView(
//         child: Column(
//           children: [
//             Padding(
//               padding: EdgeInsets.only(
//                 left: screenWidth * 0.05,
//                 top: screenHeight * 0.015,
//               ),
//               child: Align(
//                 alignment: Alignment.centerLeft,
//                 child: Text(
//                   'Food To Avoid',
//                   style: TextStyle(
//                     fontSize: subtitleFontSize,
//                     color: Colors.green.shade800,
//                   ),
//                 ),
//               ),
//             ),
//             SizedBox(height: screenHeight * 0.02),
//
//             // Row 1
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//               children: [
//                 Column(
//                   children: [
//                     GestureDetector(
//                       onTap: () {
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(builder: (context) => FriedSpringRollInfo()));
//                       },
//                       child: Card(
//                         elevation: 4,
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(cardRadius),
//                         ),
//                         child: ClipRRect(
//                           borderRadius: BorderRadius.circular(cardRadius),
//                           child: Image.asset(
//                             'assets16/images16/z.jpeg',
//                             height: imageHeight,
//                             width: imageWidth,
//                             fit: BoxFit.cover,
//                           ),
//                         ),
//                       ),
//                     ),
//                     SizedBox(height: screenHeight * 0.01),
//                     Text(
//                       'Fried Spring Roll',
//                       style: TextStyle(
//                         fontSize: textFontSize,
//                         color: Colors.green.shade800,
//                       ),
//                     ),
//                   ],
//                 ),
//                 Column(
//                   children: [
//                     GestureDetector(
//                       onTap: () {
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(builder: (context) => charSiuInfo()),
//                         );
//                       },
//                       child: Card(
//                         elevation: 4,
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(cardRadius),
//                         ),
//                         child: ClipRRect(
//                           borderRadius: BorderRadius.circular(cardRadius),
//                           child: Image.asset(
//                             'assets16/images16/y.jpeg',
//                             height: imageHeight,
//                             width: imageWidth,
//                             fit: BoxFit.cover,
//                           ),
//                         ),
//                       ),
//                     ),
//                     SizedBox(height: screenHeight * 0.01),
//                     Text(
//                       'Char Sieu',
//                       style: TextStyle(
//                         fontSize: textFontSize,
//                         color: Colors.green.shade800,
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//
//             SizedBox(height: screenHeight * 0.02),
//
//             // Row 2
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//               children: [
//                 Column(
//                   children: [
//                     GestureDetector(
//                       onTap: () {
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(builder: (context) => DimSumInfo1()),
//                         );
//                       },
//                       child: Card(
//                         elevation: 4,
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(cardRadius),
//                         ),
//                         child: ClipRRect(
//                           borderRadius: BorderRadius.circular(cardRadius),
//                           child: Image.asset(
//                             'assets16/images16/x.jpeg',
//                             height: imageHeight,
//                             width: imageWidth,
//                             fit: BoxFit.cover,
//                           ),
//                         ),
//                       ),
//                     ),
//                     SizedBox(height: screenHeight * 0.01),
//                     Text(
//                       'Dim Sum',
//                       style: TextStyle(
//                         fontSize: textFontSize,
//                         color: Colors.green.shade800,
//                       ),
//                     ),
//                   ],
//                 ),
//                 Column(
//                   children: [
//                     GestureDetector(
//                       onTap: () {
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(builder: (context) => YoutiaoInfo()),
//                         );
//                       },
//                       child: Card(
//                         elevation: 4,
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(cardRadius),
//                         ),
//                         child: ClipRRect(
//                           borderRadius: BorderRadius.circular(cardRadius),
//                           child: Image.asset(
//                             'assets16/images16/p.jpeg',
//                             height: imageHeight,
//                             width: imageWidth,
//                             fit: BoxFit.cover,
//                           ),
//                         ),
//                       ),
//                     ),
//                     SizedBox(height: screenHeight * 0.01),
//                     Text(
//                       'Youtiao',
//                       style: TextStyle(
//                         fontSize: textFontSize,
//                         color: Colors.green.shade800,
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }


import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:recepie_app/Youtiao.dart';
import 'package:recepie_app/carbschina.dart';
import 'package:recepie_app/char%20sieu.dart';
import 'package:recepie_app/chinaalcohol.dart';
import 'package:recepie_app/chinacarbs2.dart';
import 'package:recepie_app/chinadiabetes.dart';
import 'package:recepie_app/chinafatty2.dart';
import 'package:recepie_app/chinajunk.dart';
import 'package:recepie_app/chinaprocess2.dart';
import 'package:recepie_app/croc.dart';
import 'package:recepie_app/dairychinapcos.dart';
import 'package:recepie_app/dim%20sum.dart';
import 'package:recepie_app/dim.dart';
import 'package:recepie_app/fridaychinagut.dart';
import 'package:recepie_app/friedsproing.dart';
import 'package:recepie_app/glutenchina.dart';
import 'package:recepie_app/highgichina.dart';
import 'package:recepie_app/lo%20mein.dart';
import 'package:recepie_app/mondaychinagut.dart';
import 'package:recepie_app/saturdaychinagut.dart';
import 'package:recepie_app/sweet.dart';
import 'package:recepie_app/tuesdaygutchina.dart';
import 'package:recepie_app/thursdaychinagut.dart';
import 'package:recepie_app/wednesdaychinagut.dart';
import 'package:recepie_app/wontonsoup.dart';

class chinajunk extends StatefulWidget {
  const chinajunk({super.key});

  @override
  State<chinajunk> createState() => _chinajunkState();
}

class _chinajunkState extends State<chinajunk> {
  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    // Responsive values (same style as ChinaDiabetes)
    final imageHeight = screenHeight * 0.25;
    final imageWidth = screenWidth * 0.35;
    final cardRadius = screenWidth * 0.025;

    final horizontalPadding = screenWidth * 0.06;
    final verticalPadding = screenHeight * 0.015;

    final titleFontSize = screenWidth * 0.07;
    final subtitleFontSize = screenWidth * 0.05;
    final textFontSize = screenWidth * 0.045;

    return Scaffold(
        appBar: AppBar(
          title: Text(
            'Junk Food',
            style: TextStyle(
                fontSize: titleFontSize,
                color: Colors.green.shade800,
                fontWeight: FontWeight.bold),
          ),
        ),
        body: SingleChildScrollView(
            child: Column(children: [
              SizedBox(height: verticalPadding),
              Align(
                  alignment: Alignment.centerLeft,
                  child: Padding(
                    padding: EdgeInsets.only(left: horizontalPadding),
                    child: Text('Food categories To Avoid',
                        style: TextStyle(
                            fontSize: subtitleFontSize,
                            color: Colors.green.shade800)),
                  )),

              StreamBuilder<QuerySnapshot>(
                stream: FirebaseFirestore.instance.collection('chinapcosjunk').orderBy('name').snapshots(),
                builder:(context,snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                    return const Center(child: Text("No data found"));
                  }

                  final data = snapshot.data!.docs;

                  return GridView.builder(
                    shrinkWrap: true,
                    // 🔥 important inside scroll
                    physics: NeverScrollableScrollPhysics(),
                    // 🔥 disable inner scroll
                    padding: EdgeInsets.all(horizontalPadding),

                    itemCount: data.length,

                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 10,
                      mainAxisSpacing: 20,
                      childAspectRatio: 0.62,
                    ),

                    itemBuilder: (context, index) {
                      final item = data[index];

                      return Column(
                        children: [
                          GestureDetector(
                            onTap: () {
                              final route = item['route'];

                              if (route == 'Spring Roll') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => FriedSpringRollInfo()),
                                );
                              } else if (route == 'Char Sieu') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) =>charSiuInfo()),
                                );
                              } else if (route == 'Dim Sum') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => DimSumInfo1()),
                                );
                              } else if (route == 'Youtiao') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (_) => YoutiaoInfo()),
                                );
                              }
                            },

                            child: Card(
                              elevation: 6,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(
                                    cardRadius),
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(
                                    cardRadius),
                                child: Image.asset(
                                  item['image'],
                                  height: imageHeight,
                                  width: double.infinity,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                          ),

                          SizedBox(height: screenHeight * 0.01),

                          Text(
                            item['name'],
                            style: TextStyle(
                              fontSize: textFontSize, // 🔥 fixed
                              color: Colors.green.shade800,
                            ),
                          ),
                        ],
                      );
                    },
                  );
                },
              ),


            ]
            )
        )
    );
  }
}




