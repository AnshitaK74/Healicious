// import 'package:flutter/material.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:recepie_app/deepfriedthai.dart';
// import 'package:recepie_app/fridaythai.dart';
// import 'package:recepie_app/highgithai.dart';
// import 'package:recepie_app/mondaythai.dart';
// import 'package:recepie_app/saturdaypcosthai.dart';
// import 'package:recepie_app/sodiumthai.dart';
// import 'package:recepie_app/sugarythai.dart';
// import 'package:recepie_app/thursdaypcosthai.dart';
// import 'package:recepie_app/tuesdaythai.dart';
// import 'package:recepie_app/wednesdaypcosthai.dart';
//
// class thaiavoid extends StatefulWidget {
//   const thaiavoid({super.key});
//
//   @override
//   State<thaiavoid> createState() => _thaiavoidState();
// }
//
// class _thaiavoidState extends State<thaiavoid> {
//
//   Future<void> addthaipcos() async {
//     try {
//       final ref = FirebaseFirestore.instance.collection('thaipcos');
//
//       await ref.doc('high gi').set({
//         "image": "assets2/images2/img_17.png",
//         "name": "hih gi",
//         "createdAt": FieldValue.serverTimestamp(),
//       });
//
//       await ref.doc('deep fried food').set({
//         "image": "assets5/images5/weed.jpeg",
//         "name": "deep fried food",
//         "createdAt": FieldValue.serverTimestamp(),
//       });
//
//       await ref.doc('sugary food').set({
//         "image": "assets5/images5/sweet.jpg",
//         "name": 'sugary food',
//         "createdAt": FieldValue.serverTimestamp(),
//       });
//
//       await ref.doc('high sodium food').set({
//         "image": "assets2/images2/images-12.jpeg",
//         "name": "high sodium food",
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
//   Future<void> addthaipcos2() async {
//     try {
//       final ref = FirebaseFirestore.instance.collection('thaipcos2');
//
//       await ref.doc('Monday').set({
//         "image": "assets4/img4/dal.jpg",
//         "name": "Monday",
//         "createdAt": FieldValue.serverTimestamp(),
//       });
//
//       await ref.doc('Tuesday').set({
//         "image": "assets20/images20/a.jpeg",
//         "name": "Tuesday",
//         "createdAt": FieldValue.serverTimestamp(),
//       });
//
//       await ref.doc('Wednesday').set({
//         "image": "assets20/images20/b.jpeg",
//         "name": 'Wednesday',
//         "createdAt": FieldValue.serverTimestamp(),
//       });
//
//       await ref.doc('Thursday').set({
//         "image": "assets20/images20/c.jpeg",
//         "name": "Thursday",
//         "createdAt": FieldValue.serverTimestamp(),
//       });
//
//       await ref.doc('Friday').set({
//         "image": "assets4/img4/ppm.jpeg",
//         "name": "Friday",
//         "createdAt": FieldValue.serverTimestamp(),
//       });
//
//       await ref.doc('Saturday').set({
//         "image": "assets20/images20/e.jpeg",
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
//       addthaipcos();
//       addthaipcos2(); // <-- add this
//     });
//   }
//   @override
//   Widget build(BuildContext context) {
//     final screenWidth = MediaQuery.of(context).size.width;
//     final screenHeight = MediaQuery.of(context).size.height;
//
//     // Responsive values
//     final imageHeight = screenHeight * 0.25;
//     final imageWidth = screenWidth * 0.35;
//     final horizontalPadding = screenWidth * 0.06;
//     final verticalPadding = screenHeight * 0.015;
//     final titleFontSize = screenWidth * 0.07;
//     final subtitleFontSize = screenWidth * 0.05;
//     final textFontSize = screenWidth * 0.045;
//     final borderRadius = screenWidth * 0.025;
//
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(
//           'PCOS',
//           style: TextStyle(
//             fontSize: titleFontSize,
//             color: Colors.green.shade800,
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//       ),
//       body: SingleChildScrollView(
//         child: Column(
//           children: [
//             Align(
//               alignment: Alignment.centerLeft,
//               child: Padding(
//                 padding:
//                 EdgeInsets.only(left: horizontalPadding, top: verticalPadding),
//                 child: Text(
//                   'Food categories To Avoid',
//                   style: TextStyle(
//                     fontSize: subtitleFontSize,
//                     color: Colors.green.shade800,
//                   ),
//                 ),
//               ),
//             ),
//             Container(
//               width: double.infinity,
//               padding: EdgeInsets.all(horizontalPadding),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                 children: [
//                   Column(
//                     children: [
//                       GestureDetector(
//                         onTap: () {
//                           Navigator.push(context,
//                               MaterialPageRoute(builder: (context) => highgithai()));
//                         },
//                         child: Card(
//                           elevation: 6,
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
//                       Text('High Gi',
//                           style: TextStyle(
//                               fontSize: textFontSize,
//                               color: Colors.green.shade800))
//                     ],
//                   ),
//                   Column(
//                     children: [
//                       GestureDetector(
//                         onTap: () {
//                           Navigator.push(context,
//                               MaterialPageRoute(builder: (context) => deepfriedthai()));
//                         },
//                         child: Card(
//                           elevation: 6,
//                           shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(borderRadius)),
//                           child: ClipRRect(
//                             borderRadius: BorderRadius.circular(borderRadius),
//                             child: Image.asset(
//                               'assets5/images5/weed.jpeg',
//                               height: imageHeight,
//                               width: imageWidth,
//                               fit: BoxFit.cover,
//                             ),
//                           ),
//                         ),
//                       ),
//                       Text('Deep Fried Food',
//                           style: TextStyle(
//                               fontSize: textFontSize,
//                               color: Colors.green.shade800))
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//             Container(
//               width: double.infinity,
//               padding: EdgeInsets.all(horizontalPadding),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                 children: [
//                   Column(
//                     children: [
//                       GestureDetector(
//                         onTap: () {
//                           Navigator.push(context,
//                               MaterialPageRoute(builder: (context) => sugarythai()));
//                         },
//                         child: Card(
//                           elevation: 6,
//                           shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(borderRadius)),
//                           child: ClipRRect(
//                             borderRadius: BorderRadius.circular(borderRadius),
//                             child: Image.asset(
//                               'assets5/images5/sweet.jpg',
//                               height: imageHeight,
//                               width: imageWidth,
//                               fit: BoxFit.cover,
//                             ),
//                           ),
//                         ),
//                       ),
//                       Text('Sugary Food',
//                           style: TextStyle(
//                               fontSize: textFontSize,
//                               color: Colors.green.shade800))
//                     ],
//                   ),
//                   Column(
//                     children: [
//                       GestureDetector(
//                         onTap: () {
//                           Navigator.push(context,
//                               MaterialPageRoute(builder: (context) => sodiumthai()));
//                         },
//                         child: Card(
//                           elevation: 6,
//                           shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(borderRadius)),
//                           child: ClipRRect(
//                             borderRadius: BorderRadius.circular(borderRadius),
//                             child: Image.asset(
//                               'assets2/images2/images-12.jpeg',
//                               height: imageHeight,
//                               width: imageWidth,
//                               fit: BoxFit.cover,
//                             ),
//                           ),
//                         ),
//                       ),
//                       Text('High Sodium  Food',
//                           style: TextStyle(
//                               fontSize: textFontSize,
//                               color: Colors.green.shade800))
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//             Column(
//               children: [
//                 Text(
//                   'DIET PLAN',
//                   style: TextStyle(
//                     fontSize: titleFontSize,
//                     color: Colors.green.shade800,
//                     fontWeight: FontWeight.bold,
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
//                               Navigator.push(context,
//                                   MaterialPageRoute(builder: (context) => mondaypcosthai()));
//                             },
//                             child: Card(
//                               elevation: 4,
//                               shape: RoundedRectangleBorder(
//                                   borderRadius: BorderRadius.circular(borderRadius)),
//                               child: ClipRRect(
//                                 borderRadius: BorderRadius.circular(borderRadius),
//                                 child: Image.asset(
//                                   'assets20/images20/g.jpeg',
//                                   height: imageHeight,
//                                   width: imageWidth,
//                                   fit: BoxFit.cover,
//                                 ),
//                               ),
//                             ),
//                           ),
//                           Text('Monday',
//                               style: TextStyle(
//                                   fontSize: textFontSize,
//                                   color: Colors.green.shade800)),
//                         ],
//                       ),
//                       Column(
//                         children: [
//                           GestureDetector(
//                             onTap: () {
//                               Navigator.push(context,
//                                   MaterialPageRoute(builder: (context) => tuesdaypcosthai()));
//                             },
//                             child: Card(
//                               elevation: 4,
//                               shape: RoundedRectangleBorder(
//                                   borderRadius: BorderRadius.circular(borderRadius)),
//                               child: ClipRRect(
//                                 borderRadius: BorderRadius.circular(borderRadius),
//                                 child: Image.asset(
//                                   'assets20/images20/a.jpeg',
//                                   height: imageHeight,
//                                   width: imageWidth,
//                                   fit: BoxFit.cover,
//                                 ),
//                               ),
//                             ),
//                           ),
//                           Text('Tuesday',
//                               style: TextStyle(
//                                   fontSize: textFontSize,
//                                   color: Colors.green.shade800)),
//                         ],
//                       ),
//                     ],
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
//                                       builder: (context) => WednesdayPCOSThai()));
//                             },
//                             child: Card(
//                               elevation: 4,
//                               shape: RoundedRectangleBorder(
//                                   borderRadius: BorderRadius.circular(borderRadius)),
//                               child: ClipRRect(
//                                 borderRadius: BorderRadius.circular(borderRadius),
//                                 child: Image.asset(
//                                   'assets20/images20/b.jpeg',
//                                   height: imageHeight,
//                                   width: imageWidth,
//                                   fit: BoxFit.cover,
//                                 ),
//                               ),
//                             ),
//                           ),
//                           Text('wednesday',
//                               style: TextStyle(
//                                   fontSize: textFontSize,
//                                   color: Colors.green.shade800)),
//                         ],
//                       ),
//                       Column(
//                         children: [
//                           GestureDetector(
//                             onTap: () {
//                               Navigator.push(
//                                   context,
//                                   MaterialPageRoute(
//                                       builder: (context) => FridayPCOSThai()));
//                             },
//                             child: Card(
//                               elevation: 4,
//                               shape: RoundedRectangleBorder(
//                                   borderRadius: BorderRadius.circular(borderRadius)),
//                               child: ClipRRect(
//                                 borderRadius: BorderRadius.circular(borderRadius),
//                                 child: Image.asset(
//                                   'assets20/images20/c.jpeg',
//                                   height: imageHeight,
//                                   width: imageWidth,
//                                   fit: BoxFit.cover,
//                                 ),
//                               ),
//                             ),
//                           ),
//                           Text('Thursday',
//                               style: TextStyle(
//                                   fontSize: textFontSize,
//                                   color: Colors.green.shade800)),
//                         ],
//                       ),
//                     ],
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
//                                       builder: (context) => fridaypcosthai()));
//                             },
//                             child: Card(
//                               elevation: 4,
//                               shape: RoundedRectangleBorder(
//                                   borderRadius: BorderRadius.circular(borderRadius)),
//                               child: ClipRRect(
//                                 borderRadius: BorderRadius.circular(borderRadius),
//                                 child: Image.asset(
//                                   'assets20/images20/d.jpeg',
//                                   height: imageHeight,
//                                   width: imageWidth,
//                                   fit: BoxFit.cover,
//                                 ),
//                               ),
//                             ),
//                           ),
//                           Text('Friday',
//                               style: TextStyle(
//                                   fontSize: textFontSize,
//                                   color: Colors.green.shade800)),
//                         ],
//                       ),
//                       Column(
//                         children: [
//                           GestureDetector(
//                             onTap: () {
//                               Navigator.push(
//                                   context,
//                                   MaterialPageRoute(
//                                       builder: (context) => SaturdayPCOSThai()));
//                             },
//                             child: Card(
//                               elevation: 4,
//                               shape: RoundedRectangleBorder(
//                                   borderRadius: BorderRadius.circular(borderRadius)),
//                               child: ClipRRect(
//                                 borderRadius: BorderRadius.circular(borderRadius),
//                                 child: Image.asset(
//                                   'assets20/images20/e.jpeg',
//                                   height: imageHeight,
//                                   width: imageWidth,
//                                   fit: BoxFit.cover,
//                                 ),
//                               ),
//                             ),
//                           ),
//                           Text('Saturday',
//                               style: TextStyle(
//                                   fontSize: textFontSize,
//                                   color: Colors.green.shade800)),
//                         ],
//                       ),
//                     ],
//                   ),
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
import 'package:recepie_app/fridaythai.dart';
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
import 'package:recepie_app/mondaychinagut.dart';
import 'package:recepie_app/mondaythai.dart';
import 'package:recepie_app/processed.dart';
import 'package:recepie_app/saturdaychinagut.dart';
import 'package:recepie_app/saturdaypcosthai.dart';
import 'package:recepie_app/sodiumjapan.dart';
import 'package:recepie_app/sodiumthai.dart';
import 'package:recepie_app/sugaryfood.dart';
import 'package:recepie_app/sugaryjapan.dart';
import 'package:recepie_app/sugarythai.dart';
import 'package:recepie_app/thursdaypcosthai.dart';
import 'package:recepie_app/tuesdaygutchina.dart';
import 'package:recepie_app/thursdaychinagut.dart';
import 'package:recepie_app/tuesdaythai.dart';
import 'package:recepie_app/wednesdaychinagut.dart';
import 'package:recepie_app/wednesdaypcosthai.dart';

class thaiavoid extends StatefulWidget {
  const thaiavoid({super.key});

  @override
  State<thaiavoid> createState() => _thaiavoidState();
}

class _thaiavoidState extends State<thaiavoid> {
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
                stream: FirebaseFirestore.instance.collection('thaipcosfood').snapshots(),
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
                                      builder: (_) => highgithai()),
                                );
                              } else if (route == 'Fried Food') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => deepfriedthai()),
                                );
                              } else if (route == 'Sugary Food') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => sugarythai()),
                                );
                              } else if (route == 'High Sodium Food') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (_) => sodiumthai()),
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
                stream: FirebaseFirestore.instance.collection('thaipcosdietplan').orderBy('index').snapshots(),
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
                                      builder: (_) => const mondaypcosthai()),
                                );
                              } else if (route == 'Tuesday') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => const tuesdaypcosthai()),
                                );
                              } else if (route == 'Wednesday') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => const WednesdayPCOSThai()),
                                );
                              } else if (route == 'Thursday') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => const FridayPCOSThai()),
                                );
                              } else if (route == 'Friday') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => const fridaypcosthai() ),
                                );
                              } else if (route == 'Saturday') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => const SaturdayPCOSThai()),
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




