// import 'package:flutter/material.dart';
// import 'package:recepie_app/barbie.dart';
// import 'package:recepie_app/dairythai.dart';
// import 'package:recepie_app/deepfriedthai.dart';
// import 'package:recepie_app/fridayddl.dart';
// import 'package:recepie_app/fridaypcosthai.dart';
// import 'package:recepie_app/fridaythai.dart';
// import 'package:recepie_app/fridaythaigut2.dart';
// import 'package:recepie_app/gluten%20thai.dart';
// import 'package:recepie_app/highgiobese.dart';
// import 'package:recepie_app/highgithai.dart';
// import 'package:recepie_app/mondaygutthai.dart';
// import 'package:recepie_app/mondayobesethai.dart';
// import 'package:recepie_app/mondaythai.dart';
// import 'package:recepie_app/mondaythaidiabetes.dart';
// import 'package:recepie_app/saturdayddl.dart';
// import 'package:recepie_app/saturdaypcosthai.dart';
// import 'package:recepie_app/saturdaythai.dart';
// import 'package:recepie_app/saturdaythaigut3.dart';
// import 'package:recepie_app/sodiumthai.dart';
// import 'package:recepie_app/sugardiabetesthai.dart';
// import 'package:recepie_app/sugarythai.dart';
// import 'package:recepie_app/thaialcohol.dart';
// import 'package:recepie_app/thaidairy.dart';
// import 'package:recepie_app/thaidiabetes.dart';
// import 'package:recepie_app/thaifat2.dart';
// import 'package:recepie_app/thaifry.dart';
// import 'package:recepie_app/thaisodium.dart';
// import 'package:recepie_app/thursdayobesethai.dart';
// import 'package:recepie_app/thursdaypcosthai.dart';
// import 'package:recepie_app/thursdayq.dart';
// import 'package:recepie_app/thursdaytrhaigut.dart';
// import 'package:recepie_app/tuesdayobesethao.dart';
// import 'package:recepie_app/tuesdaythai.dart';
// import 'package:recepie_app/tuesdaythaigut2.dart';
// import 'package:recepie_app/tyesdaythaidiabetes.dart';
// import 'package:recepie_app/wednesdauobesethai.dart';
// import 'package:recepie_app/wednesdaydi.dart';
// import 'package:recepie_app/wednesdaypcosthai.dart';
// import 'package:recepie_app/wednesdaythaigut.dart';
//
// class Thai2 extends StatefulWidget {
//   const Thai2({super.key});
//
//   @override
//   State<Thai2> createState() => _Thai2State();
// }
//
// class _Thai2State extends State<Thai2> {
//   @override
//   Widget build(BuildContext context) {
//     final screenWidth = MediaQuery.of(context).size.width;
//     final screenHeight = MediaQuery.of(context).size.height;
//
//     // Responsive values
//     final cardHeight = screenHeight * 0.25;
//     final cardWidth = screenWidth * 0.35;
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
//           'Gut',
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
//             SizedBox(height: verticalPadding),
//             Padding(
//               padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
//               child: Align(
//                 alignment: Alignment.centerLeft,
//                 child: Text(
//                   'Food categories To Avoid',
//                   style: TextStyle(
//                     fontSize: subtitleFontSize,
//                     color: Colors.green.shade800,
//                   ),
//                 ),
//               ),
//             ),
//             SizedBox(height: verticalPadding),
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
//                               MaterialPageRoute(builder: (context) => glutenthai()));
//                         },
//                         child: Card(
//                           elevation: 6,
//                           shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(cardRadius)),
//                           child: ClipRRect(
//                             borderRadius: BorderRadius.circular(cardRadius),
//                             child: Image.asset(
//                               'assets20/images20/gluten.jpeg',
//                               height: cardHeight,
//                               width: cardWidth,
//                               fit: BoxFit.cover,
//                             ),
//                           ),
//                         ),
//                       ),
//                       Text(
//                         'Gluten',
//                         style: TextStyle(
//                             fontSize: textFontSize, color: Colors.green.shade800),
//                       ),
//                     ],
//                   ),
//                   Column(
//                     children: [
//                       GestureDetector(
//                         onTap: () {
//                           Navigator.push(context,
//                               MaterialPageRoute(builder: (context) => dairythai()));
//                         },
//                         child: Card(
//                           elevation: 6,
//                           shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(cardRadius)),
//                           child: ClipRRect(
//                             borderRadius: BorderRadius.circular(cardRadius),
//                             child: Image.asset(
//                               'assets20/images20/gluten1.jpeg',
//                               height: cardHeight,
//                               width: cardWidth,
//                               fit: BoxFit.cover,
//                             ),
//                           ),
//                         ),
//                       ),
//                       Text(
//                         'Dairy',
//                         style: TextStyle(
//                             fontSize: textFontSize, color: Colors.green.shade800),
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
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
//                           Navigator.push(context,
//                               MaterialPageRoute(builder: (context) => dairythai11()));
//                         },
//                         child: Card(
//                           elevation: 6,
//                           shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(cardRadius)),
//                           child: ClipRRect(
//                             borderRadius: BorderRadius.circular(cardRadius),
//                             child: Image.asset(
//                               'assets20/images20/gluten2.jpeg',
//                               height: cardHeight,
//                               width: cardWidth,
//                               fit: BoxFit.cover,
//                             ),
//                           ),
//                         ),
//                       ),
//                       Text(
//                         'Fried Food',
//                         style: TextStyle(
//                             fontSize: textFontSize, color: Colors.green.shade800),
//                       ),
//                     ],
//                   ),
//                   Column(
//                     children: [
//                       GestureDetector(
//                         onTap: () {
//                           Navigator.push(context,
//                               MaterialPageRoute(builder: (context) => thaialcohol()));
//                         },
//                         child: Card(
//                           elevation: 6,
//                           shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(cardRadius)),
//                           child: ClipRRect(
//                             borderRadius: BorderRadius.circular(cardRadius),
//                             child: Image.asset(
//                               'assets20/images20/gluten3.jpeg',
//                               height: cardHeight,
//                               width: cardWidth,
//                               fit: BoxFit.cover,
//                             ),
//                           ),
//                         ),
//                       ),
//                       Text(
//                         'Alcohol & carbonate drink',
//                         style: TextStyle(
//                             fontSize: textFontSize, color: Colors.green.shade800),
//                         textAlign: TextAlign.center,
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//             SizedBox(height: verticalPadding),
//             Text(
//               'DIET PLAN',
//               style: TextStyle(
//                 fontSize: titleFontSize,
//                 color: Colors.green.shade800,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//             SizedBox(height: verticalPadding),
//             // Monday & Tuesday
//             Container(
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                 children: [
//                   Column(
//                     children: [
//                       GestureDetector(
//                         onTap: () {
//                           Navigator.push(context,
//                               MaterialPageRoute(builder: (context) => MondayDThaiDD()));
//                         },
//                         child: Card(
//                           elevation: 4,
//                           shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(cardRadius)),
//                           child: ClipRRect(
//                             borderRadius: BorderRadius.circular(cardRadius),
//                             child: Image.asset(
//                               'assets20/images20/g.jpeg',
//                               height: cardHeight,
//                               width: cardWidth,
//                               fit: BoxFit.cover,
//                             ),
//                           ),
//                         ),
//                       ),
//                       Text(
//                         'Monday',
//                         style: TextStyle(
//                             fontSize: textFontSize, color: Colors.green.shade800),
//                       ),
//                     ],
//                   ),
//                   Column(
//                     children: [
//                       GestureDetector(
//                         onTap: () {
//                           Navigator.push(context,
//                               MaterialPageRoute(builder: (context) => TuesdayDThaiDDD()));
//                         },
//                         child: Card(
//                           elevation: 4,
//                           shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(cardRadius)),
//                           child: ClipRRect(
//                             borderRadius: BorderRadius.circular(cardRadius),
//                             child: Image.asset(
//                               'assets20/images20/a.jpeg',
//                               height: cardHeight,
//                               width: cardWidth,
//                               fit: BoxFit.cover,
//                             ),
//                           ),
//                         ),
//                       ),
//                       Text(
//                         'Tuesday',
//                         style: TextStyle(
//                             fontSize: textFontSize, color: Colors.green.shade800),
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//             // Wednesday & Thursday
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
//                                   builder: (context) => WednesdayPCOSThaieee()));
//                         },
//                         child: Card(
//                           elevation: 4,
//                           shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(cardRadius)),
//                           child: ClipRRect(
//                             borderRadius: BorderRadius.circular(cardRadius),
//                             child: Image.asset(
//                               'assets20/images20/b.jpeg',
//                               height: cardHeight,
//                               width: cardWidth,
//                               fit: BoxFit.cover,
//                             ),
//                           ),
//                         ),
//                       ),
//                       Text(
//                         'Wednesday',
//                         style: TextStyle(
//                             fontSize: textFontSize, color: Colors.green.shade800),
//                       ),
//                     ],
//                   ),
//                   Column(
//                     children: [
//                       GestureDetector(
//                         onTap: () {
//                           Navigator.push(
//                               context,
//                               MaterialPageRoute(
//                                   builder: (context) => FridayPCOSThaixxx()));
//                         },
//                         child: Card(
//                           elevation: 4,
//                           shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(cardRadius)),
//                           child: ClipRRect(
//                             borderRadius: BorderRadius.circular(cardRadius),
//                             child: Image.asset(
//                               'assets20/images20/c.jpeg',
//                               height: cardHeight,
//                               width: cardWidth,
//                               fit: BoxFit.cover,
//                             ),
//                           ),
//                         ),
//                       ),
//                       Text(
//                         'Thursday',
//                         style: TextStyle(
//                             fontSize: textFontSize, color: Colors.green.shade800),
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//             // Friday & Saturday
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
//                                   builder: (context) => FridayPCOSThaiaaa()));
//                         },
//                         child: Card(
//                           elevation: 4,
//                           shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(cardRadius)),
//                           child: ClipRRect(
//                             borderRadius: BorderRadius.circular(cardRadius),
//                             child: Image.asset(
//                               'assets20/images20/d.jpeg',
//                               height: cardHeight,
//                               width: cardWidth,
//                               fit: BoxFit.cover,
//                             ),
//                           ),
//                         ),
//                       ),
//                       Text(
//                         'Friday',
//                         style: TextStyle(
//                             fontSize: textFontSize, color: Colors.green.shade800),
//                       ),
//                     ],
//                   ),
//                   Column(
//                     children: [
//                       GestureDetector(
//                         onTap: () {
//                           Navigator.push(
//                               context,
//                               MaterialPageRoute(
//                                   builder: (context) => SaturdayGutThai3()));
//                         },
//                         child: Card(
//                           elevation: 4,
//                           shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(cardRadius)),
//                           child: ClipRRect(
//                             borderRadius: BorderRadius.circular(cardRadius),
//                             child: Image.asset(
//                               'assets20/images20/e.jpeg',
//                               height: cardHeight,
//                               width: cardWidth,
//                               fit: BoxFit.cover,
//                             ),
//                           ),
//                         ),
//                       ),
//                       Text(
//                         'Saturday',
//                         style: TextStyle(
//                             fontSize: textFontSize, color: Colors.green.shade800),
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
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
import 'package:recepie_app/dairythai.dart';
import 'package:recepie_app/deepfriedjapan.dart';
import 'package:recepie_app/deepfriedthai.dart';
import 'package:recepie_app/fridaychinagut.dart';
import 'package:recepie_app/fridaythaigut2.dart';
import 'package:recepie_app/fried%20food%20obesity.dart';
import 'package:recepie_app/friedfoodthai.dart';
import 'package:recepie_app/gluten%20thai.dart';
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
import 'package:recepie_app/mondaygutthai.dart';
import 'package:recepie_app/processed.dart';
import 'package:recepie_app/saturdaychinagut.dart';
import 'package:recepie_app/saturdaythaigut3.dart';
import 'package:recepie_app/sodiumjapan.dart';
import 'package:recepie_app/sodiumthai.dart';
import 'package:recepie_app/sugaryfood.dart';
import 'package:recepie_app/sugaryjapan.dart';
import 'package:recepie_app/sugarythai.dart';
import 'package:recepie_app/thaialcohol.dart';
import 'package:recepie_app/thaibeer.dart';
import 'package:recepie_app/thaifry.dart';
import 'package:recepie_app/thursdaytrhaigut.dart';
import 'package:recepie_app/tuesdaygutchina.dart';
import 'package:recepie_app/thursdaychinagut.dart';
import 'package:recepie_app/tuesdaythaigut2.dart';
import 'package:recepie_app/wednesdaychinagut.dart';
import 'package:recepie_app/wednesdaythaigut.dart';
import 'package:recepie_app/yadong.dart';

class Thai2 extends StatefulWidget {
  const Thai2({super.key});

  @override
  State<Thai2> createState() => _Thai2State();
}

class _Thai2State extends State<Thai2> {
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
            'Gut',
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
                stream: FirebaseFirestore.instance.collection('thagigutfood').snapshots(),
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

                              if (route == 'Gluten') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => glutenthai()),
                                );
                              } else if (route == 'Dairy') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => dairythai()),
                                );
                              } else if (route == 'Fried Food') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => dairythai11()),
                                );
                              } else if (route == 'Alcohol') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (_) => thaialcohol()),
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
                stream: FirebaseFirestore.instance.collection('thaigutdietplan').orderBy('index').snapshots(),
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
                                      builder: (_) => const MondayDThaiDD()),
                                );
                              } else if (route == 'Tuesday') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => const TuesdayDThaiDDD()),
                                );
                              } else if (route == 'Wednesday') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => const WednesdayPCOSThaieee()),
                                );
                              } else if (route == 'Thursday') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => const FridayPCOSThaixxx()),
                                );
                              } else if (route == 'Friday') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => const FridayPCOSThaiaaa() ),
                                );
                              } else if (route == 'Saturday') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => const SaturdayGutThai3()),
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





