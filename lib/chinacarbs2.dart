// import 'package:flutter/material.dart';
// import 'package:recepie_app/bao.dart';
// import 'package:recepie_app/duck.dart';
// import 'package:recepie_app/honey.dart';
// import 'package:recepie_app/noodles2.dart';
//
// class chinacarbs2 extends StatefulWidget {
//   const chinacarbs2({super.key});
//
//   @override
//   State<chinacarbs2> createState() => _chinacarbs2State();
// }
//
// class _chinacarbs2State extends State<chinacarbs2> {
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
//           'Refined Carbs',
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
//                   'Food  To Avoid',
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
//             Container(
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                 children: [
//                   Column(
//                     children: [
//                       GestureDetector(
//                         onTap: () {
//                           Navigator.push(context,
//                               MaterialPageRoute(builder: (context) => BaoBun()));
//                         },
//                         child: Card(
//                           elevation: 4,
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(cardRadius),
//                           ),
//                           child: ClipRRect(
//                             borderRadius: BorderRadius.circular(cardRadius),
//                             child: Image.asset(
//                               'assets16/images16/bun.jpeg',
//                               height: imageHeight,
//                               width: imageWidth,
//                               fit: BoxFit.cover,
//                             ),
//                           ),
//                         ),
//                       ),
//                       SizedBox(height: screenHeight * 0.01),
//                       Text(
//                         'Bao Buns',
//                         style: TextStyle(
//                           color: Colors.green.shade800,
//                           fontSize: textFontSize,
//                         ),
//                       ),
//                     ],
//                   ),
//                   Column(
//                     children: [
//                       GestureDetector(
//                         onTap: () {
//                           Navigator.push(context,
//                               MaterialPageRoute(builder: (context) => PekingDuck()));
//                         },
//                         child: Card(
//                           elevation: 4,
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(cardRadius),
//                           ),
//                           child: ClipRRect(
//                             borderRadius: BorderRadius.circular(cardRadius),
//                             child: Image.asset(
//                               'assets16/images16/duck.jpeg',
//                               height: imageHeight,
//                               width: imageWidth,
//                               fit: BoxFit.cover,
//                             ),
//                           ),
//                         ),
//                       ),
//                       SizedBox(height: screenHeight * 0.01),
//                       Text(
//                         'Peking Duck',
//                         style: TextStyle(
//                           color: Colors.green.shade800,
//                           fontSize: textFontSize,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//
//             SizedBox(height: screenHeight * 0.025),
//
//             // Row 2
//             Container(
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                 children: [
//                   Column(
//                     children: [
//                       GestureDetector(
//                         onTap: () {
//                           Navigator.push(
//                               context,
//                               MaterialPageRoute(
//                                   builder: (context) => HoneyWalnutShrimp()));
//                         },
//                         child: Card(
//                           elevation: 4,
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(cardRadius),
//                           ),
//                           child: ClipRRect(
//                             borderRadius: BorderRadius.circular(cardRadius),
//                             child: Image.asset(
//                               'assets16/images16/00.jpeg',
//                               height: imageHeight,
//                               width: imageWidth,
//                               fit: BoxFit.cover,
//                             ),
//                           ),
//                         ),
//                       ),
//                       SizedBox(height: screenHeight * 0.01),
//                       Text(
//                         'Honey Walnut Shrimp',
//                         style: TextStyle(
//                           color: Colors.green.shade800,
//                           fontSize: textFontSize,
//                         ),
//                       ),
//                     ],
//                   ),
//                   Column(
//                     children: [
//                       GestureDetector(
//                         onTap: () {
//                           Navigator.push(context,
//                               MaterialPageRoute(builder: (context) => Noodles2()));
//                         },
//                         child: Card(
//                           elevation: 4,
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(cardRadius),
//                           ),
//                           child: ClipRRect(
//                             borderRadius: BorderRadius.circular(cardRadius),
//                             child: Image.asset(
//                               'assets16/images16/99.jpeg',
//                               height: imageHeight,
//                               width: imageWidth,
//                               fit: BoxFit.cover,
//                             ),
//                           ),
//                         ),
//                       ),
//                       SizedBox(height: screenHeight * 0.01),
//                       Text(
//                         'Noodles',
//                         style: TextStyle(
//                           color: Colors.green.shade800,
//                           fontSize: textFontSize,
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
import 'package:recepie_app/bao.dart';
import 'package:recepie_app/carbschina.dart';
import 'package:recepie_app/chinaalcohol.dart';
import 'package:recepie_app/chinacarbs2.dart';
import 'package:recepie_app/chinadiabetes.dart';
import 'package:recepie_app/chinafatty2.dart';
import 'package:recepie_app/chinajunk.dart';
import 'package:recepie_app/chinaprocess2.dart';
import 'package:recepie_app/croc.dart';
import 'package:recepie_app/dairychinapcos.dart';
import 'package:recepie_app/duck.dart';
import 'package:recepie_app/fridaychinagut.dart';
import 'package:recepie_app/glutenchina.dart';
import 'package:recepie_app/high.dart';
import 'package:recepie_app/highgichina.dart';
import 'package:recepie_app/honey.dart';
import 'package:recepie_app/justchina.dart';
import 'package:recepie_app/longan.dart';
import 'package:recepie_app/lychee.dart';
import 'package:recepie_app/mondaychinagut.dart';
import 'package:recepie_app/nashi.dart';
import 'package:recepie_app/noodles2.dart';
import 'package:recepie_app/pitaya.dart';
import 'package:recepie_app/saturdaychinagut.dart';
import 'package:recepie_app/tuesdaygutchina.dart';
import 'package:recepie_app/thursdaychinagut.dart';
import 'package:recepie_app/wednesdaychinagut.dart';

class chinacarbs2 extends StatefulWidget {
  const chinacarbs2({super.key});

  @override
  State<chinacarbs2> createState() => _chinacarbs2State();
}

class _chinacarbs2State extends State<chinacarbs2> {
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
            'Refined Carbs',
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
                stream: FirebaseFirestore.instance.collection('chinadiabetescarbs').snapshots(),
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

                              if (route == 'Bao Bunss') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => BaoBun()),
                                );
                              } else if (route == 'Peking Duck') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => PekingDuck()),
                                );
                              } else if (route == ' Walnut Shrimp') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => HoneyWalnutShrimp()),
                                );
                              } else if (route == 'Noodles') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (_) => Noodles2()),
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





