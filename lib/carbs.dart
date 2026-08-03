// import 'package:flutter/material.dart';
// import 'package:recepie_app/ceralsindian.dart';
// import 'package:recepie_app/indianbread.dart';
// import 'package:recepie_app/indiannoodles.dart';
// import 'package:recepie_app/indianrice.dart';
//
// class Carbs extends StatefulWidget {
//   const Carbs({super.key});
//
//   @override
//   State<Carbs> createState() => _CarbsState();
// }
//
// class _CarbsState extends State<Carbs> {
//   @override
//   Widget build(BuildContext context) {
//     // MediaQuery for screen size
//     final screenHeight = MediaQuery.of(context).size.height;
//     final screenWidth = MediaQuery.of(context).size.width;
//
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(
//           'Refined Carbs',
//           style: TextStyle(
//             fontSize: screenWidth * 0.08, // ~32 on 400 width device
//             fontWeight: FontWeight.bold,
//             color: Colors.green.shade800,
//           ),
//         ),
//       ),
//       body: Column(
//         children: [
//           Padding(
//             padding: EdgeInsets.all(screenWidth * 0.05),
//             child: Align(
//               alignment: Alignment.centerLeft,
//               child: Text(
//                 'Food To Avoid',
//                 style: TextStyle(
//                   fontSize: screenWidth * 0.05, // ~20 on 400 width device
//                   color: Colors.green.shade800,
//                 ),
//               ),
//             ),
//           ),
//           Container(
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//               children: [
//                 Column(
//                   children: [
//                     GestureDetector(
//                       onTap: () {
//                         Navigator.push(
//                             context,
//                             MaterialPageRoute(
//                                 builder: (context) => WhiteBreadPCOS1()));
//                       },
//                       child: Card(
//                         elevation: 4,
//                         shape: RoundedRectangleBorder(
//                             borderRadius:
//                             BorderRadius.circular(screenWidth * 0.025)),
//                         child: ClipRRect(
//                           borderRadius:
//                           BorderRadius.circular(screenWidth * 0.025),
//                           child: Image.asset(
//                             'assets2/images2/images-12.jpeg',
//                             height: screenHeight * 0.25,
//                             width: screenWidth * 0.38,
//                             fit: BoxFit.cover,
//                           ),
//                         ),
//                       ),
//                     ),
//                     SizedBox(height: screenHeight * 0.01),
//                     Text(
//                       'white bread',
//                       style: TextStyle(color: Colors.green.shade800),
//                     ),
//                   ],
//                 ),
//                 Column(
//                   children: [
//                     GestureDetector(
//                       onTap: () {
//                         Navigator.push(
//                             context,
//                             MaterialPageRoute(
//                                 builder: (context) => WhiteRicePCOS1()));
//                       },
//                       child: Card(
//                         elevation: 4,
//                         shape: RoundedRectangleBorder(
//                             borderRadius:
//                             BorderRadius.circular(screenWidth * 0.025)),
//                         child: ClipRRect(
//                           borderRadius:
//                           BorderRadius.circular(screenWidth * 0.025),
//                           child: Image.asset(
//                             'assets2/images2/img_6.png',
//                             height: screenHeight * 0.25,
//                             width: screenWidth * 0.38,
//                             fit: BoxFit.cover,
//                           ),
//                         ),
//                       ),
//                     ),
//                     SizedBox(height: screenHeight * 0.01),
//                     Text(
//                       'white Rice',
//                       style: TextStyle(color: Colors.green.shade800),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//           SizedBox(height: screenHeight * 0.03),
//           Container(
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//               children: [
//                 Column(
//                   children: [
//                     GestureDetector(
//                       onTap: () {
//                         Navigator.push(
//                             context,
//                             MaterialPageRoute(
//                                 builder: (context) => CerealsPCOS1()));
//                       },
//                       child: Card(
//                         elevation: 4,
//                         shape: RoundedRectangleBorder(
//                             borderRadius:
//                             BorderRadius.circular(screenWidth * 0.025)),
//                         child: ClipRRect(
//                           borderRadius:
//                           BorderRadius.circular(screenWidth * 0.025),
//                           child: Image.asset(
//                             'assets2/images2/cereals.webp',
//                             height: screenHeight * 0.25,
//                             width: screenWidth * 0.38,
//                             fit: BoxFit.cover,
//                           ),
//                         ),
//                       ),
//                     ),
//                     SizedBox(height: screenHeight * 0.01),
//                     Text(
//                       'Cereals',
//                       style: TextStyle(color: Colors.green.shade800),
//                     ),
//                   ],
//                 ),
//                 Column(
//                   children: [
//                     GestureDetector(
//                       onTap: () {
//                         Navigator.push(
//                             context,
//                             MaterialPageRoute(
//                                 builder: (context) => NoodlesPCOS1()));
//                       },
//                       child: Card(
//                         elevation: 4,
//                         shape: RoundedRectangleBorder(
//                             borderRadius:
//                             BorderRadius.circular(screenWidth * 0.025)),
//                         child: ClipRRect(
//                           borderRadius:
//                           BorderRadius.circular(screenWidth * 0.025),
//                           child: Image.asset(
//                             'assets2/images2/images-11.jpeg',
//                             height: screenHeight * 0.25,
//                             width: screenWidth * 0.38,
//                             fit: BoxFit.cover,
//                           ),
//                         ),
//                       ),
//                     ),
//                     SizedBox(height: screenHeight * 0.01),
//                     Text(
//                       'Noodles',
//                       style: TextStyle(color: Colors.green.shade800),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }


import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:recepie_app/Daifuku.dart';
import 'package:recepie_app/Karaage.dart';
import 'package:recepie_app/butter2.dart';
import 'package:recepie_app/carbschina.dart';
import 'package:recepie_app/ceralsindian.dart';
import 'package:recepie_app/cheese2.dart';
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
import 'package:recepie_app/dorayakidiabetes.dart';
import 'package:recepie_app/duck.dart';
import 'package:recepie_app/fridaychinagut.dart';
import 'package:recepie_app/friednoodles.dart';
import 'package:recepie_app/frywon.dart';
import 'package:recepie_app/fullfatmilk.dart';
import 'package:recepie_app/glutenchina.dart';
import 'package:recepie_app/high.dart';
import 'package:recepie_app/highgichina.dart';
import 'package:recepie_app/indainchaat.dart';
import 'package:recepie_app/indianbread.dart';
import 'package:recepie_app/indiannoodles.dart';
import 'package:recepie_app/indianpakoda.dart';
import 'package:recepie_app/indianrice.dart';
import 'package:recepie_app/indiansamosa.dart';
import 'package:recepie_app/japanmiso.dart';
import 'package:recepie_app/justchina.dart';
import 'package:recepie_app/karagejapan.dart';
import 'package:recepie_app/korokke.dart';
import 'package:recepie_app/kung.dart';
import 'package:recepie_app/mochi.dart';
import 'package:recepie_app/mondaychinagut.dart';
import 'package:recepie_app/okkkk.dart';
import 'package:recepie_app/okonomiyaki.dart';
import 'package:recepie_app/pockyjapan.dart';
import 'package:recepie_app/pre-packaged%20Curry%20Mix.dart';
import 'package:recepie_app/ramen.dart';
import 'package:recepie_app/saturdaychinagut.dart';
import 'package:recepie_app/sauce.dart';
import 'package:recepie_app/tempura.dart';
import 'package:recepie_app/tempura2.dart';
import 'package:recepie_app/tofu.dart';
import 'package:recepie_app/tofu101.dart';
import 'package:recepie_app/tonkatsu.dart';
import 'package:recepie_app/tonkatsu2.dart';
import 'package:recepie_app/tso.dart';
import 'package:recepie_app/tuesdaygutchina.dart';
import 'package:recepie_app/thursdaychinagut.dart';
import 'package:recepie_app/wednesdaychinagut.dart';
import 'package:recepie_app/yakitori.dart';
import 'package:recepie_app/yokan.dart';
import 'package:recepie_app/young.dart';

class Carbs extends StatefulWidget {
  const Carbs({super.key});

  @override
  State<Carbs> createState() => _CarbsState();
}

class _CarbsState extends State<Carbs> {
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
            'Maida',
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
                stream: FirebaseFirestore.instance.collection('indiapcosmaida').snapshots(),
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

                              if (route == 'White Bread') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) =>WhiteBreadPCOS1()),
                                );
                              } else if (route == 'Rice') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) =>WhiteRicePCOS1()),
                                );
                              } else if (route == 'Cereals') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) =>CerealsPCOS1()),
                                );
                              } else if (route == 'Noodles') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (_) => NoodlesPCOS1()),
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











