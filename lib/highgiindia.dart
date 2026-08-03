// import 'package:flutter/material.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:recepie_app/bread4.dart';
// import 'package:recepie_app/cookies.dart';
// import 'package:recepie_app/dim%20sum.dart';
// import 'package:recepie_app/indiamaida.dart';
// import 'package:recepie_app/indiarice.dart';
// import 'package:recepie_app/lo%20mein.dart';
// import 'package:recepie_app/mm.dart';
// import 'package:recepie_app/pazzta.dart';
// import 'package:recepie_app/poha.dart';
// import 'package:recepie_app/potatoes.dart';
// import 'package:recepie_app/rice.dart';
// import 'package:recepie_app/sweet.dart';
// import 'package:recepie_app/wontonsoup.dart';
//
// class highgiindia extends StatefulWidget {
//   const highgiindia({super.key});
//
//   @override
//   State<highgiindia> createState() => _highgiindiaState();
// }
//
// class _highgiindiaState extends State<highgiindia> {
//   Future<void> addIndianObeisty() async {
//     try {
//       final ref = FirebaseFirestore.instance.collection('indiadiabeteshighgi');
//
//       await ref.doc('white rice').set({
//         "image": "assets20/images20/rice.jpeg",
//         "name": "white rice",
//         "createdAt": FieldValue.serverTimestamp(),
//       });
//
//       await ref.doc('poha').set({
//         "image": "assets20/images20/poha.jpeg",
//         "name": "poha",
//         "createdAt": FieldValue.serverTimestamp(),
//       });
//
//       await ref.doc('maida').set({
//         "image": "assets20/images20/miada.jpeg",
//         "name": 'maida',
//         "createdAt": FieldValue.serverTimestamp(),
//       });
//
//       await ref.doc('bread').set({
//         "image": "assets20/images20/bread3.jpeg",
//         "name": "bread",
//         "createdAt": FieldValue.serverTimestamp(),
//       });
//
//       print("All food added successfully");
//     } catch (e) {
//       print("Error adding food: $e");
//     }
//   }
//
//
//   @override
//   Widget build(BuildContext context) {
//
//     final screenWidth = MediaQuery.of(context).size.width;
//     final screenHeight = MediaQuery.of(context).size.height;
//
//     return Scaffold(
//         appBar: AppBar(
//           title: Text(
//             'High GI',
//             style: TextStyle(
//               fontWeight: FontWeight.bold,
//               fontSize: screenWidth * 0.08,
//               color: Colors.green.shade800,
//             ),
//           ),
//         ),
//         body: SingleChildScrollView(
//             child: Column(
//               children: [
//                 Padding(
//                   padding: EdgeInsets.only(
//                     left: screenWidth * 0.05,
//                     top: screenHeight * 0.015,
//                   ),
//                   child: Align(
//                     alignment: Alignment.centerLeft,
//                     child: Text(
//                       'Food  To Avoid',
//                       style: TextStyle(
//                         fontSize: screenWidth * 0.05,
//                         color: Colors.green.shade800,
//                       ),
//                     ),
//                   ),
//                 ),
//                 SizedBox(height: screenHeight * 0.025),
//                 Container(
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                     children: [
//                       Column(
//                         children: [
//                           GestureDetector(
//                             onTap: () {
//                               Navigator.push(context, MaterialPageRoute(
//                                   builder: (context) => riceq()));
//                             },
//                             child: Card(
//                               elevation: 4,
//                               shape: RoundedRectangleBorder(
//                                   borderRadius: BorderRadius.circular(10)),
//                               child: ClipRRect(
//                                 borderRadius: BorderRadius.circular(10),
//                                 child: Image.asset(
//                                   'assets20/images20/rice.jpeg',
//                                   height: screenHeight * 0.25,
//                                   width: screenWidth * 0.4,
//                                   fit: BoxFit.cover,
//                                 ),
//                               ),
//                             ),
//                           ),
//                           SizedBox(height: screenHeight * 0.01),
//                           Text(
//                             'White Rice',
//                             style: TextStyle(
//                               color: Colors.green.shade800,
//                               fontSize: screenWidth * 0.035,
//                             ),
//                           ),
//                         ],
//                       ),
//                       Column(
//                         children: [
//                           GestureDetector(
//                             onTap: () {
//                               Navigator.push(context, MaterialPageRoute(
//                                   builder: (context) => poha()));
//                             },
//                             child: Card(
//                               elevation: 4,
//                               shape: RoundedRectangleBorder(
//                                   borderRadius: BorderRadius.circular(10)),
//                               child: ClipRRect(
//                                 borderRadius: BorderRadius.circular(10),
//                                 child: Image.asset(
//                                   'assets20/images20/poha.jpeg',
//                                   height: screenHeight * 0.25,
//                                   width: screenWidth * 0.4,
//                                   fit: BoxFit.cover,
//                                 ),
//                               ),
//                             ),
//                           ),
//                           SizedBox(height: screenHeight * 0.01),
//                           Text(
//                             'Poha ',
//                             style: TextStyle(
//                               color: Colors.green.shade800,
//                               fontSize: screenWidth * 0.035,
//                             ),
//                           ),
//                         ],
//                       )
//                     ],
//                   ),
//                 ),
//                 SizedBox(height: screenHeight * 0.02),
//                 Container(
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                     children: [
//                       Column(
//                         children: [
//                           GestureDetector(
//                             onTap: () {
//                               Navigator.push(context, MaterialPageRoute(
//                                   builder: (context) => maidaScreen11()));
//                             },
//                             child: Card(
//                               elevation: 4,
//                               shape: RoundedRectangleBorder(
//                                   borderRadius: BorderRadius.circular(10)),
//                               child: ClipRRect(
//                                 borderRadius: BorderRadius.circular(10),
//                                 child: Image.asset(
//                                   'assets20/images20/miada.jpeg',
//                                   height: screenHeight * 0.25,
//                                   width: screenWidth * 0.4,
//                                   fit: BoxFit.cover,
//                                 ),
//                               ),
//                             ),
//                           ),
//                           SizedBox(height: screenHeight * 0.01),
//                           Text(
//                             'Maida',
//                             style: TextStyle(
//                               color: Colors.green.shade800,
//                               fontSize: screenWidth * 0.035,
//                             ),
//                           ),
//                         ],
//                       ),
//                       Column(
//                         children: [
//                           GestureDetector(
//                             onTap: () {
//                               Navigator.push(context, MaterialPageRoute(
//                                   builder: (context) => breadx()));
//                             },
//                             child: Card(
//                               elevation: 4,
//                               shape: RoundedRectangleBorder(
//                                   borderRadius: BorderRadius.circular(10)),
//                               child: ClipRRect(
//                                 borderRadius: BorderRadius.circular(10),
//                                 child: Image.asset(
//                                   'assets20/images20/bread3.jpeg',
//                                   height: screenHeight * 0.25,
//                                   width: screenWidth * 0.4,
//                                   fit: BoxFit.cover,
//                                 ),
//                               ),
//                             ),
//                           ),
//                           SizedBox(height: screenHeight * 0.01),
//                           Text(
//                             'Bread',
//                             style: TextStyle(
//                               color: Colors.green.shade800,
//                               fontSize: screenWidth * 0.035,
//                             ),
//                           ),
//                         ],
//                       )
//                     ],
//                   ),
//                 ),
//               ],
//             )
//         )
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:recepie_app/bread4.dart';
import 'package:recepie_app/carbs%20second.dart';
import 'package:recepie_app/carbs.dart';
import 'package:recepie_app/carbschina.dart';
import 'package:recepie_app/chinaalcohol.dart';
import 'package:recepie_app/chinacarbs2.dart';
import 'package:recepie_app/chinadiabetes.dart';
import 'package:recepie_app/chinafatty2.dart';
import 'package:recepie_app/chinajunk.dart';
import 'package:recepie_app/chinaprocess2.dart';
import 'package:recepie_app/croc.dart';
import 'package:recepie_app/dairychinapcos.dart';
import 'package:recepie_app/dairypcos.dart';
import 'package:recepie_app/deepfriedjapan.dart';
import 'package:recepie_app/fridaychinagut.dart';
import 'package:recepie_app/fried%20food%20obesity.dart';
import 'package:recepie_app/glutenchina.dart';
import 'package:recepie_app/highgi.dart';
import 'package:recepie_app/highgichina.dart';
import 'package:recepie_app/highgijapan.dart';
import 'package:recepie_app/indiarice.dart';
import 'package:recepie_app/junkfoodpcos3.dart';
import 'package:recepie_app/maidaobese.dart';
import 'package:recepie_app/mondaychinagut.dart';
import 'package:recepie_app/poha.dart';
import 'package:recepie_app/processed.dart';
import 'package:recepie_app/saturdaychinagut.dart';
import 'package:recepie_app/sodiumjapan.dart';
import 'package:recepie_app/sugaryfood.dart';
import 'package:recepie_app/sugaryjapan.dart';
import 'package:recepie_app/tuesdaygutchina.dart';
import 'package:recepie_app/thursdaychinagut.dart';
import 'package:recepie_app/wednesdaychinagut.dart';

class highgiindia extends StatefulWidget {
  const highgiindia({super.key});

  @override
  State<highgiindia> createState() => _highgiindiaState();
}

class _highgiindiaState extends State<highgiindia> {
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
            'High GI',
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
                stream: FirebaseFirestore.instance.collection('indiadiabeteshighgi').snapshots(),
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

                              if (route == 'Rice') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => riceq()),
                                );
                              } else if (route == 'Poha') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => poha()),
                                );
                              } else if (route == 'Maida') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) =>maidaScreen1()),
                                );
                              } else if (route == 'Bread') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (_) => breadx()),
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




