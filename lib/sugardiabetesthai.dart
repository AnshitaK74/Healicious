// import 'package:flutter/material.dart';
// import 'package:recepie_app/icetea.dart';
// import 'package:recepie_app/kanom2.dart';
// import 'package:recepie_app/kluaytod2.dart';
// import 'package:recepie_app/lod.dart';
// import 'package:recepie_app/mango2.dart';
// import 'package:recepie_app/milktea.dart';
// import 'package:recepie_app/niew.dart';
// import 'package:recepie_app/padsa.dart';
//
// class thaidiabetes1111 extends StatefulWidget {
//   const thaidiabetes1111({super.key});
//
//   @override
//   State<thaidiabetes1111> createState() => _thaidiabetes1111State();
// }
//
// class _thaidiabetes1111State extends State<thaidiabetes1111> {
//   @override
//   Widget build(BuildContext context) {
//     final screenWidth = MediaQuery.of(context).size.width;
//     final screenHeight = MediaQuery.of(context).size.height;
//
//     return Scaffold(
//         appBar: AppBar(
//           title: Text(
//             'Sugary Food',
//             style: TextStyle(
//               fontSize: screenWidth * 0.08,
//               fontWeight: FontWeight.bold,
//               color: Colors.green.shade800,
//             ),
//           ),
//         ),
//         body: SingleChildScrollView(
//             child: Column(
//               children: [
//                 Padding(
//                   padding: EdgeInsets.symmetric(
//                     horizontal: screenWidth * 0.05,
//                     vertical: screenHeight * 0.02,
//                   ),
//                   child: Align(
//                     alignment: Alignment.centerLeft,
//                     child: Text(
//                       'Sweets or Drinks To Avoid',
//                       style: TextStyle(
//                         fontSize: screenWidth * 0.05,
//                         color: Colors.green.shade800,
//                       ),
//                     ),
//                   ),
//                 ),
//                 Container(
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                     children: [
//                       Column(
//                         children: [
//                           GestureDetector(
//                             onTap: () {
//                               Navigator.push(
//                                   context,
//                                   MaterialPageRoute(
//                                       builder: (context) => ThaiIcedTea()));
//                             },
//                             child: Card(
//                               elevation: 4,
//                               shape: RoundedRectangleBorder(
//                                   borderRadius: BorderRadius.circular(10)),
//                               child: ClipRRect(
//                                 borderRadius: BorderRadius.circular(10),
//                                 child: Image.asset(
//                                   'assets20/images20/21.jpeg',
//                                   height: screenHeight * 0.25,
//                                   width: screenWidth * 0.4,
//                                   fit: BoxFit.cover,
//                                 ),
//                               ),
//                             ),
//                           ),
//                           SizedBox(height: screenHeight * 0.01),
//                           Text(
//                             'Thai Iced Tea',
//                             style: TextStyle(
//                               fontSize: screenWidth * 0.04,
//                               color: Colors.green.shade800,
//                             ),
//                           ),
//                         ],
//                       ),
//                       Column(
//                         children: [
//                           GestureDetector(
//                             onTap: () {
//                               Navigator.push(
//                                   context,
//                                   MaterialPageRoute(
//                                       builder: (context) => MangoStickyRic1e()));
//                             },
//                             child: Card(
//                               elevation: 4,
//                               shape: RoundedRectangleBorder(
//                                   borderRadius: BorderRadius.circular(10)),
//                               child: ClipRRect(
//                                 borderRadius: BorderRadius.circular(10),
//                                 child: Image.asset(
//                                   'assets20/images20/76.jpeg',
//                                   height: screenHeight * 0.25,
//                                   width: screenWidth * 0.4,
//                                   fit: BoxFit.cover,
//                                 ),
//                               ),
//                             ),
//                           ),
//                           SizedBox(height: screenHeight * 0.01),
//                           Text(
//                             'Mango Sticky Rice',
//                             style: TextStyle(
//                               fontSize: screenWidth * 0.04,
//                               color: Colors.green.shade800,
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
//                               Navigator.push(
//                                   context,
//                                   MaterialPageRoute(
//                                       builder: (context) => LodChongDessert()));
//                             },
//                             child: Card(
//                               elevation: 4,
//                               shape: RoundedRectangleBorder(
//                                   borderRadius: BorderRadius.circular(10)),
//                               child: ClipRRect(
//                                 borderRadius: BorderRadius.circular(10),
//                                 child: Image.asset(
//                                   'assets20/images20/lod.jpeg',
//                                   height: screenHeight * 0.25,
//                                   width: screenWidth * 0.4,
//                                   fit: BoxFit.cover,
//                                 ),
//                               ),
//                             ),
//                           ),
//                           SizedBox(height: screenHeight * 0.01),
//                           Text(
//                             'Lod Chong Dessert',
//                             style: TextStyle(
//                               fontSize: screenWidth * 0.04,
//                               color: Colors.green.shade800,
//                             ),
//                           ),
//                         ],
//                       ),
//                       Column(
//                         children: [
//                           GestureDetector(
//                             onTap: () {
//                               Navigator.push(
//                                   context,
//                                   MaterialPageRoute(
//                                       builder: (context) => ThaiSweetMilkTea()));
//                             },
//                             child: Card(
//                               elevation: 4,
//                               shape: RoundedRectangleBorder(
//                                   borderRadius: BorderRadius.circular(10)),
//                               child: ClipRRect(
//                                 borderRadius: BorderRadius.circular(10),
//                                 child: Image.asset(
//                                   'assets20/images20/img_2.png',
//                                   height: screenHeight * 0.25,
//                                   width: screenWidth * 0.4,
//                                   fit: BoxFit.cover,
//                                 ),
//                               ),
//                             ),
//                           ),
//                           SizedBox(height: screenHeight * 0.01),
//                           Text(
//                             'Thai Sweet Milk Tea',
//                             style: TextStyle(
//                               fontSize: screenWidth * 0.04,
//                               color: Colors.green.shade800,
//                             ),
//                           ),
//                         ],
//                       )
//                     ],
//                   ),
//                 ),
//               ],
//             )));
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
import 'package:recepie_app/icetea.dart';
import 'package:recepie_app/indianartificial.dart';
import 'package:recepie_app/indiandiabetesdrink.dart';
import 'package:recepie_app/indianfried2.dart';
import 'package:recepie_app/junkfoodpcos3.dart';
import 'package:recepie_app/laokhao.dart';
import 'package:recepie_app/lod.dart';
import 'package:recepie_app/mango2.dart';
import 'package:recepie_app/mekhong2.dart';
import 'package:recepie_app/milktea.dart';
import 'package:recepie_app/mondaychinagut.dart';
import 'package:recepie_app/processed.dart';
import 'package:recepie_app/saturdaychinagut.dart';
import 'package:recepie_app/sodiumjapan.dart';
import 'package:recepie_app/sodiumthai.dart';
import 'package:recepie_app/sugaryfood.dart';
import 'package:recepie_app/sugaryjapan.dart';
import 'package:recepie_app/sugarythai.dart';
import 'package:recepie_app/thaibeer.dart';
import 'package:recepie_app/tuesdaygutchina.dart';
import 'package:recepie_app/thursdaychinagut.dart';
import 'package:recepie_app/wednesdaychinagut.dart';
import 'package:recepie_app/yadong.dart';

class thaidiabetes1111 extends StatefulWidget {
  const thaidiabetes1111({super.key});

  @override
  State<thaidiabetes1111> createState() => _thaidiabetes1111State();
}

class _thaidiabetes1111State extends State<thaidiabetes1111> {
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
            'Sugary Food',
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
                stream: FirebaseFirestore.instance.collection('thaidiabetessugaryfood').snapshots(),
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

                              if (route == 'Iced Tea') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => ThaiIcedTea()),
                                );
                              } else if (route == 'Sticky Rice') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => MangoStickyRic1e()),
                                );
                              } else if (route == 'Lod Chong') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => LodChongDessert()),
                                );
                              } else if (route == 'Sweet Milk Tea') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (_) => ThaiSweetMilkTea()),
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





