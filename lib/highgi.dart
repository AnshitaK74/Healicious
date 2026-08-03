// import 'package:flutter/material.dart';
// import 'package:recepie_app/refined%20flour%20page.dart';
// import 'package:recepie_app/samolina.dart';
// import 'package:recepie_app/soya.dart';
// import 'package:recepie_app/white rice.dart';
//
// class highgi extends StatefulWidget {
//   const highgi({super.key});
//
//   @override
//   State<highgi> createState() => _highgiState();
// }
//
// class _highgiState extends State<highgi> {
//   @override
//   Widget build(BuildContext context) {
//     final screenWidth = MediaQuery.of(context).size.width;
//     final screenHeight = MediaQuery.of(context).size.height;
//
//     final horizontalPadding = screenWidth * 0.05; // 5% padding
//     final imageHeight = screenHeight * 0.25;       // 25% height for images
//     final imageWidth = screenWidth * 0.4;          // 40% width for images
//     final borderRadius = screenWidth * 0.025;      // 2.5% radius
//     final fontSizeTitle = screenWidth * 0.08;      // 8% width
//     final fontSizeSubtitle = screenWidth * 0.05;   // 5% width
//     final fontSizeText = screenWidth * 0.035;      // 3.5% width
//     final spacingSmall = screenHeight * 0.01;      // small vertical spacing
//     final spacingMedium = screenHeight * 0.02;     // medium vertical spacing
//
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(
//           'High Gi',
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
//                                   builder: (context) => RefinedFlourPCOS()));
//                         },
//                         child: Card(
//                           elevation: 4,
//                           shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(borderRadius)),
//                           child: ClipRRect(
//                             borderRadius: BorderRadius.circular(borderRadius),
//                             child: Image.asset(
//                               'assets2/images2/img_16.png',
//                               height: imageHeight,
//                               width: imageWidth,
//                               fit: BoxFit.cover,
//                             ),
//                           ),
//                         ),
//                       ),
//                       SizedBox(height: spacingSmall),
//                       Text(
//                         'Refined Flour',
//                         style: TextStyle(
//                           color: Colors.green.shade800,
//                           fontSize: fontSizeText,
//                         ),
//                       ),
//                     ],
//                   ),
//                   Column(
//                     children: [
//                       GestureDetector(
//                         onTap: () {
//                           Navigator.push(context,
//                               MaterialPageRoute(builder: (context) => soya()));
//                         },
//                         child: Card(
//                           elevation: 4,
//                           shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(borderRadius)),
//                           child: ClipRRect(
//                             borderRadius: BorderRadius.circular(borderRadius),
//                             child: Image.asset(
//                               'assets2/images2/soya.webp',
//                               height: imageHeight,
//                               width: imageWidth,
//                               fit: BoxFit.cover,
//                             ),
//                           ),
//                         ),
//                       ),
//                       SizedBox(height: spacingSmall),
//                       Text(
//                         'Soya',
//                         style: TextStyle(
//                           color: Colors.green.shade800,
//                           fontSize: fontSizeText,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//             SizedBox(height: spacingMedium),
//             Container(
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                 children: [
//                   Column(
//                     children: [
//                       GestureDetector(
//                         onTap: () {
//                           Navigator.push(context,
//                               MaterialPageRoute(builder: (context) => samolina()));
//                         },
//                         child: Card(
//                           elevation: 4,
//                           shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(borderRadius)),
//                           child: ClipRRect(
//                             borderRadius: BorderRadius.circular(borderRadius),
//                             child: Image.asset(
//                               'assets16/images16/samolina.jpeg',
//                               height: imageHeight,
//                               width: imageWidth,
//                               fit: BoxFit.cover,
//                             ),
//                           ),
//                         ),
//                       ),
//                       SizedBox(height: spacingSmall),
//                       Text(
//                         'Samolina',
//                         style: TextStyle(
//                           color: Colors.green.shade800,
//                           fontSize: fontSizeText,
//                         ),
//                       ),
//                     ],
//                   ),
//                   Column(
//                     children: [
//                       GestureDetector(
//                         onTap: () {
//                           Navigator.push(context,
//                               MaterialPageRoute(builder: (context) => WhiteRice()));
//                         },
//                         child: Card(
//                           elevation: 4,
//                           shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(borderRadius)),
//                           child: ClipRRect(
//                             borderRadius: BorderRadius.circular(borderRadius),
//                             child: Image.asset(
//                               'assets2/images2/img_17.png',
//                               height: imageHeight,
//                               width: imageWidth,
//                               fit: BoxFit.cover,
//                             ),
//                           ),
//                         ),
//                       ),
//                       SizedBox(height: spacingSmall),
//                       Text(
//                         'White Rice',
//                         style: TextStyle(
//                           color: Colors.green.shade800,
//                           fontSize: fontSizeText,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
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
import 'package:recepie_app/Daifuku.dart';
import 'package:recepie_app/Karaage.dart';
import 'package:recepie_app/butter2.dart';
import 'package:recepie_app/carbschina.dart';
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
import 'package:recepie_app/indianpakoda.dart';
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
import 'package:recepie_app/refined%20flour%20page.dart';
import 'package:recepie_app/samolina.dart';
import 'package:recepie_app/saturdaychinagut.dart';
import 'package:recepie_app/sauce.dart';
import 'package:recepie_app/soya.dart';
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
import 'package:recepie_app/white%20rice.dart';
import 'package:recepie_app/yakitori.dart';
import 'package:recepie_app/yokan.dart';
import 'package:recepie_app/young.dart';

class highgi extends StatefulWidget {
  const highgi({super.key});

  @override
  State<highgi> createState() => _highgiState();
}

class _highgiState extends State<highgi> {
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
                    child: Text('Food To Avoid',
                        style: TextStyle(
                            fontSize: subtitleFontSize,
                            color: Colors.green.shade800)),
                  )),

              StreamBuilder<QuerySnapshot>(
                stream: FirebaseFirestore.instance.collection('indiapcoshighgi').snapshots(),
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

                              if (route == 'Refined Flour') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) =>RefinedFlourPCOS()),
                                );
                              } else if (route == 'Soya') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) =>soya()),
                                );
                              } else if (route == 'Samolina') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) =>samolina()),
                                );
                              } else if (route == 'Rice') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (_) => WhiteRice()),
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












