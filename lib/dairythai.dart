// import 'package:flutter/material.dart';
// import 'package:recepie_app/Pad%20Kra%20Pao.dart';
// import 'package:recepie_app/Sangkaya.dart';
// import 'package:recepie_app/againSangkhaya.dart';
// import 'package:recepie_app/againTub%20Tim%20Grob.dart';
// import 'package:recepie_app/chayen400.dart';
// import 'package:recepie_app/cookies.dart';
// import 'package:recepie_app/dim%20sum.dart';
// import 'package:recepie_app/kanomjeeb.dart';
// import 'package:recepie_app/lo%20mein.dart';
// import 'package:recepie_app/pad1.dart';
// import 'package:recepie_app/pancake.dart';
// import 'package:recepie_app/pazzta.dart';
// import 'package:recepie_app/potatoes.dart';
// import 'package:recepie_app/rice.dart';
// import 'package:recepie_app/sweet.dart';
// import 'package:recepie_app/thaicurry100.dart';
// import 'package:recepie_app/wontonsoup.dart';
//
// class dairythai extends StatefulWidget {
//   const dairythai({super.key});
//
//   @override
//   State<dairythai> createState() => _dairythaiState();
// }
//
// class _dairythaiState extends State<dairythai> {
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
//     final textFontSize = screenWidth * 0.04;
//
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(
//           'Dairy',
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
//                           MaterialPageRoute(builder: (context) => chayen9()),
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
//                             'assets20/images20/chayen2.jpeg',
//                             height: imageHeight,
//                             width: imageWidth,
//                             fit: BoxFit.cover,
//                           ),
//                         ),
//                       ),
//                     ),
//                     SizedBox(height: screenHeight * 0.01),
//                     Text(
//                       'Cha Yen',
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
//                           MaterialPageRoute(builder: (context) => tubtimgrob23()),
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
//                             'assets20/images20/tub2.jpeg',
//                             height: imageHeight,
//                             width: imageWidth,
//                             fit: BoxFit.cover,
//                           ),
//                         ),
//                       ),
//                     ),
//                     SizedBox(height: screenHeight * 0.01),
//                     Text(
//                       'Tub Tim Grob',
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
//                           MaterialPageRoute(builder: (context) => Sangkaya()),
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
//                             'assets20/images20/vha.jpeg',
//                             height: imageHeight,
//                             width: imageWidth,
//                             fit: BoxFit.cover,
//                           ),
//                         ),
//                       ),
//                     ),
//                     SizedBox(height: screenHeight * 0.01),
//                     Text(
//                       'Sangkhaya',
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
//                           MaterialPageRoute(builder: (context) => thaicurry5()),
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
//                             'assets20/images20/tarang.jpeg',
//                             height: imageHeight,
//                             width: imageWidth,
//                             fit: BoxFit.cover,
//                           ),
//                         ),
//                       ),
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
//           ],
//         ),
//       ),
//     );
//   }
// }


import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:recepie_app/Pad%20Kra%20Pao.dart';
import 'package:recepie_app/againSangkhaya.dart';
import 'package:recepie_app/againTub%20Tim%20Grob.dart';
import 'package:recepie_app/carbs%20second.dart';
import 'package:recepie_app/carbs.dart';
import 'package:recepie_app/carbschina.dart';
import 'package:recepie_app/chayen400.dart';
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
import 'package:recepie_app/icetea.dart';
import 'package:recepie_app/indianartificial.dart';
import 'package:recepie_app/indiandiabetesdrink.dart';
import 'package:recepie_app/indianfried2.dart';
import 'package:recepie_app/junkfoodpcos3.dart';
import 'package:recepie_app/kanomjeeb.dart';
import 'package:recepie_app/laokhao.dart';
import 'package:recepie_app/lod.dart';
import 'package:recepie_app/mango2.dart';
import 'package:recepie_app/mekhong2.dart';
import 'package:recepie_app/milktea.dart';
import 'package:recepie_app/mondaychinagut.dart';
import 'package:recepie_app/pad1.dart';
import 'package:recepie_app/pancake.dart';
import 'package:recepie_app/processed.dart';
import 'package:recepie_app/saturdaychinagut.dart';
import 'package:recepie_app/sodiumjapan.dart';
import 'package:recepie_app/sodiumthai.dart';
import 'package:recepie_app/sugaryfood.dart';
import 'package:recepie_app/sugaryjapan.dart';
import 'package:recepie_app/sugarythai.dart';
import 'package:recepie_app/thaibeer.dart';
import 'package:recepie_app/thaicurry100.dart';
import 'package:recepie_app/tuesdaygutchina.dart';
import 'package:recepie_app/thursdaychinagut.dart';
import 'package:recepie_app/wednesdaychinagut.dart';
import 'package:recepie_app/yadong.dart';

class dairythai extends StatefulWidget {
  const dairythai({super.key});

  @override
  State<dairythai> createState() => _dairythaiState();
}

class _dairythaiState extends State<dairythai> {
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
            'Dairy',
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
                stream: FirebaseFirestore.instance.collection('thaigutdairy').snapshots(),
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

                              if (route == 'Cha Yen') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => chayen9()),
                                );
                              } else if (route == 'Tub Tim Grob') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => tubtimgrob23()),
                                );
                              } else if (route == 'Sangkaya') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => sangkhaya4()),
                                );
                              } else if (route == 'Thai Curry') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (_) => thaicurry5()),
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







