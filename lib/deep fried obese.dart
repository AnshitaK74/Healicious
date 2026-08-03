// import 'package:flutter/material.dart';
// import 'package:recepie_app/Karaage.dart';
// import 'package:recepie_app/k.dart';
// import 'package:recepie_app/karageobese.dart';
// import 'package:recepie_app/karokke.dart';
// import 'package:recepie_app/tofu.dart';
// import 'package:recepie_app/tofuobese.dart';
// import 'package:recepie_app/tonkatsu.dart';
// import 'package:recepie_app/tonkatsujapan.dart';
//
// class deepfriedjapan1 extends StatefulWidget {
//   const deepfriedjapan1({super.key});
//
//   @override
//   State<deepfriedjapan1> createState() => _deepfriedjapan1State();
// }
//
// class _deepfriedjapan1State extends State<deepfriedjapan1> {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//
//         appBar: AppBar(
//           title: Text('Deep Fried Food', style: TextStyle(
//               fontSize: 32,
//               fontWeight: FontWeight.bold,
//               color: Colors.green.shade800
//           ),),
//         ),
//
//         body: SingleChildScrollView(
//
//             child: Column(
//
//               children: [
//                 Padding(
//                   padding: EdgeInsets.all(20),
//
//                   child: Align(
//                     alignment: Alignment.centerLeft,
//
//                     child: Text('Food To Avoid', style: TextStyle(
//                         fontSize: 20, color: Colors.green.shade800),),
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
//                               Navigator.push(context, MaterialPageRoute(
//                                   builder: (context) => tonkatsu1()));
//                             },
//
//                             child: Card(
//                               elevation: 4,
//                               shape: RoundedRectangleBorder(
//                                   borderRadius: BorderRadius.circular(10)
//                               ),
//                               child: ClipRRect(
//                                 borderRadius: BorderRadius.circular(10),
//                                 child: Image.asset(
//                                   'assets5/images5/tonkatsu.jpg', height: 200,
//                                   width: 150,
//                                   fit: BoxFit.cover,),
//                               ),
//                             ),
//                           ),
//                           Text('Tonkatsu ',style: TextStyle(color: Colors.green.shade800)),
//                         ],
//                       ),
//                       Column(
//                         children: [
//                           GestureDetector(
//                             onTap: () {
//                               Navigator.push(context, MaterialPageRoute(
//                                   builder: (context) =>karaageo()));
//                             },
//
//                             child: Card(
//                               elevation: 4,
//                               shape: RoundedRectangleBorder(
//                                   borderRadius: BorderRadius.circular(10)
//                               ),
//                               child: ClipRRect(
//                                 borderRadius: BorderRadius.circular(10),
//                                 child: Image.asset(
//                                   'assets5/images5/karage.jpg', height: 200,
//                                   width: 150,
//                                   fit: BoxFit.cover,),
//                               ),
//                             ),
//                           ),
//                           Text('Karaage ',style: TextStyle(color: Colors.green.shade800)),
//                         ],
//                       )
//                     ],
//                   ),
//                 ),
//                 SizedBox(height: 20,),
//                 Container(
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                     children: [
//                       Column(
//                         children: [
//                           GestureDetector(
//                             onTap: () {
//                               Navigator.push(context, MaterialPageRoute(
//                                   builder: (context) =>agadeshitofu1()));
//                             },
//
//                             child: Card(
//                               elevation: 4,
//                               shape: RoundedRectangleBorder(
//                                   borderRadius: BorderRadius.circular(10)
//                               ),
//                               child: ClipRRect(
//                                 borderRadius: BorderRadius.circular(10),
//                                 child: Image.asset(
//                                   'assets5/images5/tofu.jpeg', height: 200,
//                                   width: 150,
//                                   fit: BoxFit.cover,),
//                               ),
//                             ),
//                           ),
//                           Text('Agedashi Tofu',style: TextStyle(color: Colors.green.shade800)),
//                         ],
//                       ),
//                       Column(
//                         children: [
//                           GestureDetector(
//                             onTap: () {
//                               Navigator.push(context, MaterialPageRoute(
//                                   builder: (context) => karokke1()));
//                             },
//
//                             child: Card(
//                               elevation: 4,
//                               shape: RoundedRectangleBorder(
//                                   borderRadius: BorderRadius.circular(10)
//                               ),
//                               child: ClipRRect(
//                                 borderRadius: BorderRadius.circular(10),
//                                 child: Image.asset(
//                                   'assets5/images5/k.jpeg', height: 200,
//                                   width: 150,
//                                   fit: BoxFit.cover,),
//                               ),
//                             ),
//                           ),
//                           Text(' Korokke ',style: TextStyle(color: Colors.green.shade800)),
//                         ],
//                       )
//                     ],
//                   ),
//                 ),
//
//
//               ],
//             )
//         )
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
import 'package:recepie_app/karageobese.dart';
import 'package:recepie_app/karokke.dart';
import 'package:recepie_app/korokke.dart';
import 'package:recepie_app/kung.dart';
import 'package:recepie_app/mondaychinagut.dart';
import 'package:recepie_app/okkkk.dart';
import 'package:recepie_app/ramen.dart';
import 'package:recepie_app/saturdaychinagut.dart';
import 'package:recepie_app/sauce.dart';
import 'package:recepie_app/tempura.dart';
import 'package:recepie_app/tofu.dart';
import 'package:recepie_app/tofuobese.dart';
import 'package:recepie_app/tonkatsu.dart';
import 'package:recepie_app/tonkatsujapan.dart';
import 'package:recepie_app/tso.dart';
import 'package:recepie_app/tuesdaygutchina.dart';
import 'package:recepie_app/thursdaychinagut.dart';
import 'package:recepie_app/wednesdaychinagut.dart';
import 'package:recepie_app/young.dart';

class deepfriedjapan1 extends StatefulWidget {
  const deepfriedjapan1({super.key});

  @override
  State<deepfriedjapan1> createState() => _deepfriedjapan1State();
}

class _deepfriedjapan1State extends State<deepfriedjapan1> {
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
                                      builder: (_) => tonkatsu1()),
                                );
                              } else if (route == 'Karage') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => karaageo()),
                                );
                              } else if (route == 'Agadashi Tofu') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => agadeshitofu1()),
                                );
                              } else if (route == 'Korokke') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (_) => karokke1()),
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







