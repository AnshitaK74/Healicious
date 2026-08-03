// import 'package:flutter/material.dart';
// import 'package:recepie_app/boba.dart';
// import 'package:recepie_app/chayen.dart';
// import 'package:recepie_app/herbal.dart';
// import 'package:recepie_app/soy.dart';
//
// class sugarychina extends StatefulWidget {
//   const sugarychina({super.key});
//
//   @override
//   State<sugarychina> createState() => _chinacarbsState();
// }
//
// class _chinacarbsState extends State<sugarychina> {
//   @override
//   Widget build(BuildContext context) {
//     final screenWidth = MediaQuery.of(context).size.width;
//     final screenHeight = MediaQuery.of(context).size.height;
//
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(
//           'Sugary Beverages',
//           style: TextStyle(
//             fontWeight: FontWeight.bold,
//             fontSize: screenWidth * 0.08, // responsive font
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
//                 top: screenHeight * 0.02,
//               ),
//               child: Align(
//                 alignment: Alignment.centerLeft,
//                 child: Text(
//                   'Food  To Avoid',
//                   style: TextStyle(
//                     fontSize: screenWidth * 0.05,
//                     color: Colors.green.shade800,
//                   ),
//                 ),
//               ),
//             ),
//             SizedBox(height: screenHeight * 0.03),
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
//                             MaterialPageRoute(builder: (context) => ChaYen()),
//                           );
//                         },
//                         child: Card(
//                           elevation: 4,
//                           shape: RoundedRectangleBorder(
//                             borderRadius:
//                             BorderRadius.circular(screenWidth * 0.025),
//                           ),
//                           child: ClipRRect(
//                             borderRadius:
//                             BorderRadius.circular(screenWidth * 0.025),
//                             child: Image.asset(
//                               'assets6/images6/yen.jpeg',
//                               height: screenHeight * 0.25,
//                               width: screenWidth * 0.4,
//                               fit: BoxFit.cover,
//                             ),
//                           ),
//                         ),
//                       ),
//                       SizedBox(height: screenHeight * 0.01),
//                       Text(
//                         'cha yen',
//                         style: TextStyle(
//                           fontSize: screenWidth * 0.035,
//                           color: Colors.green.shade800,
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
//                             MaterialPageRoute(builder: (context) => BobaTea()),
//                           );
//                         },
//                         child: Card(
//                           elevation: 4,
//                           shape: RoundedRectangleBorder(
//                             borderRadius:
//                             BorderRadius.circular(screenWidth * 0.025),
//                           ),
//                           child: ClipRRect(
//                             borderRadius:
//                             BorderRadius.circular(screenWidth * 0.025),
//                             child: Image.asset(
//                               'assets6/images6/d.webp',
//                               height: screenHeight * 0.25,
//                               width: screenWidth * 0.4,
//                               fit: BoxFit.cover,
//                             ),
//                           ),
//                         ),
//                       ),
//                       SizedBox(height: screenHeight * 0.01),
//                       Text(
//                         'Boba Tea',
//                         style: TextStyle(
//                           fontSize: screenWidth * 0.035,
//                           color: Colors.green.shade800,
//                         ),
//                       ),
//                     ],
//                   )
//                 ],
//               ),
//             ),
//             SizedBox(height: screenHeight * 0.03),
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
//                             MaterialPageRoute(
//                                 builder: (context) => SweetenedSoyaMilk()),
//                           );
//                         },
//                         child: Card(
//                           elevation: 4,
//                           shape: RoundedRectangleBorder(
//                             borderRadius:
//                             BorderRadius.circular(screenWidth * 0.025),
//                           ),
//                           child: ClipRRect(
//                             borderRadius:
//                             BorderRadius.circular(screenWidth * 0.025),
//                             child: Image.asset(
//                               'assets6/images6/soy.webp',
//                               height: screenHeight * 0.25,
//                               width: screenWidth * 0.4,
//                               fit: BoxFit.cover,
//                             ),
//                           ),
//                         ),
//                       ),
//                       SizedBox(height: screenHeight * 0.01),
//                       Text(
//                         'Sweetened Soy Milk',
//                         style: TextStyle(
//                           fontSize: screenWidth * 0.035,
//                           color: Colors.green.shade800,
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
//                                 builder: (context) => ChineseHerbalDrink()),
//                           );
//                         },
//                         child: Card(
//                           elevation: 4,
//                           shape: RoundedRectangleBorder(
//                             borderRadius:
//                             BorderRadius.circular(screenWidth * 0.025),
//                           ),
//                           child: ClipRRect(
//                             borderRadius:
//                             BorderRadius.circular(screenWidth * 0.025),
//                             child: Image.asset(
//                               'assets6/images6/herbel.jpeg',
//                               height: screenHeight * 0.25,
//                               width: screenWidth * 0.4,
//                               fit: BoxFit.cover,
//                             ),
//                           ),
//                         ),
//                       ),
//                       SizedBox(height: screenHeight * 0.01),
//                       Text(
//                         'Chinese Herbal Drinks',
//                         style: TextStyle(
//                           fontSize: screenWidth * 0.035,
//                           color: Colors.green.shade800,
//                         ),
//                       ),
//                     ],
//                   )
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
import 'package:recepie_app/boba.dart';
import 'package:recepie_app/carbschina.dart';
import 'package:recepie_app/chayen.dart';
import 'package:recepie_app/chinaalcohol.dart';
import 'package:recepie_app/chinacarbs2.dart';
import 'package:recepie_app/chinadiabetes.dart';
import 'package:recepie_app/chinafatty2.dart';
import 'package:recepie_app/chinajunk.dart';
import 'package:recepie_app/chinaprocess2.dart';
import 'package:recepie_app/chinarice.dart';
import 'package:recepie_app/crispy%20duck.dart';
import 'package:recepie_app/croc.dart';
import 'package:recepie_app/dairychinapcos.dart';
import 'package:recepie_app/duck.dart';
import 'package:recepie_app/fridaychinagut.dart';
import 'package:recepie_app/frywon.dart';
import 'package:recepie_app/glutenchina.dart';
import 'package:recepie_app/herbal.dart';
import 'package:recepie_app/high.dart';
import 'package:recepie_app/highgichina.dart';
import 'package:recepie_app/justchina.dart';
import 'package:recepie_app/kung.dart';
import 'package:recepie_app/mondaychinagut.dart';
import 'package:recepie_app/okkkk.dart';
import 'package:recepie_app/saturdaychinagut.dart';
import 'package:recepie_app/soy.dart';
import 'package:recepie_app/tso.dart';
import 'package:recepie_app/tuesdaygutchina.dart';
import 'package:recepie_app/thursdaychinagut.dart';
import 'package:recepie_app/wednesdaychinagut.dart';
import 'package:recepie_app/young.dart';

class sugarychina extends StatefulWidget {
  const sugarychina({super.key});

  @override
  State<sugarychina> createState() => _sugarychinaState();
}

class _sugarychinaState extends State<sugarychina> {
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
            'Sugary Beverages',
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
                stream: FirebaseFirestore.instance.collection('chinaobesitysugar').snapshots(),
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
                                      builder: (_) => ChaYen()),
                                );
                              } else if (route == 'Boba Tea') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => BobaTea()),
                                );
                              } else if (route == 'Soy Milk') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => SweetenedSoyaMilk()),
                                );
                              } else if (route == 'Herbal Drink') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (_) => ChineseHerbalDrink()),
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





