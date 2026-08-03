// import 'package:flutter/material.dart';
// import 'package:recepie_app/chinaalcohol.dart';
// import 'package:recepie_app/chinafatty2.dart';
// import 'package:recepie_app/chinajunk.dart';
// import 'package:recepie_app/chinaprocess2.dart';
// import 'package:recepie_app/croc.dart';
// import 'package:recepie_app/fridaychinagut.dart';
// import 'package:recepie_app/glutenchina.dart';
// import 'package:recepie_app/mondaychinagut.dart';
// import 'package:recepie_app/saturdaychinagut.dart';
// import 'package:recepie_app/tuesdaygutchina.dart';
// import 'package:recepie_app/thursdaychinagut.dart';
// import 'package:recepie_app/wednesdaychinagut.dart';
//
// class chinagutavaoidd extends StatefulWidget {
//   const chinagutavaoidd({super.key});
//
//   @override
//   State<chinagutavaoidd> createState() => _chinagutavoiddState();
// }
//
// class _chinagutavoiddState extends State<chinagutavaoidd> {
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
//       appBar: AppBar(
//         title: Text(
//           'Gut Problem',
//           style: TextStyle(
//               fontSize: titleFontSize,
//               color: Colors.green.shade800,
//               fontWeight: FontWeight.bold),
//         ),
//       ),
//       body: SingleChildScrollView(
//           child: Column(children: [
//             SizedBox(height: verticalPadding),
//             Align(
//                 alignment: Alignment.centerLeft,
//                 child: Padding(
//                   padding: EdgeInsets.only(left: horizontalPadding),
//                   child: Text('Food categories To Avoid',
//                       style: TextStyle(
//                           fontSize: subtitleFontSize,
//                           color: Colors.green.shade800)),
//                 )),
//
//             // Row 1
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
//                               MaterialPageRoute(builder: (context) => chinalcohol2()));
//                         },
//                         child: Card(
//                           elevation: 6,
//                           shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(cardRadius)),
//                           child: ClipRRect(
//                             borderRadius: BorderRadius.circular(cardRadius),
//                             child: Image.asset('assets7/images7/alcohol.jpg',
//                                 height: imageHeight,
//                                 width: imageWidth,
//                                 fit: BoxFit.cover),
//                           ),
//                         ),
//                       ),
//                       Text('Alcohol',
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
//                               MaterialPageRoute(builder: (context) => chinafatty2()));
//                         },
//                         child: Card(
//                           elevation: 6,
//                           shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(cardRadius)),
//                           child: ClipRRect(
//                             borderRadius: BorderRadius.circular(cardRadius),
//                             child: Image.asset('assets7/images7/chips.jpeg',
//                                 height: imageHeight,
//                                 width: imageWidth,
//                                 fit: BoxFit.cover),
//                           ),
//                         ),
//                       ),
//                       Text('Fried and fatty food',
//                           style: TextStyle(
//                               fontSize: textFontSize,
//                               color: Colors.green.shade800))
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//
//             // Row 2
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
//                           Navigator.push(
//                               context,
//                               MaterialPageRoute(
//                                   builder: (context) => ChinaProcessedFood()));
//                         },
//                         child: Card(
//                           elevation: 6,
//                           shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(cardRadius)),
//                           child: ClipRRect(
//                             borderRadius: BorderRadius.circular(cardRadius),
//                             child: Image.asset('assets7/images7/4.jpg',
//                                 height: imageHeight,
//                                 width: imageWidth,
//                                 fit: BoxFit.cover),
//                           ),
//                         ),
//                       ),
//                       Text('Processed Food',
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
//                               MaterialPageRoute(builder: (context) => Chinadairy()));
//                         },
//                         child: Card(
//                           elevation: 6,
//                           shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(cardRadius)),
//                           child: ClipRRect(
//                             borderRadius: BorderRadius.circular(cardRadius),
//                             child: Image.asset('assets7/images7/yoga.jpeg',
//                                 height: imageHeight,
//                                 width: imageWidth,
//                                 fit: BoxFit.cover),
//                           ),
//                         ),
//                       ),
//                       Text('Gluten or Dairy',
//                           style: TextStyle(
//                               fontSize: textFontSize,
//                               color: Colors.green.shade800)),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//
//             // Diet Plan Title
//             Text('DIET PLAN',
//                 style: TextStyle(
//                     fontSize: titleFontSize,
//                     color: Colors.green.shade800,
//                     fontWeight: FontWeight.bold)),
//
//             // Monday & Tuesday
//             Container(
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                   children: [
//                     Column(
//                       children: [
//                         GestureDetector(
//                           onTap: () {
//                             Navigator.push(
//                                 context,
//                                 MaterialPageRoute(
//                                     builder: (context) => MondayChineseGutDiet()));
//                           },
//                           child: Card(
//                             elevation: 4,
//                             shape: RoundedRectangleBorder(
//                                 borderRadius: BorderRadius.circular(cardRadius)),
//                             child: ClipRRect(
//                               borderRadius: BorderRadius.circular(cardRadius),
//                               child: Image.asset('assets6/images6/thai.jpg',
//                                   height: imageHeight,
//                                   width: imageWidth,
//                                   fit: BoxFit.cover),
//                             ),
//                           ),
//                         ),
//                         Text('Monday',
//                             style: TextStyle(
//                                 fontSize: textFontSize, color: Colors.green.shade800)),
//                       ],
//                     ),
//                     Column(
//                       children: [
//                         GestureDetector(
//                           onTap: () {
//                             Navigator.push(context,
//                                 MaterialPageRoute(builder: (context) => TuesdayChinaGut()));
//                           },
//                           child: Card(
//                             elevation: 4,
//                             shape: RoundedRectangleBorder(
//                                 borderRadius: BorderRadius.circular(cardRadius)),
//                             child: ClipRRect(
//                               borderRadius: BorderRadius.circular(cardRadius),
//                               child: Image.asset('assets16/images16/41.jpeg',
//                                   height: imageHeight,
//                                   width: imageWidth,
//                                   fit: BoxFit.cover),
//                             ),
//                           ),
//                         ),
//                         Text('Tuesday',
//                             style: TextStyle(
//                                 fontSize: textFontSize, color: Colors.green.shade800)),
//                       ],
//                     ),
//                   ],
//                 )),
//
//             // Wednesday & Thursday
//             Container(
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                   children: [
//                     Column(
//                       children: [
//                         GestureDetector(
//                           onTap: () {
//                             Navigator.push(context,
//                                 MaterialPageRoute(builder: (context) =>WednesdayChinaGut()));
//                           },
//                           child: Card(
//                             elevation: 4,
//                             shape: RoundedRectangleBorder(
//                                 borderRadius: BorderRadius.circular(cardRadius)),
//                             child: ClipRRect(
//                               borderRadius: BorderRadius.circular(cardRadius),
//                               child: Image.asset('assets6/images6/hot.jpg',
//                                   height: imageHeight,
//                                   width: imageWidth,
//                                   fit: BoxFit.cover),
//                             ),
//                           ),
//                         ),
//                         Text('Wednesday',
//                             style: TextStyle(
//                                 fontSize: textFontSize, color: Colors.green.shade800)),
//                       ],
//                     ),
//                     Column(
//                       children: [
//                         GestureDetector(
//                           onTap: () {
//                             Navigator.push(context,
//                                 MaterialPageRoute(builder: (context) => ThursdayChinaGut()));
//                           },
//                           child: Card(
//                             elevation: 4,
//                             shape: RoundedRectangleBorder(
//                                 borderRadius: BorderRadius.circular(cardRadius)),
//                             child: ClipRRect(
//                               borderRadius: BorderRadius.circular(cardRadius),
//                               child: Image.asset('assets7/images7/b.jpeg',
//                                   height: imageHeight,
//                                   width: imageWidth,
//                                   fit: BoxFit.cover),
//                             ),
//                           ),
//                         ),
//                         Text('Thursday',
//                             style: TextStyle(
//                                 fontSize: textFontSize, color: Colors.green.shade800)),
//                       ],
//                     ),
//                   ],
//                 )),
//
//             // Friday & Saturday
//             Container(
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                   children: [
//                     Column(
//                       children: [
//                         GestureDetector(
//                           onTap: () {
//                             Navigator.push(
//                                 context,
//                                 MaterialPageRoute(
//                                     builder: (context) => FridayGutChineseDishes()));
//                           },
//                           child: Card(
//                             elevation: 4,
//                             shape: RoundedRectangleBorder(
//                                 borderRadius: BorderRadius.circular(cardRadius)),
//                             child: ClipRRect(
//                               borderRadius: BorderRadius.circular(cardRadius),
//                               child: Image.asset('assets7/images7/4.jpg',
//                                   height: imageHeight,
//                                   width: imageWidth,
//                                   fit: BoxFit.cover),
//                             ),
//                           ),
//                         ),
//                         Text('Friday',
//                             style: TextStyle(
//                                 fontSize: textFontSize, color: Colors.green.shade800)),
//                       ],
//                     ),
//                     Column(
//                       children: [
//                         GestureDetector(
//                           onTap: () {
//                             Navigator.push(
//                                 context,
//                                 MaterialPageRoute(
//                                     builder: (context) => saturdaychinagut()));
//                           },
//                           child: Card(
//                             elevation: 4,
//                             shape: RoundedRectangleBorder(
//                                 borderRadius: BorderRadius.circular(cardRadius)),
//                             child: ClipRRect(
//                               borderRadius: BorderRadius.circular(cardRadius),
//                               child: Image.asset('assets15/images15/2.jpeg',
//                                   height: imageHeight,
//                                   width: imageWidth,
//                                   fit: BoxFit.cover),
//                             ),
//                           ),
//                         ),
//                         Text('Saturday',
//                             style: TextStyle(
//                                 fontSize: textFontSize, color: Colors.green.shade800)),
//                       ],
//                     ),
//                   ],
//                 )),
//           ])),
//     );
//   }
// }
//


import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:recepie_app/chinaalcohol.dart';
import 'package:recepie_app/chinadiabetes.dart';
import 'package:recepie_app/chinafatty2.dart';
import 'package:recepie_app/chinajunk.dart';
import 'package:recepie_app/chinaprocess2.dart';
import 'package:recepie_app/croc.dart';
import 'package:recepie_app/fridaychinagut.dart';
import 'package:recepie_app/glutenchina.dart';
import 'package:recepie_app/mondaychinagut.dart';
import 'package:recepie_app/saturdaychinagut.dart';
import 'package:recepie_app/tuesdaygutchina.dart';
import 'package:recepie_app/thursdaychinagut.dart';
import 'package:recepie_app/wednesdaychinagut.dart';

class chinagutavaoidd extends StatefulWidget {
  const chinagutavaoidd({super.key});

  @override
  State<chinagutavaoidd> createState() => _chinagutavoiddState();
}

class _chinagutavoiddState extends State<chinagutavaoidd> {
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
            'Gut Problem',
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
                stream: FirebaseFirestore.instance.collection('chinagutandfood').orderBy('index').snapshots(),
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

                              if (route == 'Alcohol') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => chinalcohol2()),
                                );
                              } else if (route == 'Fried and Fatty Food') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => chinafatty2()),
                                );
                              } else if (route == 'Processed Food') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => chinaprocess()),
                                );
                              } else if (route == 'Gluten and Dairy') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (_) => chinagluten()),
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
                stream: FirebaseFirestore.instance.collection('chinadiabetesdietplan').orderBy('index').snapshots(),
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
                                      builder: (_) => const MondayChineseGutDiet()),
                                );
                              } else if (route == 'Tuesday') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => const TuesdayChinaGut()),
                                );
                              } else if (route == 'Wednesday') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => const WednesdayChinaGut()),
                                );
                              } else if (route == 'Thursday') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => const ThursdayChinaGut()),
                                );
                              } else if (route == 'Friday') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => const FridayGutChineseDishes()),
                                );
                              } else if (route == 'Saturday') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => const saturdaychinagut()),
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

