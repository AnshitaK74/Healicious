// import 'package:flutter/material.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:recepie_app/kanomkrok.dart';
// import 'package:recepie_app/khao.dart';
// import 'package:recepie_app/padthai.dart';
// import 'package:recepie_app/stickyrice.dart';
//
// class highgithai extends StatefulWidget {
//   const highgithai({super.key});
//
//   @override
//   State<highgithai> createState() => _highgithaiState();
// }
//
// class _highgithaiState extends State<highgithai> {
//
//
//   @override
//   Widget build(BuildContext context) {
//     // Responsive measurements
//     final screenWidth = MediaQuery.of(context).size.width;
//     final screenHeight = MediaQuery.of(context).size.height;
//
//     final horizontalPadding = screenWidth * 0.05; // 5% of width
//     final imageHeight = screenHeight * 0.25;      // 25% of height
//     final imageWidth = screenWidth * 0.4;         // 40% of width
//     final borderRadius = screenWidth * 0.025;     // 2.5% of width
//     final fontSizeTitle = screenWidth * 0.08;     // 8% of width
//     final fontSizeSubtitle = screenWidth * 0.05;  // 5% of width
//     final fontSizeText = screenWidth * 0.035;     // 3.5% of width
//     final spacingSmall = screenHeight * 0.01;     // small gap
//     final spacingMedium = screenHeight * 0.02;    // medium gap
//
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(
//           'High GI',
//           style: TextStyle(
//             fontSize: fontSizeTitle,
//             fontWeight: FontWeight.bold,
//             color: Colors.green.shade800,
//           ),
//         ),
//       ),
//       body: SingleChildScrollView(
//         child: Column(
//           children: [
//             Padding(
//               padding: EdgeInsets.all(horizontalPadding),
//               child: Align(
//                 alignment: Alignment.centerLeft,
//                 child: Text(
//                   'Food Categories To Avoid',
//                   style: TextStyle(
//                     fontSize: fontSizeSubtitle,
//                     color: Colors.green.shade800,
//                   ),
//                 ),
//               ),
//             ),
//             // Row 1
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//               children: [
//                 Column(
//                   children: [
//                     GestureDetector(
//                       onTap: () {
//                         Navigator.push(context,
//                           MaterialPageRoute(builder: (context) => padthai()),
//                         );
//                       },
//         child: StreamBuilder<DocumentSnapshot>(
//         stream: FirebaseFirestore.instance.collection('thai_highgi').doc('pad thai').snapshots(),
//     builder: (context, snapshot) {
//     final data = snapshot.data?.data() as Map<String, dynamic>?;
//     final imagePath = data?['image'] ?? 'assets6/images6/ola.jpg';
//                       return Card(
//                         elevation: 4,
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(borderRadius),
//                         ),
//                         child: ClipRRect(
//                           borderRadius: BorderRadius.circular(borderRadius),
//                           child: Image.asset(
//                             'assets6/images6/ola.jpg',
//                             height: imageHeight,
//                             width: imageWidth,
//                             fit: BoxFit.cover,
//                           ),
//                         ),
//                       );
//     }
//         ),
//     ),
//                     SizedBox(height: spacingSmall),
//                     Text(
//                       'Pad thai',
//                       style: TextStyle(
//                         fontSize: fontSizeText,
//                         color: Colors.green.shade800,
//                       ),
//                     ),
//                   ],
//                 ),
//                 Column(
//                   children: [
//                     GestureDetector(
//                       onTap: () {
//                         Navigator.push(context,
//                           MaterialPageRoute(builder: (context) => kanomkrok()),
//                         );
//                       },
//     child: StreamBuilder<DocumentSnapshot>(
//     stream: FirebaseFirestore.instance.collection('thai_highgi').doc('kanom kork').snapshots(),
//     builder: (context, snapshot) {
//     final data = snapshot.data?.data() as Map<String, dynamic>?;
//     final imagePath = data?['image'] ?? 'assets6/images6/coco.jpg';
//                       return Card(
//                         elevation: 4,
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(borderRadius),
//                         ),
//                         child: ClipRRect(
//                           borderRadius: BorderRadius.circular(borderRadius),
//                           child: Image.asset(
//                             'assets6/images6/coco.jpg',
//                             height: imageHeight,
//                             width: imageWidth,
//                             fit: BoxFit.cover,
//                           ),
//                         ),
//                       );
//     }
//     ),
//                     ),
//                     SizedBox(height: spacingSmall),
//                     Text(
//                       'Kanom Krok',
//                       style: TextStyle(
//                         fontSize: fontSizeText,
//                         color: Colors.green.shade800,
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//             SizedBox(height: spacingMedium),
//             // Row 2
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//               children: [
//                 Column(
//                   children: [
//                     GestureDetector(
//                       onTap: () {
//                         Navigator.push(context,
//                           MaterialPageRoute(builder: (context) => khaopad()),
//                         );
//                       },
//         child: StreamBuilder<DocumentSnapshot>(
//         stream: FirebaseFirestore.instance.collection('thai_highgi').doc('khao pad').snapshots(),
//     builder: (context, snapshot) {
//     final data = snapshot.data?.data() as Map<String, dynamic>?;
//     final imagePath = data?['image'] ?? 'assets6/images6/khao.jpg';
//                       return Card(
//                         elevation: 4,
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(borderRadius),
//                         ),
//                         child: ClipRRect(
//                           borderRadius: BorderRadius.circular(borderRadius),
//                           child: Image.asset(
//                             'assets6/images6/khao.jpg',
//                             height: imageHeight,
//                             width: imageWidth,
//                             fit: BoxFit.cover,
//                           ),
//                         ),
//                       );
//     }
//         ),
//                     ),
//                     SizedBox(height: spacingSmall),
//                     Text(
//                       'Khao pad',
//                       style: TextStyle(
//                         fontSize: fontSizeText,
//                         color: Colors.green.shade800,
//                       ),
//                     ),
//                   ],
//                 ),
//                 Column(
//                   children: [
//                     GestureDetector(
//                       onTap: () {
//                         Navigator.push(context,
//                           MaterialPageRoute(builder: (context) => thaistickyrice()),
//                         );
//                       },
//                       child: StreamBuilder<DocumentSnapshot>(
//                           stream: FirebaseFirestore.instance.collection('thai_highgi').doc('thai sticky rice').snapshots(),
//                           builder: (context, snapshot) {
//                             final data = snapshot.data?.data() as Map<String, dynamic>?;
//                             final imagePath = data?['image'] ?? 'assets6/images6/thai.jpg';
//
//                       return Card(
//                         elevation: 4,
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(borderRadius),
//                         ),
//                         child: ClipRRect(
//                           borderRadius: BorderRadius.circular(borderRadius),
//                           child: Image.asset(
//                             'assets6/images6/thai.jpg',
//                             height: imageHeight,
//                             width: imageWidth,
//                             fit: BoxFit.cover,
//     ),
//     ),
//     );
//   }
//   ),
//   ),
//                     SizedBox(height: spacingSmall),
//                     Text(
//                       'Thai sticky rice',
//                       style: TextStyle(
//                         fontSize: fontSizeText,
//                         color: Colors.green.shade800,
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//             SizedBox(height: spacingMedium),
//           ],
//         ),
//       ),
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
import 'package:recepie_app/indian%20samosa.dart';
import 'package:recepie_app/indianpoori.dart';
import 'package:recepie_app/indiarice.dart';
import 'package:recepie_app/junkfoodpcos3.dart';
import 'package:recepie_app/kachori44.dart';
import 'package:recepie_app/kanomkrok.dart';
import 'package:recepie_app/khao.dart';
import 'package:recepie_app/limca.dart';
import 'package:recepie_app/maaza.dart';
import 'package:recepie_app/maidaobese.dart';
import 'package:recepie_app/mondaychinagut.dart';
import 'package:recepie_app/padthai.dart';
import 'package:recepie_app/pakoda4.dart';
import 'package:recepie_app/poha.dart';
import 'package:recepie_app/processed.dart';
import 'package:recepie_app/saturdaychinagut.dart';
import 'package:recepie_app/sodiumjapan.dart';
import 'package:recepie_app/sprite.dart';
import 'package:recepie_app/stickyrice.dart';
import 'package:recepie_app/sugaryfood.dart';
import 'package:recepie_app/sugaryjapan.dart';
import 'package:recepie_app/thumpsup.dart';
import 'package:recepie_app/tuesdaygutchina.dart';
import 'package:recepie_app/thursdaychinagut.dart';
import 'package:recepie_app/wednesdaychinagut.dart';

class highgithai extends StatefulWidget {
  const highgithai({super.key});

  @override
  State<highgithai> createState() => _highgithaiState();
}

class _highgithaiState extends State<highgithai> {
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
                    child: Text('Foods To Avoid',
                        style: TextStyle(
                            fontSize: subtitleFontSize,
                            color: Colors.green.shade800)),
                  )),

              StreamBuilder<QuerySnapshot>(
                stream: FirebaseFirestore.instance.collection('thaipcoshighgi').snapshots(),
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

                              if (route == 'Pad Thai') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => padthai()),
                                );
                              } else if (route == 'Kanom Krok') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => kanomkrok()),
                                );
                              } else if (route == 'Khao Pad') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) =>khaopad()),
                                );
                              } else if (route == 'Sticky Rice') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (_) => thaistickyrice()),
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






