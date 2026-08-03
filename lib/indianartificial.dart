import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:recepie_app/Acesulfame%20K.dart';
import 'package:recepie_app/indiaaspartame.dart';
import 'package:recepie_app/limca.dart';
import 'package:recepie_app/maaza.dart';
import 'package:recepie_app/sprite.dart';
import 'package:recepie_app/sucralose11.dart';
import 'package:recepie_app/sweet21.dart';
import 'package:recepie_app/thumpsup.dart';

class indianartificial extends StatefulWidget {
  const indianartificial({super.key});

  @override
  State<indianartificial> createState() => _indianartificialState();
}

class _indianartificialState extends State<indianartificial> {
  // Future<void> addIndiandiabetesA() async {
  //   try {
  //     final ref = FirebaseFirestore.instance.collection('indiadiabeteartificial');
  //
  //     await ref.doc('Aspartame').set({
  //       "image": "assets20/images20/sweet4.jpeg",
  //       "name": "Aspartame",
  //       "createdAt": FieldValue.serverTimestamp(),
  //     });
  //
  //     await ref.doc('sucralose').set({
  //       "image": "assets20/images20/sweet3.jpeg",
  //       "name": "sucralose",
  //       "createdAt": FieldValue.serverTimestamp(),
  //     });
  //
  //     await ref.doc('saccharin').set({
  //       "image": "assets20/images20/sweet2.jpeg",
  //       "name": 'saccharin',
  //       "createdAt": FieldValue.serverTimestamp(),
  //     });
  //
  //     await ref.doc('Acesulfame K').set({
  //       "image": "assets20/images20/sweet1.jpeg",
  //       "name": "Acesulfame K",
  //       "createdAt": FieldValue.serverTimestamp(),
  //     });
  //
  //     print("All food added successfully");
  //   } catch (e) {
  //     print("Error adding food: $e");
  //   }
  // }
  //

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Artificial Sweetner',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: Colors.green.shade800,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.all(20),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Sweetners To Avoid',
                  style: TextStyle(fontSize: 20, color: Colors.green.shade800),
                ),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Column(
                  children: [
                    GestureDetector(
                      onTap: () {
                        Navigator.push(context,
                            MaterialPageRoute(builder: (context) => AspartameInfo1()));
                      },
                      child: Card(
                        elevation: 4,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: Image.asset(
                            'assets20/images20/sweet4.jpeg',
                            height: 200,
                            width: 150,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ),
                    Text('Aspartame', style: TextStyle(color: Colors.green.shade800)),
                  ],
                ),
                Column(
                  children: [
                    GestureDetector(
                      onTap: () {
                        Navigator.push(context,
                            MaterialPageRoute(builder: (context) => SucraloseInfo111()));
                      },
                      child: Card(
                        elevation: 4,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: Image.asset(
                            'assets20/images20/sweet3.jpeg',
                            height: 200,
                            width: 150,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ),
                    Text('Sucralose', style: TextStyle(color: Colors.green.shade800)),
                  ],
                ),
              ],
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Column(
                  children: [
                    GestureDetector(
                      onTap: () {
                        Navigator.push(context,
                            MaterialPageRoute(builder: (context) => SaccharinInfo111()));
                      },
                      child: Card(
                        elevation: 4,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: Image.asset(
                            'assets20/images20/sweet2.jpeg',
                            height: 200,
                            width: 150,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ),
                    Text('Saccharin', style: TextStyle(color: Colors.green.shade800)),
                  ],
                ),
                Column(
                  children: [
                    GestureDetector(
                      onTap: () {
                        Navigator.push(context,
                            MaterialPageRoute(builder: (context) =>AcesulfameInfo1()));
                      },
                      child: Card(
                        elevation: 4,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: Image.asset(
                            'assets20/images20/sweet1.jpeg',
                            height: 200,
                            width: 150,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ),
                    Text('Acesulfame K', style: TextStyle(color: Colors.green.shade800)),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// import 'package:flutter/material.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:recepie_app/carbs%20second.dart';
// import 'package:recepie_app/carbs.dart';
// import 'package:recepie_app/carbschina.dart';
// import 'package:recepie_app/chinaalcohol.dart';
// import 'package:recepie_app/chinacarbs2.dart';
// import 'package:recepie_app/chinadiabetes.dart';
// import 'package:recepie_app/chinafatty2.dart';
// import 'package:recepie_app/chinajunk.dart';
// import 'package:recepie_app/chinaprocess2.dart';
// import 'package:recepie_app/croc.dart';
// import 'package:recepie_app/dairychinapcos.dart';
// import 'package:recepie_app/dairypcos.dart';
// import 'package:recepie_app/deepfriedjapan.dart';
// import 'package:recepie_app/fridaychinagut.dart';
// import 'package:recepie_app/fried%20food%20obesity.dart';
// import 'package:recepie_app/glutenchina.dart';
// import 'package:recepie_app/highgi.dart';
// import 'package:recepie_app/highgichina.dart';
// import 'package:recepie_app/highgiindia.dart';
// import 'package:recepie_app/highgijapan.dart';
// import 'package:recepie_app/indianartificial.dart';
// import 'package:recepie_app/indiandiabetesdrink.dart';
// import 'package:recepie_app/indianfried2.dart';
// import 'package:recepie_app/junkfoodpcos3.dart';
// import 'package:recepie_app/mondaychinagut.dart';
// import 'package:recepie_app/processed.dart';
// import 'package:recepie_app/saturdaychinagut.dart';
// import 'package:recepie_app/sodiumjapan.dart';
// import 'package:recepie_app/sugaryfood.dart';
// import 'package:recepie_app/sugaryjapan.dart';
// import 'package:recepie_app/tuesdaygutchina.dart';
// import 'package:recepie_app/thursdaychinagut.dart';
// import 'package:recepie_app/wednesdaychinagut.dart';
//
// class indianartificial extends StatefulWidget {
//   const indianartificial({super.key});
//
//   @override
//   State<indianartificial> createState() => _indianartificialState();
// }
//
// class _indianartificialState extends State<indianartificial> {
//   @override
//   Widget build(BuildContext context) {
//     final screenWidth = MediaQuery.of(context).size.width;
//     final screenHeight = MediaQuery.of(context).size.height;
//
//     // Responsive values (same style as ChinaDiabetes)
//     final imageHeight = screenHeight * 0.25;
//     final imageWidth = screenWidth * 0.35;
//     final cardRadius = screenWidth * 0.025;
//
//     final horizontalPadding = screenWidth * 0.06;
//     final verticalPadding = screenHeight * 0.015;
//
//     final titleFontSize = screenWidth * 0.07;
//     final subtitleFontSize = screenWidth * 0.05;
//     final textFontSize = screenWidth * 0.045;
//
//     return Scaffold(
//         appBar: AppBar(
//           title: Text(
//             'Artificial Sweetners',
//             style: TextStyle(
//                 fontSize: titleFontSize,
//                 color: Colors.green.shade800,
//                 fontWeight: FontWeight.bold),
//           ),
//         ),
//         body: SingleChildScrollView(
//             child: Column(children: [
//               SizedBox(height: verticalPadding),
//               Align(
//                   alignment: Alignment.centerLeft,
//                   child: Padding(
//                     padding: EdgeInsets.only(left: horizontalPadding),
//                     child: Text('Food To Avoid',
//                         style: TextStyle(
//                             fontSize: subtitleFontSize,
//                             color: Colors.green.shade800)),
//                   )),
//
//               StreamBuilder<QuerySnapshot>(
//                 stream: FirebaseFirestore.instance.collection('indiadiabetes').snapshots(),
//                 builder:(context,snapshot) {
//                   if (snapshot.connectionState == ConnectionState.waiting) {
//                     return const Center(child: CircularProgressIndicator());
//                   }
//
//                   if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
//                     return const Center(child: Text("No data found"));
//                   }
//
//                   final data = snapshot.data!.docs;
//
//                   return GridView.builder(
//                     shrinkWrap: true,
//                     // 🔥 important inside scroll
//                     physics: NeverScrollableScrollPhysics(),
//                     // 🔥 disable inner scroll
//                     padding: EdgeInsets.all(horizontalPadding),
//
//                     itemCount: data.length,
//
//                     gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//                       crossAxisCount: 2,
//                       crossAxisSpacing: 10,
//                       mainAxisSpacing: 20,
//                       childAspectRatio: 0.62,
//                     ),
//
//                     itemBuilder: (context, index) {
//                       final item = data[index];
//
//                       return Column(
//                         children: [
//                           GestureDetector(
//                             onTap: () {
//                               final route = item['route'];
//
//                               if (route == 'High GI') {
//                                 Navigator.push(
//                                   context,
//                                   MaterialPageRoute(
//                                       builder: (_) => highgiindia()),
//                                 );
//                               } else if (route == 'Beverages') {
//                                 Navigator.push(
//                                   context,
//                                   MaterialPageRoute(
//                                       builder: (_) => RefinedCarbsItems111()),
//                                 );
//                               } else if (route == 'Artificial Sweetners') {
//                                 Navigator.push(
//                                   context,
//                                   MaterialPageRoute(
//                                       builder: (_) => indianartificial()),
//                                 );
//                               } else if (route == 'Fried Food') {
//                                 Navigator.push(
//                                   context,
//                                   MaterialPageRoute(builder: (_) => indianfriedfoodsq()),
//                                 );
//                               }
//                             },
//
//                             child: Card(
//                               elevation: 6,
//                               shape: RoundedRectangleBorder(
//                                 borderRadius: BorderRadius.circular(
//                                     cardRadius),
//                               ),
//                               child: ClipRRect(
//                                 borderRadius: BorderRadius.circular(
//                                     cardRadius),
//                                 child: Image.asset(
//                                   item['image'],
//                                   height: imageHeight,
//                                   width: double.infinity,
//                                   fit: BoxFit.cover,
//                                 ),
//                               ),
//                             ),
//                           ),
//
//                           SizedBox(height: screenHeight * 0.01),
//
//                           Text(
//                             item['name'],
//                             style: TextStyle(
//                               fontSize: textFontSize, // 🔥 fixed
//                               color: Colors.green.shade800,
//                             ),
//                           ),
//                         ],
//                       );
//                     },
//                   );
//                 },
//               ),
//
//
//             ]
//             )
//         )
//     );
//   }
// }
//
//
//
//
