// import 'package:flutter/material.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:recepie_app/gaitod.dart';
// import 'package:recepie_app/kanomkrok.dart';
// import 'package:recepie_app/kanomkrok2.dart';
// import 'package:recepie_app/khao.dart';
// import 'package:recepie_app/khaopad2.dart';
// import 'package:recepie_app/mama.dart';
// import 'package:recepie_app/moo%20ping.dart';
// import 'package:recepie_app/namprik.dart';
// import 'package:recepie_app/padthai.dart';
// import 'package:recepie_app/padthai2.dart';
// import 'package:recepie_app/padthai3.dart';
// import 'package:recepie_app/pohthai.dart';
// import 'package:recepie_app/stickyrice.dart';
// import 'package:recepie_app/thai2.dart';
// import 'package:recepie_app/thaicurry.dart';
// import 'package:recepie_app/wafers.dart';
//
// class thaisodium extends StatefulWidget {
//   const thaisodium({super.key});
//
//   @override
//   State<thaisodium> createState() => _thaisodiumState();
// }
//
// class _thaisodiumState extends State<thaisodium> {
//
//   @override
//   Widget build(BuildContext context) {
//     // 📱 Screen dimensions
//     final screenWidth = MediaQuery.of(context).size.width;
//     final screenHeight = MediaQuery.of(context).size.height;
//
//     // 📏 Sizes based on screen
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
//           'Sodium',
//           style: TextStyle(
//             fontSize: titleFontSize,
//             fontWeight: FontWeight.bold,
//             color: Colors.green.shade800,
//           ),
//         ),
//       ),
//       body: SingleChildScrollView(
//         child: Column(
//           children: [
//             // Subtitle
//             Padding(
//               padding: EdgeInsets.only(
//                 left: screenWidth * 0.05,
//                 top: screenHeight * 0.015,
//               ),
//               child: Align(
//                 alignment: Alignment.centerLeft,
//                 child: Text(
//                   'Food Categories To Avoid',
//                   style: TextStyle(
//                     fontSize: subtitleFontSize,
//                     color: Colors.green.shade800,
//                   ),
//                 ),
//               ),
//             ),
//             SizedBox(height: screenHeight * 0.025),
//
//             // Row 1
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//               children: [
//                 Column(
//                   children: [
//                     GestureDetector(
//                       onTap: () {
//                         Navigator.push(context,
//                             MaterialPageRoute(builder: (context) => padthai3()));
//                       },
//         child: StreamBuilder<DocumentSnapshot>(
//         stream: FirebaseFirestore.instance.collection('thai_highgi').doc('pad thai').snapshots(),
//     builder: (context, snapshot) {
//       final data = snapshot.data?.data() as Map<String, dynamic>?;
//       final imagePath = data?['image'] ?? 'assets6/images6/ola.jpg';
//       return Card(
//         elevation: 4,
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(cardRadius),
//         ),
//         child: ClipRRect(
//           borderRadius: BorderRadius.circular(cardRadius),
//           child: Image.asset(
//             'assets6/images6/ola.jpg',
//             height: imageHeight,
//             width: imageWidth,
//             fit: BoxFit.cover,
//           ),
//         ),
//       );
//     }
//         )
//                     ),
//                     SizedBox(height: screenHeight * 0.01),
//                     Text(
//                       'Pad Thai',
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
//                         Navigator.push(context,
//                             MaterialPageRoute(builder: (context) => thaicurry3()));
//                       },
//     child: StreamBuilder<DocumentSnapshot>(
//     stream: FirebaseFirestore.instance.collection('thai_highgi').doc('Thai Curry').snapshots(),
//     builder: (context, snapshot) {
//       final data = snapshot.data?.data() as Map<String, dynamic>?;
//       final imagePath = data?['image'] ?? 'assets6/images6/ola.jpg';
//       return Card(
//         elevation: 4,
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(cardRadius),
//         ),
//         child: ClipRRect(
//           borderRadius: BorderRadius.circular(cardRadius),
//           child: Image.asset(
//             'assets20/images20/111.jpeg',
//             height: imageHeight,
//             width: imageWidth,
//             fit: BoxFit.cover,
//           ),
//         ),
//       );
//     }
//     )
//                     ),
//                     SizedBox(height: screenHeight * 0.01),
//                     Text(
//                       'Thai Curry',
//                       style: TextStyle(
//                         fontSize: textFontSize,
//                         color: Colors.green.shade800,
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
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
//                         Navigator.push(context,
//                             MaterialPageRoute(builder: (context) => namprik3()));
//                       },
//         child: StreamBuilder<DocumentSnapshot>(
//         stream: FirebaseFirestore.instance.collection('thai_highgi').doc('Nam Prik').snapshots(),
//     builder: (context, snapshot) {
//       final data = snapshot.data?.data() as Map<String, dynamic>?;
//       final imagePath = data?['image'] ?? 'assets6/images6/ola.jpg';
//       return Card(
//         elevation: 4,
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(cardRadius),
//         ),
//         child: ClipRRect(
//           borderRadius: BorderRadius.circular(cardRadius),
//           child: Image.asset(
//             'assets20/images20/112.jpeg',
//             height: imageHeight,
//             width: imageWidth,
//             fit: BoxFit.cover,
//           ),
//         ),
//       );
//     }
//         )
//                     ),
//                     SizedBox(height: screenHeight * 0.01),
//                     Text(
//                       'Nam Prik',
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
//                         Navigator.push(context,
//                             MaterialPageRoute(builder: (context) => mooping3()));
//                       },
//     child: StreamBuilder<DocumentSnapshot>(
//     stream: FirebaseFirestore.instance.collection('thai_highgi').doc('Moo Ping').snapshots(),
//     builder: (context, snapshot) {
//       final data = snapshot.data?.data() as Map<String, dynamic>?;
//       final imagePath = data?['image'] ?? 'assets6/images6/ola.jpg';
//       return Card(
//         elevation: 4,
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(cardRadius),
//         ),
//         child: ClipRRect(
//           borderRadius: BorderRadius.circular(cardRadius),
//           child: Image.asset(
//             'assets20/images20/moo.jpeg',
//             height: imageHeight,
//             width: imageWidth,
//             fit: BoxFit.cover,
//           ),
//         ),
//       );
//     }
//     )
//                     ),
//                     SizedBox(height: screenHeight * 0.01),
//                     Text(
//                       'Moo Ping',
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
import 'package:recepie_app/deepfriedthai.dart';
import 'package:recepie_app/fridaychinagut.dart';
import 'package:recepie_app/fried%20food%20obesity.dart';
import 'package:recepie_app/glutenchina.dart';
import 'package:recepie_app/highgi.dart';
import 'package:recepie_app/highgichina.dart';
import 'package:recepie_app/highgiindia.dart';
import 'package:recepie_app/highgijapan.dart';
import 'package:recepie_app/highgithai.dart';
import 'package:recepie_app/indianartificial.dart';
import 'package:recepie_app/indiandiabetesdrink.dart';
import 'package:recepie_app/indianfried2.dart';
import 'package:recepie_app/junkfoodpcos3.dart';
import 'package:recepie_app/laokhao.dart';
import 'package:recepie_app/mekhong2.dart';
import 'package:recepie_app/mondaychinagut.dart';
import 'package:recepie_app/moo%20ping.dart';
import 'package:recepie_app/namprik.dart';
import 'package:recepie_app/padthai3.dart';
import 'package:recepie_app/processed.dart';
import 'package:recepie_app/saturdaychinagut.dart';
import 'package:recepie_app/sodiumjapan.dart';
import 'package:recepie_app/sodiumthai.dart';
import 'package:recepie_app/sugaryfood.dart';
import 'package:recepie_app/sugaryjapan.dart';
import 'package:recepie_app/sugarythai.dart';
import 'package:recepie_app/thaibeer.dart';
import 'package:recepie_app/thaicurry.dart';
import 'package:recepie_app/tuesdaygutchina.dart';
import 'package:recepie_app/thursdaychinagut.dart';
import 'package:recepie_app/wednesdaychinagut.dart';
import 'package:recepie_app/yadong.dart';

class thaisodium extends StatefulWidget {
  const thaisodium({super.key});

  @override
  State<thaisodium> createState() => _thaisodiumState();
}

class _thaisodiumState extends State<thaisodium> {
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
            'Sodium',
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
                    child: Text('Drinks To Avoid',
                        style: TextStyle(
                            fontSize: subtitleFontSize,
                            color: Colors.green.shade800)),
                  )),

              StreamBuilder<QuerySnapshot>(
                stream: FirebaseFirestore.instance.collection('thaiobeistysodium').snapshots(),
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
                                      builder: (_) => padthai3()),
                                );
                              } else if (route == 'Thai Curry') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => thaicurry3()),
                                );
                              } else if (route == 'Nam Prik') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => namprik3()),
                                );
                              } else if (route == 'Moo Ping') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (_) => mooping3()),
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





