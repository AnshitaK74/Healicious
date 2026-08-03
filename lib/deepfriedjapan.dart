// import 'package:flutter/material.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:recepie_app/Karaage.dart';
// import 'package:recepie_app/k.dart';
// import 'package:recepie_app/tofu.dart';
// import 'package:recepie_app/tonkatsu.dart';
//
// class deepfriedjapan extends StatefulWidget {
//   const deepfriedjapan({super.key});
//
//   @override
//   State<deepfriedjapan> createState() => _deepfriedjapanState();
// }
//
// class _deepfriedjapanState extends State<deepfriedjapan> {
//
//
//   Future<void> addDeep() async {
//     try {
//       final ref = FirebaseFirestore.instance.collection('japan_deep fried avoid');
//
//       await ref.doc('Tonkatsu').set({
//         "image": "assets5/images5/tonkatsu.jpg",
//         "name": "Tonkatsu",
//         "createdAt": FieldValue.serverTimestamp(),
//       });
//
//       await ref.doc('karage').set({
//         "image": "assets5/images5/karage.jpg",
//         "name": "karage",
//         "createdAt": FieldValue.serverTimestamp(),
//       });
//
//       await ref.doc('tofu').set({
//         "image": "assets5/images5/tofu.jpeg",
//         "name": "tofu",
//         "createdAt": FieldValue.serverTimestamp(),
//       });
//
//       await ref.doc('korokke').set({
//         "image": "assets5/images5/k.jpeg",
//         "name": "korokke",
//         "createdAt": FieldValue.serverTimestamp(),
//       });
//
//       print("All food added successfully");
//     } catch (e) {
//       print("Error adding food: $e");
//     }
//   }
//
//   void initState() {
//     super.initState();
//     Future.microtask(() => addDeep());
//   }
//   @override
//   Widget build(BuildContext context) {
//     final screenWidth = MediaQuery.of(context).size.width;
//     final screenHeight = MediaQuery.of(context).size.height;
//     final borderRadius = BorderRadius.circular(screenWidth * 0.04);
//
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(
//           'Deep Fried Food',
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
//                   'Food To Avoid',
//                   style: TextStyle(
//                     fontSize: screenWidth * 0.05,
//                     color: Colors.green.shade800,
//                   ),
//                 ),
//               ),
//             ),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//               children: [
//                 Column(
//                   children: [
//                     GestureDetector(
//                       onTap: () {
//                         Navigator.push(context,
//                             MaterialPageRoute(builder: (context) => tonkatsu()));
//                       },
//                       child: Card(
//                         elevation: 4,
//                         shape: RoundedRectangleBorder(
//                           borderRadius: borderRadius,
//                         ),
//                         child: ClipRRect(
//                           borderRadius: borderRadius,
//                           child: Image.asset(
//                             'assets5/images5/tonkatsu.jpg',
//                             height: screenHeight * 0.25,
//                             width: screenWidth * 0.4,
//                             fit: BoxFit.cover,
//                           ),
//                         ),
//                       ),
//                     ),
//                     SizedBox(height: screenHeight * 0.01),
//                     Text(
//                       'Tonkatsu',
//                       style: TextStyle(
//                         color: Colors.green.shade800,
//                         fontSize: screenWidth * 0.035,
//                       ),
//                     ),
//                   ],
//                 ),
//                 Column(
//                   children: [
//                     GestureDetector(
//                       onTap: () {
//                         Navigator.push(context,
//                             MaterialPageRoute(builder: (context) => karaage()));
//                       },
//                       child: Card(
//                         elevation: 4,
//                         shape: RoundedRectangleBorder(
//                           borderRadius: borderRadius,
//                         ),
//                         child: ClipRRect(
//                           borderRadius: borderRadius,
//                           child: Image.asset(
//                             'assets5/images5/karage.jpg',
//                             height: screenHeight * 0.25,
//                             width: screenWidth * 0.4,
//                             fit: BoxFit.cover,
//                           ),
//                         ),
//                       ),
//                     ),
//                     SizedBox(height: screenHeight * 0.01),
//                     Text(
//                       'Karaage',
//                       style: TextStyle(
//                         color: Colors.green.shade800,
//                         fontSize: screenWidth * 0.035,
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//             SizedBox(height: screenHeight * 0.02),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//               children: [
//                 Column(
//                   children: [
//                     GestureDetector(
//                       onTap: () {
//                         Navigator.push(context,
//                             MaterialPageRoute(builder: (context) => tofu()));
//                       },
//                       child: Card(
//                         elevation: 4,
//                         shape: RoundedRectangleBorder(
//                           borderRadius: borderRadius,
//                         ),
//                         child: ClipRRect(
//                           borderRadius: borderRadius,
//                           child: Image.asset(
//                             'assets5/images5/tofu.jpeg',
//                             height: screenHeight * 0.25,
//                             width: screenWidth * 0.4,
//                             fit: BoxFit.cover,
//                           ),
//                         ),
//                       ),
//                     ),
//                     SizedBox(height: screenHeight * 0.01),
//                     Text(
//                       'Agedashi Tofu',
//                       style: TextStyle(
//                         color: Colors.green.shade800,
//                         fontSize: screenWidth * 0.035,
//                       ),
//                     ),
//                   ],
//                 ),
//                 Column(
//                   children: [
//                     GestureDetector(
//                       onTap: () {
//                         Navigator.push(
//                             context, MaterialPageRoute(builder: (context) => k()));
//                       },
//                       child: Card(
//                         elevation: 4,
//                         shape: RoundedRectangleBorder(
//                           borderRadius: borderRadius,
//                         ),
//                         child: ClipRRect(
//                           borderRadius: borderRadius,
//                           child: Image.asset(
//                             'assets5/images5/k.jpeg',
//                             height: screenHeight * 0.25,
//                             width: screenWidth * 0.4,
//                             fit: BoxFit.cover,
//                           ),
//                         ),
//                       ),
//                     ),
//                     SizedBox(height: screenHeight * 0.01),
//                     Text(
//                       'Korokke',
//                       style: TextStyle(
//                         color: Colors.green.shade800,
//                         fontSize: screenWidth * 0.035,
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//             SizedBox(height: screenHeight * 0.03),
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
import 'package:recepie_app/justchina.dart';
import 'package:recepie_app/korokke.dart';
import 'package:recepie_app/kung.dart';
import 'package:recepie_app/mondaychinagut.dart';
import 'package:recepie_app/okkkk.dart';
import 'package:recepie_app/ramen.dart';
import 'package:recepie_app/saturdaychinagut.dart';
import 'package:recepie_app/sauce.dart';
import 'package:recepie_app/tempura.dart';
import 'package:recepie_app/tofu.dart';
import 'package:recepie_app/tonkatsu.dart';
import 'package:recepie_app/tso.dart';
import 'package:recepie_app/tuesdaygutchina.dart';
import 'package:recepie_app/thursdaychinagut.dart';
import 'package:recepie_app/wednesdaychinagut.dart';
import 'package:recepie_app/young.dart';

class deepfriedjapan extends StatefulWidget {
  const deepfriedjapan({super.key});

  @override
  State<deepfriedjapan> createState() => _deepfriedjapanState();
}

class _deepfriedjapanState extends State<deepfriedjapan> {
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
            'Deep Fried',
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
                stream: FirebaseFirestore.instance.collection('japanpcosdeepfried').snapshots(),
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

                              if (route == 'Tonkatsu') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => tonkatsu()),
                                );
                              } else if (route == 'Karage') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => karaage()),
                                );
                              } else if (route == 'Agadashi Tofu') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => tofu()),
                                );
                              } else if (route == 'Korokke') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (_) => korokke()),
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






