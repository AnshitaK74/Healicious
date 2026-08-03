// import 'package:flutter/material.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:recepie_app/ramendiabetes.dart';
// import 'package:recepie_app/ricecracker.dart';
// import 'package:recepie_app/tempurajapandiabetes.dart';
// import 'package:recepie_app/teriyakijapandiabetes.dart';
//
// class highgijapan11 extends StatefulWidget {
//   const highgijapan11({super.key});
//
//   @override
//   State<highgijapan11> createState() => _highgijapan11State();
// }
//
// class _highgijapan11State extends State<highgijapan11> {
//
//   // Future<void> addDI() async {
//   //   try {
//   //     final ref = FirebaseFirestore.instance.collection('indiahiggihdiabetes');
//   //
//   //     await ref.doc('white rice').set({
//   //       "image": "assets20/images20/carbs.jpeg",
//   //       "name": "white rice",
//   //       "createdAt": FieldValue.serverTimestamp(),
//   //     });
//   //
//   //     await ref.doc('poha').set({
//   //       "image": "assets2/images2/cheese.jpeg",
//   //       "name": "poha",
//   //       "createdAt": FieldValue.serverTimestamp(),
//   //     });
//   //
//   //     await ref.doc('maida').set({
//   //       "image": "assets2/images2/pizza.jpg",
//   //       "name": 'maida',
//   //       "createdAt": FieldValue.serverTimestamp(),
//   //     });
//   //
//   //     await ref.doc('bread').set({
//   //       "image": "assets2/images2/images-12.jpeg",
//   //       "name": "bread",
//   //       "createdAt": FieldValue.serverTimestamp(),
//   //     });
//   //
//   //     print("All food added successfully");
//   //   } catch (e) {
//   //     print("Error adding food: $e");
//   //   }
//   // }
//
//
//   @override
//   Widget build(BuildContext context) {
//     final screenWidth = MediaQuery.of(context).size.width;
//     final screenHeight = MediaQuery.of(context).size.height;
//
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(
//           'High GI',
//           style: TextStyle(
//             fontSize: screenWidth * 0.08,
//             fontWeight: FontWeight.bold,
//             color: Colors.green.shade800,
//           ),
//         ),
//       ),
//       body: SingleChildScrollView(
//         child: Column(
//           children: [
//             Padding(
//               padding: EdgeInsets.all(screenWidth * 0.05),
//               child: Align(
//                 alignment: Alignment.centerLeft,
//                 child: Text(
//                   'Foods to Avoid',
//                   style: TextStyle(
//                     fontSize: screenWidth * 0.05,
//                     color: Colors.green.shade800,
//                   ),
//                 ),
//               ),
//             ),
//             Container(
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                 children: [
//                   Column(
//                     children: [
//                       GestureDetector(
//                         onTap: () {
//                           Navigator.push(
//                             context,
//                             MaterialPageRoute(builder: (context) => teriyaki()),
//                           );
//                         },
//                         child: Card(
//                           elevation: 4,
//                           shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(10)),
//                           child: ClipRRect(
//                             borderRadius: BorderRadius.circular(10),
//                             child: Image.asset(
//                               'assets5/images5/japan.jpg',
//                               height: screenHeight * 0.25,
//                               width: screenWidth * 0.4,
//                               fit: BoxFit.cover,
//                             ),
//                           ),
//                         ),
//                       ),
//                       SizedBox(height: screenHeight * 0.01),
//                       Text(
//                         'Teriyaki Sauce Dishes',
//                         style: TextStyle(
//                           color: Colors.green.shade800,
//                           fontSize: screenWidth * 0.035,
//                         ),
//                       ),
//                     ],
//                   ),
//                   Column(
//                     children: [
//                       GestureDetector(
//                         onTap: () {
//                           Navigator.push(
//                             context,
//                             MaterialPageRoute(
//                                 builder: (context) => ramen1111()),
//                           );
//                         },
//                         child: Card(
//                           elevation: 4,
//                           shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(10)),
//                           child: ClipRRect(
//                             borderRadius: BorderRadius.circular(10),
//                             child: Image.asset(
//                               'assets5/images5/noodles.jpeg',
//                               height: screenHeight * 0.25,
//                               width: screenWidth * 0.4,
//                               fit: BoxFit.cover,
//                             ),
//                           ),
//                         ),
//                       ),
//                       SizedBox(height: screenHeight * 0.01),
//                       Text(
//                         'Ramen',
//                         style: TextStyle(
//                           color: Colors.green.shade800,
//                           fontSize: screenWidth * 0.035,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//             SizedBox(height: screenHeight * 0.02),
//             Container(
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                 children: [
//                   Column(
//                     children: [
//                       GestureDetector(
//                         onTap: () {
//                           Navigator.push(
//                             context,
//                             MaterialPageRoute(builder: (context) => cracker11()),
//                           );
//                         },
//                         child: Card(
//                           elevation: 4,
//                           shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(10)),
//                           child: ClipRRect(
//                             borderRadius: BorderRadius.circular(10),
//                             child: Image.asset(
//                               'assets5/images5/rice.jpeg',
//                               height: screenHeight * 0.25,
//                               width: screenWidth * 0.4,
//                               fit: BoxFit.cover,
//                             ),
//                           ),
//                         ),
//                       ),
//                       SizedBox(height: screenHeight * 0.01),
//                       Text(
//                         'Rice Crackers',
//                         style: TextStyle(
//                           color: Colors.green.shade800,
//                           fontSize: screenWidth * 0.035,
//                         ),
//                       ),
//                     ],
//                   ),
//                   Column(
//                     children: [
//                       GestureDetector(
//                         onTap: () {
//                           Navigator.push(
//                             context,
//                             MaterialPageRoute(builder: (context) => tempura1()),
//                           );
//                         },
//                         child: Card(
//                           elevation: 4,
//                           shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(10)),
//                           child: ClipRRect(
//                             borderRadius: BorderRadius.circular(10),
//                             child: Image.asset(
//                               'assets5/images5/tempura.jpg',
//                               height: screenHeight * 0.25,
//                               width: screenWidth * 0.4,
//                               fit: BoxFit.cover,
//                             ),
//                           ),
//                         ),
//                       ),
//                       SizedBox(height: screenHeight * 0.01),
//                       Text(
//                         'Tempura',
//                         style: TextStyle(
//                           color: Colors.green.shade800,
//                           fontSize: screenWidth * 0.035,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:recepie_app/Karaage.dart';
import 'package:recepie_app/carbschina.dart';
import 'package:recepie_app/chinaalcohol.dart';
import 'package:recepie_app/chinacarbs2.dart';
import 'package:recepie_app/chinadiabetes.dart';
import 'package:recepie_app/chinafatty2.dart';
import 'package:recepie_app/chinajunk.dart';
import 'package:recepie_app/chinaprocess2.dart';
import 'package:recepie_app/chinarice.dart';
import 'package:recepie_app/cracker.dart';
import 'package:recepie_app/crispy%20duck.dart';
import 'package:recepie_app/croc.dart';
import 'package:recepie_app/dairychinapcos.dart';
import 'package:recepie_app/duck.dart';
import 'package:recepie_app/fridaychinagut.dart';
import 'package:recepie_app/frywon.dart';
import 'package:recepie_app/glutenchina.dart';
import 'package:recepie_app/high.dart';
import 'package:recepie_app/highgichina.dart';
import 'package:recepie_app/japan%20soya.dart';
import 'package:recepie_app/justchina.dart';
import 'package:recepie_app/korokke.dart';
import 'package:recepie_app/kung.dart';
import 'package:recepie_app/mayo%20roll.dart';
import 'package:recepie_app/misosoup.dart';
import 'package:recepie_app/mondaychinagut.dart';
import 'package:recepie_app/okkkk.dart';
import 'package:recepie_app/ramen.dart';
import 'package:recepie_app/ramendiabetes.dart';
import 'package:recepie_app/ricecracker.dart';
import 'package:recepie_app/saturdaychinagut.dart';
import 'package:recepie_app/sauce.dart';
import 'package:recepie_app/tempura.dart';
import 'package:recepie_app/tempurajapandiabetes.dart';
import 'package:recepie_app/teriyakijapandiabetes.dart';
import 'package:recepie_app/tofu.dart';
import 'package:recepie_app/tonkatsu.dart';
import 'package:recepie_app/tso.dart';
import 'package:recepie_app/tt.dart';
import 'package:recepie_app/tuesdaygutchina.dart';
import 'package:recepie_app/thursdaychinagut.dart';
import 'package:recepie_app/wednesdaychinagut.dart';
import 'package:recepie_app/young.dart';

class highgijapan11 extends StatefulWidget {
  const highgijapan11({super.key});
  @override
  State<highgijapan11> createState() => _highgijapan11State();
}

class _highgijapan11State extends State<highgijapan11> {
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
            'High GI Food',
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
                    child: Text('Food To Avoid',
                        style: TextStyle(
                            fontSize: subtitleFontSize,
                            color: Colors.green.shade800)),
                  )),

              StreamBuilder<QuerySnapshot>(
                stream: FirebaseFirestore.instance.collection('japandiabeteshighgi').snapshots(),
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

                              if (route == 'Teriyaki Sauce Dish') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => teriyaki()),
                                );
                              } else if (route == 'Ramen') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => ramen1111()),
                                );
                              } else if (route == 'Rice Crackers') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => cracker11()),
                                );
                              } else if (route == 'Tempura') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (_) => tempura1()),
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







