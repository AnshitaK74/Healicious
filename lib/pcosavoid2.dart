// import 'package:flutter/material.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:recepie_app/deepfriedjapan.dart';
// import 'package:recepie_app/fridaypcosjapan.dart';
// import 'package:recepie_app/highgijapan.dart';
// import 'package:recepie_app/mondaypcosjapan.dart';
// import 'package:recepie_app/saturdayjapan.dart';
// import 'package:recepie_app/sodiumjapan.dart';
// import 'package:recepie_app/sugaryjapan.dart';
// import 'package:recepie_app/thursdaypcosjapan.dart';
// import 'package:recepie_app/tuesdaypcosjapan.dart';
// import 'package:recepie_app/wednesdaypcosjapan.dart';
//
// class pcosavoid2 extends StatefulWidget {
//   const pcosavoid2({super.key});
//
//   @override
//   State<pcosavoid2> createState() => _pcosavoid2State();
// }
//
// class _pcosavoid2State extends State<pcosavoid2> {
//
//   Future<void> addDF() async {
//     try {
//       final ref = FirebaseFirestore.instance.collection('food');
//
//       await ref.doc('high gi').set({
//         "image": "assets2/images2/img_17.png",
//         "name": "high gi",
//         "createdAt": FieldValue.serverTimestamp(),
//       });
//
//       await ref.doc('deep fried').set({
//         "image": "assets5/images5/weed.jpeg",
//         "name": "deep fried",
//         "createdAt": FieldValue.serverTimestamp(),
//       });
//
//       await ref.doc('sugary food').set({
//         "image": "assets5/images5/sweet.jpg",
//         "name": 'sugary food',
//         "createdAt": FieldValue.serverTimestamp(),
//       });
//
//       await ref.doc('high sodium').set({
//         "image": "assets2/images2/images-12.jpeg",
//         "name": "high sodium",
//         "createdAt": FieldValue.serverTimestamp(),
//       });
//
//       print("All food added successfully");
//     } catch (e) {
//       print("Error adding food: $e");
//     }
//   }
//
//
//
//   Future<void> addDK() async {
//     try {
//       final ref = FirebaseFirestore.instance.collection('food2');
//
//       await ref.doc('Monday').set({
//         "image": "assets13/images13/a.webp",
//         "name": "Monday",
//         "createdAt": FieldValue.serverTimestamp(),
//       });
//
//       await ref.doc('Tuesday').set({
//         "image": "assets5/images5/weed.jpeg",
//         "name": "Tuesday",
//         "createdAt": FieldValue.serverTimestamp(),
//       });
//
//       await ref.doc('Wednesday').set({
//         "image": "assets13/images13/b.jpg",
//         "name": 'Wednesday',
//         "createdAt": FieldValue.serverTimestamp(),
//       });
//
//       await ref.doc('Thursday').set({
//         "image": "assets13/images13/d.jpeg",
//         "name": "Thursday",
//         "createdAt": FieldValue.serverTimestamp(),
//       });
//
//       await ref.doc('Friday').set({
//         "image": "assets13/images13/e.jpeg",
//         "name": "Friday",
//         "createdAt": FieldValue.serverTimestamp(),
//       });
//
//       await ref.doc('Saturday').set({
//         "image": "assets13/images13/f.webp",
//         "name": "Saturday",
//         "createdAt": FieldValue.serverTimestamp(),
//       });
//
//
//
//       print("All food added successfully");
//     } catch (e) {
//       print("Error adding food: $e");
//     }
//   }
//
//
//
//   @override
//   void initState() {
//     super.initState();
//     Future.microtask(() {
//       addDF();
//       addDK(); // <-- add this
//     });
//   }
//
//
//   @override
//   Widget build(BuildContext context) {
//     final width = MediaQuery.of(context).size.width;
//     final height = MediaQuery.of(context).size.height;
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('PCOS',
//             style: TextStyle(
//                 fontSize: width * 0.07,
//                 color: Colors.green.shade800,
//                 fontWeight: FontWeight.bold)),
//       ),
//       body: SingleChildScrollView(
//         child: Column(children: [
//           Align(
//             alignment: Alignment.centerLeft,
//             child: Padding(
//               padding: EdgeInsets.only(left: width * 0.06),
//               child: Text('Food categories To Avoid',
//                   style: TextStyle(
//                       fontSize: width * 0.05,
//                       color: Colors.green.shade800)),
//             ),
//           ),
//           SizedBox(height: height * 0.015),
//           Container(
//             width: double.infinity,
//             padding: EdgeInsets.all(width * 0.025),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//               children: [
//                 buildCard('assets2/images2/img_17.png', 'High Gi', highgijapan(), width, height),
//                 buildCard('assets5/images5/weed.jpeg', 'Deep Fried Food', deepfriedjapan(), width, height),
//               ],
//             ),
//           ),
//           Container(
//             width: double.infinity,
//             padding: EdgeInsets.all(width * 0.025),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//               children: [
//                 buildCard('assets5/images5/sweet.jpg', 'Sugary Food', sugaryjapan(), width, height),
//                 buildCard('assets2/images2/images-12.jpeg', 'High Sodium', sodiumjapan(), width, height),
//               ],
//             ),
//           ),
//           SizedBox(height: height * 0.02),
//           Text('DIET PLAN',
//               style: TextStyle(
//                   fontSize: width * 0.07,
//                   color: Colors.green.shade800,
//                   fontWeight: FontWeight.bold)),
//           buildDayRow([
//             ['assets13/images13/a.webp', 'Monday', mondaypcosjapan()],
//             ['assets13/images13/b.jpg', 'Tuesday', tuesdaypcosjapan()],
//           ], width, height),
//           buildDayRow([
//             ['assets13/images13/c.webp', 'Wednesday', wednesdaypcosjapan()],
//             ['assets13/images13/d.jpeg', 'Thursday', thursdaypcosjapan()],
//           ], width, height),
//           buildDayRow([
//             ['assets13/images13/e.jpeg', 'Friday', fridaypcosjapan()],
//             ['assets13/images13/f.webp', 'Saturday', saturdayjapan()],
//           ], width, height),
//         ]),
//       ),
//     );
//   }
//
//   Widget buildCard(String imagePath, String label, Widget page, double width, double height) {
//     return Column(
//       children: [
//         GestureDetector(
//           onTap: () {
//             Navigator.push(context, MaterialPageRoute(builder: (context) => page));
//           },
//           child: Card(
//             elevation: 6,
//             shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(width * 0.025)),
//             child: ClipRRect(
//               borderRadius: BorderRadius.circular(width * 0.025),
//               child: Image.asset(
//                 imagePath,
//                 height: height * 0.28,
//                 width: width * 0.35,
//                 fit: BoxFit.cover,
//               ),
//             ),
//           ),
//         ),
//         SizedBox(height: height * 0.01),
//         Text(label,
//             style: TextStyle(
//                 color: Colors.green.shade800, fontSize: width * 0.04))
//       ],
//     );
//   }
//
//   Widget buildDayRow(List<List<dynamic>> days, double width, double height) {
//     return Padding(
//       padding: EdgeInsets.symmetric(vertical: height * 0.01),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//         children: days.map((day) {
//           return Column(
//             children: [
//               GestureDetector(
//                 onTap: () {
//                   Navigator.push(context, MaterialPageRoute(builder: (context) => day[2]));
//                 },
//                 child: Card(
//                   elevation: 6,
//                   shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(width * 0.025)),
//                   child: ClipRRect(
//                     borderRadius: BorderRadius.circular(width * 0.025),
//                     child: Image.asset(
//                       day[0],
//                       height: height * 0.28,
//                       width: width * 0.35,
//                       fit: BoxFit.cover,
//                     ),
//                   ),
//                 ),
//               ),
//               SizedBox(height: height * 0.01),
//               Text(day[1],
//                   style: TextStyle(
//                       color: Colors.green.shade800,
//                       fontSize: width * 0.04))
//             ],
//           );
//         }).toList(),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:recepie_app/carbschina.dart';
import 'package:recepie_app/chinaalcohol.dart';
import 'package:recepie_app/chinacarbs2.dart';
import 'package:recepie_app/chinadiabetes.dart';
import 'package:recepie_app/chinafatty2.dart';
import 'package:recepie_app/chinajunk.dart';
import 'package:recepie_app/chinaprocess2.dart';
import 'package:recepie_app/croc.dart';
import 'package:recepie_app/dairychinapcos.dart';
import 'package:recepie_app/deepfriedjapan.dart';
import 'package:recepie_app/fridaychinagut.dart';
import 'package:recepie_app/fridaypcosjapan.dart';
import 'package:recepie_app/glutenchina.dart';
import 'package:recepie_app/highgichina.dart';
import 'package:recepie_app/highgijapan.dart';
import 'package:recepie_app/mondaychinagut.dart';
import 'package:recepie_app/mondaypcosjapan.dart';
import 'package:recepie_app/saturdaychinagut.dart';
import 'package:recepie_app/saturdaythai.dart';
import 'package:recepie_app/sodiumjapan.dart';
import 'package:recepie_app/sugaryjapan.dart';
import 'package:recepie_app/thursdaypcosjapan.dart';
import 'package:recepie_app/tuesdaygutchina.dart';
import 'package:recepie_app/thursdaychinagut.dart';
import 'package:recepie_app/tuesdaypcosjapan.dart';
import 'package:recepie_app/wednesdaychinagut.dart';
import 'package:recepie_app/wednesdaypcosjapan.dart';

class pcosavoid2 extends StatefulWidget {
  const pcosavoid2({super.key});

  @override
  State<pcosavoid2> createState() => _pcosavoid2State();
}

class _pcosavoid2State extends State<pcosavoid2> {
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
            'PCOS',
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
                    child: Text('Food categories To Avoid',
                        style: TextStyle(
                            fontSize: subtitleFontSize,
                            color: Colors.green.shade800)),
                  )),

              StreamBuilder<QuerySnapshot>(
                stream: FirebaseFirestore.instance.collection('japanpcos').snapshots(),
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

                              if (route == 'High GI') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => highgijapan()),
                                );
                              } else if (route == 'Deep Fried Food') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => deepfriedjapan()),
                                );
                              } else if (route == 'Sugary Food') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => sugaryjapan1()),
                                );
                              } else if (route == 'High Sodium') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (_) => sodiumjapan()),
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

              SizedBox(height: verticalPadding * 2),

              // SECTION 2: WEEKLY DIET PLAN (MONDAY - SATURDAY)
              Align(
                alignment: Alignment.centerLeft,
                child: Padding(
                  padding: EdgeInsets.only(left: horizontalPadding),
                  child: Text(
                    'Weekly Diet Plan',
                    style: TextStyle(
                      fontSize: subtitleFontSize,
                      color: Colors.green.shade800,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              StreamBuilder<QuerySnapshot>(
                stream: FirebaseFirestore.instance.collection('japanpcosdietplan').orderBy('index').snapshots(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                    return const Center(child: Text("No diet plan data found"));
                  }

                  final dietData = snapshot.data!.docs;

                  return GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    padding: EdgeInsets.all(horizontalPadding),
                    itemCount: dietData.length,
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 10,
                      mainAxisSpacing: 20,
                      childAspectRatio: 0.62,
                    ),
                    itemBuilder: (context, index) {
                      final item = dietData[index];

                      return Column(
                        children: [
                          GestureDetector(
                            onTap: () {
                              final route = item['route'];

                              if (route == 'Monday') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => const mondaypcosjapan()),
                                );
                              } else if (route == 'Tuesday') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => const tuesdaypcosjapan()),
                                );
                              } else if (route == 'Wednesday') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => const wednesdaypcosjapan()),
                                );
                              } else if (route == 'Thursday') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => const thursdaypcosjapan()),
                                );
                              } else if (route == 'Friday') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => const fridaypcosjapan()),
                                );
                              } else if (route == 'Saturday') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => const saturdaypcosjapan()),
                                );
                              }
                            },
                            child: Card(
                              elevation: 6,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(cardRadius),
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(cardRadius),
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
                              fontSize: textFontSize,
                              color: Colors.green.shade800,
                            ),
                          ),
                        ],
                      );
                    },
                  );
                },
              ),

              SizedBox(height: verticalPadding * 2),


            ]
            )
        )
    );
  }
}



