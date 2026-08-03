// import 'package:flutter/material.dart';
// import 'package:recepie_app/artificial.dart';
// import 'package:recepie_app/carbonated.dart';
// import 'package:recepie_app/fattydigestion.dart';
// import 'package:recepie_app/fridayindia.dart';
// import 'package:recepie_app/frieddigestion.dart';
// import 'package:recepie_app/highgiindia.dart';
// import 'package:recepie_app/indianartificial.dart';
// import 'package:recepie_app/indiandiabetesdrink.dart';
// import 'package:recepie_app/indianfried2.dart';
// import 'package:recepie_app/mondayindiagut.dart';
// import 'package:recepie_app/saturdayindia.dart';
// import 'package:recepie_app/thursdayindia.dart';
// import 'package:recepie_app/tuesdayindiangut.dart';
// import 'package:recepie_app/wednesdaygutindia.dart';
//
// class indiadiabetes extends StatefulWidget {
//   const indiadiabetes({super.key});
//
//   @override
//   State<indiadiabetes> createState() => _indiadiabetesState();
// }
//
// class _indiadiabetesState extends State<indiadiabetes> {
//   @override
//   Widget build(BuildContext context) {
//     final screenWidth = MediaQuery.of(context).size.width;
//     final screenHeight = MediaQuery.of(context).size.height;
//
//     return Scaffold(
//         appBar: AppBar(
//           title: Text(
//             'Diabetes',
//             style: TextStyle(
//               fontSize: screenWidth * 0.08,
//               color: Colors.green.shade800,
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//         ),
//         body: SingleChildScrollView(
//             child: Column(children: [
//               SizedBox(height: screenHeight * 0.018),
//               Align(
//                 alignment: Alignment.centerLeft,
//                 child: Padding(
//                   padding: EdgeInsets.only(left: screenWidth * 0.06),
//                   child: Text(
//                     'Food categories To Avoid',
//                     style: TextStyle(
//                         fontSize: screenWidth * 0.05,
//                         color: Colors.green.shade800),
//                   ),
//                 ),
//               ),
//               SizedBox(height: screenHeight * 0.025),
//               Container(
//                 width: double.infinity,
//                 padding: EdgeInsets.all(screenWidth * 0.025),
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
//                                     builder: (context) => highgiindia()));
//                           },
//                           child: Card(
//                             elevation: 6,
//                             shape: RoundedRectangleBorder(
//                                 borderRadius:
//                                 BorderRadius.circular(screenWidth * 0.025)),
//                             child: ClipRRect(
//                               borderRadius:
//                               BorderRadius.circular(screenWidth * 0.025),
//                               child: Image.asset(
//                                 'assets2/images2/paazta.jpeg',
//                                 height: screenHeight * 0.25,
//                                 width: screenWidth * 0.35,
//                                 fit: BoxFit.cover,
//                               ),
//                             ),
//                           ),
//                         ),
//                         Text('High GI',
//                             style: TextStyle(
//                                 fontSize: screenWidth * 0.04,
//                                 color: Colors.green.shade800))
//                       ],
//                     ),
//                     Column(
//                       children: [
//                         GestureDetector(
//                           onTap: () {
//                             Navigator.push(
//                                 context,
//                                 MaterialPageRoute(
//                                     builder: (context) => RefinedCarbsItems111()));
//                           },
//                           child: Card(
//                             elevation: 6,
//                             shape: RoundedRectangleBorder(
//                                 borderRadius:
//                                 BorderRadius.circular(screenWidth * 0.025)),
//                             child: ClipRRect(
//                               borderRadius:
//                               BorderRadius.circular(screenWidth * 0.025),
//                               child: Image.asset(
//                                 'assets3/imgaes4/al.webp',
//                                 height: screenHeight * 0.25,
//                                 width: screenWidth * 0.35,
//                                 fit: BoxFit.cover,
//                               ),
//                             ),
//                           ),
//                         ),
//                         Text('Carbonated beverages',
//                             style: TextStyle(
//                                 fontSize: screenWidth * 0.04,
//                                 color: Colors.green.shade800))
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//               Container(
//                 width: double.infinity,
//                 padding: EdgeInsets.all(screenWidth * 0.025),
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
//                                     builder: (context) => indianartificial()));
//                           },
//                           child: Card(
//                             elevation: 6,
//                             shape: RoundedRectangleBorder(
//                                 borderRadius:
//                                 BorderRadius.circular(screenWidth * 0.025)),
//                             child: ClipRRect(
//                               borderRadius:
//                               BorderRadius.circular(screenWidth * 0.025),
//                               child: Image.asset(
//                                 'assets2/images2/sweet.jpeg',
//                                 height: screenHeight * 0.25,
//                                 width: screenWidth * 0.35,
//                                 fit: BoxFit.cover,
//                               ),
//                             ),
//                           ),
//                         ),
//                         Text('Artificial sweetners',
//                             style: TextStyle(
//                                 fontSize: screenWidth * 0.04,
//                                 color: Colors.green.shade800))
//                       ],
//                     ),
//                     Column(
//                       children: [
//                         GestureDetector(
//                           onTap: () {
//                             Navigator.push(
//                                 context,
//                                 MaterialPageRoute(
//                                     builder: (context) => indianfriedfoodsq()));
//                           },
//                           child: Card(
//                             elevation: 6,
//                             shape: RoundedRectangleBorder(
//                                 borderRadius:
//                                 BorderRadius.circular(screenWidth * 0.025)),
//                             child: ClipRRect(
//                               borderRadius:
//                               BorderRadius.circular(screenWidth * 0.025),
//                               child: Image.asset(
//                                 'assets3/imgaes4/cook.jpg',
//                                 height: screenHeight * 0.25,
//                                 width: screenWidth * 0.35,
//                                 fit: BoxFit.cover,
//                               ),
//                             ),
//                           ),
//                         ),
//                         Text('Fried Food',
//                             style: TextStyle(
//                                 fontSize: screenWidth * 0.04,
//                                 color: Colors.green.shade800)),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//               Column(
//                 children: [
//                   Text(
//                     'DIET PLAN',
//                     style: TextStyle(
//                         fontSize: screenWidth * 0.08,
//                         color: Colors.green.shade800,
//                         fontWeight: FontWeight.bold),
//                   ),
//                   Container(
//                       child: Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                           children: [
//                             Column(
//                               children: [
//                                 GestureDetector(
//                                   onTap: () {
//                                     Navigator.push(
//                                         context,
//                                         MaterialPageRoute(
//                                             builder: (context) => mondayindia()));
//                                   },
//                                   child: Card(
//                                     elevation: 4,
//                                     shape: RoundedRectangleBorder(
//                                         borderRadius: BorderRadius.circular(
//                                             screenWidth * 0.025)),
//                                     child: ClipRRect(
//                                       borderRadius: BorderRadius.circular(
//                                           screenWidth * 0.025),
//                                       child: Image.asset(
//                                         'assets5/images5/eggroll.jpeg',
//                                         height: screenHeight * 0.25,
//                                         width: screenWidth * 0.35,
//                                         fit: BoxFit.cover,
//                                       ),
//                                     ),
//                                   ),
//                                 ),
//                                 Text('Monday',
//                                     style: TextStyle(
//                                         fontSize: screenWidth * 0.04,
//                                         color: Colors.green.shade800)),
//                               ],
//                             ),
//                             Column(
//                               children: [
//                                 GestureDetector(
//                                   onTap: () {
//                                     Navigator.push(
//                                         context,
//                                         MaterialPageRoute(
//                                             builder: (context) =>
//                                                 tuesdaygutindian()));
//                                   },
//                                   child: Card(
//                                     elevation: 4,
//                                     shape: RoundedRectangleBorder(
//                                         borderRadius: BorderRadius.circular(
//                                             screenWidth * 0.025)),
//                                     child: ClipRRect(
//                                       borderRadius: BorderRadius.circular(
//                                           screenWidth * 0.025),
//                                       child: Image.asset(
//                                         'assets5/images5/matcha.webp',
//                                         height: screenHeight * 0.25,
//                                         width: screenWidth * 0.35,
//                                         fit: BoxFit.cover,
//                                       ),
//                                     ),
//                                   ),
//                                 ),
//                                 Text('Tuesday',
//                                     style: TextStyle(
//                                         fontSize: screenWidth * 0.04,
//                                         color: Colors.green.shade800)),
//                               ],
//                             ),
//                           ])),
//                   Container(
//                       child: Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                           children: [
//                             Column(
//                               children: [
//                                 GestureDetector(
//                                   onTap: () {
//                                     Navigator.push(
//                                         context,
//                                         MaterialPageRoute(
//                                             builder: (context) =>
//                                                 wednesdaygutindian()));
//                                   },
//                                   child: Card(
//                                     elevation: 4,
//                                     shape: RoundedRectangleBorder(
//                                         borderRadius: BorderRadius.circular(
//                                             screenWidth * 0.025)),
//                                     child: ClipRRect(
//                                       borderRadius: BorderRadius.circular(
//                                           screenWidth * 0.025),
//                                       child: Image.asset(
//                                         'assets5/images5/edamame.jpg',
//                                         height: screenHeight * 0.25,
//                                         width: screenWidth * 0.35,
//                                         fit: BoxFit.cover,
//                                       ),
//                                     ),
//                                   ),
//                                 ),
//                                 Text('wednesday',
//                                     style: TextStyle(
//                                         fontSize: screenWidth * 0.04,
//                                         color: Colors.green.shade800)),
//                               ],
//                             ),
//                             Column(
//                               children: [
//                                 GestureDetector(
//                                   onTap: () {
//                                     Navigator.push(
//                                         context,
//                                         MaterialPageRoute(
//                                             builder: (context) =>
//                                                 thursdaygutindian()));
//                                   },
//                                   child: Card(
//                                     elevation: 4,
//                                     shape: RoundedRectangleBorder(
//                                         borderRadius: BorderRadius.circular(
//                                             screenWidth * 0.025)),
//                                     child: ClipRRect(
//                                       borderRadius: BorderRadius.circular(
//                                           screenWidth * 0.025),
//                                       child: Image.asset(
//                                         'assets5/images5/choy.jpeg',
//                                         height: screenHeight * 0.25,
//                                         width: screenWidth * 0.35,
//                                         fit: BoxFit.cover,
//                                       ),
//                                     ),
//                                   ),
//                                 ),
//                                 Text('Thursday',
//                                     style: TextStyle(
//                                         fontSize: screenWidth * 0.04,
//                                         color: Colors.green.shade800)),
//                               ],
//                             ),
//                           ])),
//                   Container(
//                       child: Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                           children: [
//                             Column(
//                               children: [
//                                 GestureDetector(
//                                   onTap: () {
//                                     Navigator.push(
//                                         context,
//                                         MaterialPageRoute(
//                                             builder: (context) =>
//                                                 fridaygutindian()));
//                                   },
//                                   child: Card(
//                                     elevation: 4,
//                                     shape: RoundedRectangleBorder(
//                                         borderRadius: BorderRadius.circular(
//                                             screenWidth * 0.025)),
//                                     child: ClipRRect(
//                                       borderRadius: BorderRadius.circular(
//                                           screenWidth * 0.025),
//                                       child: Image.asset(
//                                         'assets5/images5/anko.jpeg',
//                                         height: screenHeight * 0.25,
//                                         width: screenWidth * 0.35,
//                                         fit: BoxFit.cover,
//                                       ),
//                                     ),
//                                   ),
//                                 ),
//                                 Text('Friday',
//                                     style: TextStyle(
//                                         fontSize: screenWidth * 0.04,
//                                         color: Colors.green.shade800)),
//                               ],
//                             ),
//                             Column(
//                               children: [
//                                 GestureDetector(
//                                   onTap: () {
//                                     Navigator.push(
//                                         context,
//                                         MaterialPageRoute(
//                                             builder: (context) =>
//                                                 saturdaygutindian()));
//                                   },
//                                   child: Card(
//                                     elevation: 4,
//                                     shape: RoundedRectangleBorder(
//                                         borderRadius: BorderRadius.circular(
//                                             screenWidth * 0.025)),
//                                     child: ClipRRect(
//                                       borderRadius: BorderRadius.circular(
//                                           screenWidth * 0.025),
//                                       child: Image.asset(
//                                         'assets5/images5/boil.jpg',
//                                         height: screenHeight * 0.25,
//                                         width: screenWidth * 0.35,
//                                         fit: BoxFit.cover,
//                                       ),
//                                     ),
//                                   ),
//                                 ),
//                                 Text('Saturday',
//                                     style: TextStyle(
//                                         fontSize: screenWidth * 0.04,
//                                         color: Colors.green.shade800)),
//                               ],
//                             ),
//                           ])),
//                 ],
//               ),
//             ])));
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
import 'package:recepie_app/fridaychinagut.dart';
import 'package:recepie_app/fridayindia.dart';
import 'package:recepie_app/fried%20food%20obesity.dart';
import 'package:recepie_app/glutenchina.dart';
import 'package:recepie_app/highgi.dart';
import 'package:recepie_app/highgichina.dart';
import 'package:recepie_app/highgiindia.dart';
import 'package:recepie_app/highgijapan.dart';
import 'package:recepie_app/indianartificial.dart';
import 'package:recepie_app/indiandiabetesdrink.dart';
import 'package:recepie_app/indianfried2.dart';
import 'package:recepie_app/junkfoodpcos3.dart';
import 'package:recepie_app/mondaychinagut.dart';
import 'package:recepie_app/mondayindiagut.dart';
import 'package:recepie_app/processed.dart';
import 'package:recepie_app/saturdaychinagut.dart';
import 'package:recepie_app/saturdayindia.dart';
import 'package:recepie_app/sodiumjapan.dart';
import 'package:recepie_app/sugaryfood.dart';
import 'package:recepie_app/sugaryjapan.dart';
import 'package:recepie_app/thursdayindia.dart';
import 'package:recepie_app/tuesdaygutchina.dart';
import 'package:recepie_app/thursdaychinagut.dart';
import 'package:recepie_app/tuesdayindiangut.dart';
import 'package:recepie_app/wednesdaychinagut.dart';
import 'package:recepie_app/wednesdaygutindia.dart';

class indiadiabetes extends StatefulWidget {
  const indiadiabetes({super.key});

  @override
  State<indiadiabetes> createState() => _indiadiabetesState();
}

class _indiadiabetesState extends State<indiadiabetes> {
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
            'Diabetes',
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
                stream: FirebaseFirestore.instance.collection('indiadiabetes').snapshots(),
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
                                      builder: (_) => highgiindia()),
                                );
                              } else if (route == 'Beverages') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => RefinedCarbsItems111()),
                                );
                              } else if (route == 'Artificial Sweetners') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => indianartificial()),
                                );
                              } else if (route == 'Fried Food') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (_) => indianfriedfoodsq()),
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
                stream: FirebaseFirestore.instance.collection('indiadiabetesdietplan').orderBy('index').snapshots(),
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
                                      builder: (_) => const mondayindia()),
                                );
                              } else if (route == 'Tuesday') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => const tuesdaygutindian()),
                                );
                              } else if (route == 'Wednesday') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => const wednesdaygutindian()),
                                );
                              } else if (route == 'Thursday') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => const thursdaygutindian()),
                                );
                              } else if (route == 'Friday') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => const fridaygutindian()),
                                );
                              } else if (route == 'Saturday') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => const saturdaygutindian()),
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



