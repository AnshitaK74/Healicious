// import 'package:flutter/material.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:recepie_app/carbsjapan.dart';
// import 'package:recepie_app/deep%20fried%20obese.dart';
// import 'package:recepie_app/deepfriedjapan.dart';
// import 'package:recepie_app/fridayjapanobese.dart';
// import 'package:recepie_app/fried%20food%20obesity.dart';
// import 'package:recepie_app/obesejapan.dart';
// import 'package:recepie_app/processedjapan.dart';
// import 'package:recepie_app/saturdayjapanobese.dart';
// import 'package:recepie_app/sugary%20japan.dart';
// import 'package:recepie_app/thursdayjapanobese.dart';
// import 'package:recepie_app/tuesdayjapanobese.dart';
// import 'package:recepie_app/wednesdayjapanobese.dart';
//
// class obeseavoidjapan extends StatefulWidget {
//   const obeseavoidjapan({super.key});
//
//   @override
//   State<obeseavoidjapan> createState() => _obeseavoidjapanState();
// }
//
// class _obeseavoidjapanState extends State<obeseavoidjapan> {
//
//   Future<void> addDO() async {
//     try {
//       final ref = FirebaseFirestore.instance.collection('food1');
//
//       await ref.doc('Fried food').set({
//         "image": "assets13/images13/g.jpeg",
//         "name": "fried food",
//         "createdAt": FieldValue.serverTimestamp(),
//       });
//
//       await ref.doc('carbs').set({
//         "image": "assets13/images13/h.webp",
//         "name": "carbs",
//         "createdAt": FieldValue.serverTimestamp(),
//       });
//
//       await ref.doc('process').set({
//         "image": "assets13/images13/i.jpg",
//         "name": 'processed food',
//         "createdAt": FieldValue.serverTimestamp(),
//       });
//
//       await ref.doc('sugar').set({
//         "image": "assets13/images13/j.jpeg",
//         "name": "sugary food",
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
//   Future<void> addDK2() async {
//     try {
//       final ref = FirebaseFirestore.instance.collection('food2');
//
//       await ref.doc('Monday').set({
//         "image": "assets5/images5/fruit.jpeg",
//         "name": "Monday",
//         "createdAt": FieldValue.serverTimestamp(),
//       });
//
//       await ref.doc('Tuesday').set({
//         "image": "assets5/images5/selena.jpeg",
//         "name": "Tuesday",
//         "createdAt": FieldValue.serverTimestamp(),
//       });
//
//       await ref.doc('Wednesday').set({
//         "image": "assets5/images5/klin2.jpg",
//         "name": 'Wednesday',
//         "createdAt": FieldValue.serverTimestamp(),
//       });
//
//       await ref.doc('Thursday').set({
//         "image": "assets5/images5/ad.jpeg",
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
//         "image": "assets5/images5/hot.jpg",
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
//       addDO();
//       addDK2(); // <-- add this
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final width = MediaQuery.of(context).size.width;
//     final height = MediaQuery.of(context).size.height;
//
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(
//           'Obesity',
//           style: TextStyle(
//             fontSize: width * 0.07,
//             color: Colors.green.shade800,
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//       ),
//       body: SingleChildScrollView(
//         child: Column(children: [
//           Padding(
//             padding: EdgeInsets.all(width * 0.05),
//             child: Align(
//               alignment: Alignment.centerLeft,
//               child: Text(
//                 'Food categories To Avoid',
//                 style: TextStyle(
//                   fontSize: width * 0.05,
//                   color: Colors.green.shade800,
//                 ),
//               ),
//             ),
//           ),
//           Container(
//             width: double.infinity,
//             padding: EdgeInsets.all(width * 0.025),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//               children: [
//                 Column(
//                   children: [
//                     GestureDetector(
//                       onTap: () {
//                         Navigator.push(context, MaterialPageRoute(builder: (context) => deepfriedjapan1()));
//                       },
//                       child: Card(
//                         elevation: 6,
//                         shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(width * 0.025)),
//                         child: ClipRRect(
//                           borderRadius: BorderRadius.circular(width * 0.025),
//                           child: Image.asset(
//                             'assets13/images13/g.jpeg',
//                             height: height * 0.28,
//                             width: width * 0.40,
//                             fit: BoxFit.cover,
//                           ),
//                         ),
//                       ),
//                     ),
//                     SizedBox(height: height * 0.01),
//                     Text('Fried Food',
//                         style: TextStyle(
//                             color: Colors.green.shade800,
//                             fontSize: width * 0.04))
//                   ],
//                 ),
//                 Column(
//                   children: [
//                     GestureDetector(
//                       onTap: () {
//                         Navigator.push(context, MaterialPageRoute(builder: (context) => carbsjapan()));
//                       },
//                       child: Card(
//                         elevation: 6,
//                         shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(width * 0.025)),
//                         child: ClipRRect(
//                           borderRadius: BorderRadius.circular(width * 0.025),
//                           child: Image.asset(
//                             'assets13/images13/h.webp',
//                             height: height * 0.28,
//                             width: width * 0.35,
//                             fit: BoxFit.cover,
//                           ),
//                         ),
//                       ),
//                     ),
//                     SizedBox(height: height * 0.01),
//                     Text('Carbs',
//                         style: TextStyle(
//                             color: Colors.green.shade800,
//                             fontSize: width * 0.04))
//                   ],
//                 ),
//               ],
//             ),
//           ),
//           Container(
//             width: double.infinity,
//             padding: EdgeInsets.all(width * 0.025),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//               children: [
//                 Column(
//                   children: [
//                     GestureDetector(
//                       onTap: () {
//                         Navigator.push(context, MaterialPageRoute(builder: (context) => processedjapan()));
//                       },
//                       child: Card(
//                         elevation: 6,
//                         shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(width * 0.025)),
//                         child: ClipRRect(
//                           borderRadius: BorderRadius.circular(width * 0.025),
//                           child: Image.asset(
//                             'assets13/images13/i.jpg',
//                             height: height * 0.28,
//                             width: width * 0.40,
//                             fit: BoxFit.cover,
//                           ),
//                         ),
//                       ),
//                     ),
//                     SizedBox(height: height * 0.01),
//                     Text('Processed Food',
//                         style: TextStyle(
//                             color: Colors.green.shade800,
//                             fontSize: width * 0.04))
//                   ],
//                 ),
//                 Column(
//                   children: [
//                     GestureDetector(
//                       onTap: () {
//                         Navigator.push(context, MaterialPageRoute(builder: (context) => sugaryjapan1()));
//                       },
//                       child: Card(
//                         elevation: 6,
//                         shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(width * 0.025)),
//                         child: ClipRRect(
//                           borderRadius: BorderRadius.circular(width * 0.025),
//                           child: Image.asset(
//                             'assets13/images13/j.jpeg',
//                             height: height * 0.28,
//                             width: width * 0.40,
//                             fit: BoxFit.cover,
//                           ),
//                         ),
//                       ),
//                     ),
//                     SizedBox(height: height * 0.01),
//                     Text('Sugary Food',
//                         style: TextStyle(
//                             color: Colors.green.shade800,
//                             fontSize: width * 0.04)),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//           Column(
//             children: [
//               Text(
//                 'DIET PLAN',
//                 style: TextStyle(
//                   fontSize: width * 0.07,
//                   color: Colors.green.shade800,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//               Container(
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                   children: [
//                     Column(
//                       children: [
//                         GestureDetector(
//                           onTap: () {
//                             Navigator.push(context, MaterialPageRoute(builder: (context) => obesejapan()));
//                           },
//                           child: Card(
//                             elevation: 4,
//                             shape: RoundedRectangleBorder(
//                                 borderRadius: BorderRadius.circular(width * 0.025)),
//                             child: ClipRRect(
//                               borderRadius: BorderRadius.circular(width * 0.025),
//                               child: Image.asset(
//                                 'assets5/images5/fruit.jpeg',
//                                 height: height * 0.28,
//                                 width: width * 0.40,
//                                 fit: BoxFit.cover,
//                               ),
//                             ),
//                           ),
//                         ),
//                         SizedBox(height: height * 0.01),
//                         Text('Monday',
//                             style: TextStyle(
//                                 color: Colors.green.shade800,
//                                 fontSize: width * 0.04)),
//                       ],
//                     ),
//                     Column(
//                       children: [
//                         GestureDetector(
//                           onTap: () {
//                             Navigator.push(context, MaterialPageRoute(builder: (context) => tuesdayjapanobese()));
//                           },
//                           child: Card(
//                             elevation: 4,
//                             shape: RoundedRectangleBorder(
//                                 borderRadius: BorderRadius.circular(width * 0.025)),
//                             child: ClipRRect(
//                               borderRadius: BorderRadius.circular(width * 0.025),
//                               child: Image.asset(
//                                 'assets5/images5/selena.jpeg',
//                                 height: height * 0.28,
//                                 width: width * 0.40,
//                                 fit: BoxFit.cover,
//                               ),
//                             ),
//                           ),
//                         ),
//                         SizedBox(height: height * 0.01),
//                         Text('Tuesday',
//                             style: TextStyle(
//                                 color: Colors.green.shade800,
//                                 fontSize: width * 0.04)),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//               Container(
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                   children: [
//                     Column(
//                       children: [
//                         GestureDetector(
//                           onTap: () {
//                             Navigator.push(context, MaterialPageRoute(builder: (context) => wednesdayjapanobese()));
//                           },
//                           child: Card(
//                             elevation: 4,
//                             shape: RoundedRectangleBorder(
//                                 borderRadius: BorderRadius.circular(width * 0.025)),
//                             child: ClipRRect(
//                               borderRadius: BorderRadius.circular(width * 0.025),
//                               child: Image.asset(
//                                 'assets5/images5/klin2.jpg',
//                                 height: height * 0.28,
//                                 width: width * 0.40,
//                                 fit: BoxFit.cover,
//                               ),
//                             ),
//                           ),
//                         ),
//                         SizedBox(height: height * 0.01),
//                         Text('Wednesday',
//                             style: TextStyle(
//                                 color: Colors.green.shade800,
//                                 fontSize: width * 0.04)),
//                       ],
//                     ),
//                     Column(
//                       children: [
//                         GestureDetector(
//                           onTap: () {
//                             Navigator.push(context, MaterialPageRoute(builder: (context) => thursdayjapanobese()));
//                           },
//                           child: Card(
//                             elevation: 4,
//                             shape: RoundedRectangleBorder(
//                                 borderRadius: BorderRadius.circular(width * 0.025)),
//                             child: ClipRRect(
//                               borderRadius: BorderRadius.circular(width * 0.025),
//                               child: Image.asset(
//                                 'assets5/images5/ad.jpeg',
//                                 height: height * 0.28,
//                                 width: width * 0.40,
//                                 fit: BoxFit.cover,
//                               ),
//                             ),
//                           ),
//                         ),
//                         SizedBox(height: height * 0.01),
//                         Text('Thursday',
//                             style: TextStyle(
//                                 color: Colors.green.shade800,
//                                 fontSize: width * 0.04)),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//               Container(
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                   children: [
//                     Column(
//                       children: [
//                         GestureDetector(
//                           onTap: () {
//                             Navigator.push(context, MaterialPageRoute(builder: (context) => fridayjapanobese()));
//                           },
//                           child: Card(
//                             elevation: 4,
//                             shape: RoundedRectangleBorder(
//                                 borderRadius: BorderRadius.circular(width * 0.025)),
//                             child: ClipRRect(
//                               borderRadius: BorderRadius.circular(width * 0.025),
//                               child: Image.asset(
//                                 'assets5/images5/vahi.jpg',
//                                 height: height * 0.28,
//                                 width: width * 0.40,
//                                 fit: BoxFit.cover,
//                               ),
//                             ),
//                           ),
//                         ),
//                         SizedBox(height: height * 0.01),
//                         Text('Friday',
//                             style: TextStyle(
//                                 color: Colors.green.shade800,
//                                 fontSize: width * 0.04)),
//                       ],
//                     ),
//                     Column(
//                       children: [
//                         GestureDetector(
//                           onTap: () {
//                             Navigator.push(context, MaterialPageRoute(builder: (context) => saturdayjapanobese()));
//                           },
//                           child: Card(
//                             elevation: 4,
//                             shape: RoundedRectangleBorder(
//                                 borderRadius: BorderRadius.circular(width * 0.025)),
//                             child: ClipRRect(
//                               borderRadius: BorderRadius.circular(width * 0.025),
//                               child: Image.asset(
//                                 'assets5/images5/hot.jpg',
//                                 height: height * 0.28,
//                                 width: width * 0.40,
//                                 fit: BoxFit.cover,
//                               ),
//                             ),
//                           ),
//                         ),
//                         SizedBox(height: height * 0.01),
//                         Text('Saturday',
//                             style: TextStyle(
//                                 color: Colors.green.shade800,
//                                 fontSize: width * 0.04)),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ]),
//       ),
//     );
//   }
// }


import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:recepie_app/artificialthai.dart';
import 'package:recepie_app/carbschina.dart';
import 'package:recepie_app/carbsjapan.dart';
import 'package:recepie_app/chinaalcohol.dart';
import 'package:recepie_app/chinacarbs2.dart';
import 'package:recepie_app/chinadiabetes.dart';
import 'package:recepie_app/chinafatty2.dart';
import 'package:recepie_app/chinajunk.dart';
import 'package:recepie_app/chinaprocess2.dart';
import 'package:recepie_app/croc.dart';
import 'package:recepie_app/dairychinapcos.dart';
import 'package:recepie_app/deep%20fried%20obese.dart';
import 'package:recepie_app/deepfriedjapan.dart';
import 'package:recepie_app/fridaychinagut.dart';
import 'package:recepie_app/fridayjapanobese.dart';
import 'package:recepie_app/glutenchina.dart';
import 'package:recepie_app/highgichina.dart';
import 'package:recepie_app/highgijapan.dart';
import 'package:recepie_app/japanalcohol.dart';
import 'package:recepie_app/japanhighgi2.dart';
import 'package:recepie_app/mondaychinagut.dart';
import 'package:recepie_app/obesejapan.dart';
import 'package:recepie_app/processedjapan.dart';
import 'package:recepie_app/saturdaychinagut.dart';
import 'package:recepie_app/saturdayjapanobese.dart';
import 'package:recepie_app/sodiumjapan.dart';
import 'package:recepie_app/sugardiabetesjapan.dart';
import 'package:recepie_app/sugaryjapan.dart';
import 'package:recepie_app/thursdayjapanobese.dart';
import 'package:recepie_app/tuesdaygutchina.dart';
import 'package:recepie_app/thursdaychinagut.dart';
import 'package:recepie_app/tuesdayjapanobese.dart';
import 'package:recepie_app/wednesdaychinagut.dart';
import 'package:recepie_app/wednesdayjapanobese.dart';

class obeseavoidjapan extends StatefulWidget {
  const obeseavoidjapan({super.key});

  @override
  State<obeseavoidjapan> createState() => _obeseavoidjapanState();
}

class _obeseavoidjapanState extends State<obeseavoidjapan> {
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
            'Obesity',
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
                stream: FirebaseFirestore.instance.collection('japanobese').snapshots(),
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

                              if (route == 'Fried Food') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => deepfriedjapan1()),
                                );
                              } else if (route == 'Carbs') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => carbsjapan()),
                                );
                              } else if (route == 'Processed Food') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => processedjapan()),
                                );
                              } else if (route == 'Sugary Food') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (_) =>sugaryjapan1()),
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
                stream: FirebaseFirestore.instance.collection('japanobesitydietplan').orderBy('index').snapshots(),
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
                                      builder: (_) => const obesejapan()),
                                );
                              } else if (route == 'Tuesday') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => const tuesdayjapanobese()),
                                );
                              } else if (route == 'Wednesday') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => const wednesdayjapanobese()),
                                );
                              } else if (route == 'Thursday') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => const thursdayjapanobese()),
                                );
                              } else if (route == 'Friday') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => const fridayjapanobese()),
                                );
                              } else if (route == 'Saturday') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => const saturdayjapanobese()),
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




