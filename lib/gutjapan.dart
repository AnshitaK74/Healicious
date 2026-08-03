// import 'package:flutter/material.dart';
// import 'package:recepie_app/coffeejapan.dart';
// import 'package:recepie_app/fattyjapan2.dart';
// import 'package:recepie_app/fridaygut.dart';
// import 'package:recepie_app/mondaygut.dart';
// import 'package:recepie_app/saturdaygut.dart';
// import 'package:recepie_app/spicyjapan.dart';
// import 'package:recepie_app/thursdaygut.dart';
// import 'package:recepie_app/tuesdaygut.dart';
// import 'package:recepie_app/ultrajapan.dart';
// import 'package:recepie_app/wednesdaygut.dart';
//
// class gutjapan extends StatefulWidget {
//   const gutjapan({super.key});
//
//   @override
//   State<gutjapan> createState() => _gutjapanState();
// }
//
// class _gutjapanState extends State<gutjapan> {
//   @override
//   Widget build(BuildContext context) {
//     final screenWidth = MediaQuery.of(context).size.width;
//     final screenHeight = MediaQuery.of(context).size.height;
//     final scaleW = screenWidth / 411;
//     final scaleH = screenHeight / 890;
//
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(
//           'Gut Problem',
//           style: TextStyle(
//             fontSize: 32 * scaleW,
//             color: Colors.green.shade800,
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//       ),
//       body: SingleChildScrollView(
//         child: Column(children: [
//           SizedBox(height: 14 * scaleH),
//           Align(
//             alignment: Alignment.centerLeft,
//             child: Padding(
//               padding: EdgeInsets.only(left: 25 * scaleW),
//               child: Text(
//                 'Food categories To Avoid',
//                 style: TextStyle(
//                   fontSize: 20 * scaleW,
//                   color: Colors.green.shade800,
//                 ),
//               ),
//             ),
//           ),
//           SizedBox(height: 20 * scaleH),
//           Container(
//             width: double.infinity,
//             padding: EdgeInsets.all(10 * scaleW),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//               children: [
//                 Column(
//                   children: [
//                     GestureDetector(
//                       onTap: () {
//                         Navigator.push(context,
//                             MaterialPageRoute(builder: (context) => fattyjapan2()));
//                       },
//                       child: Card(
//                         elevation: 6,
//                         shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(10 * scaleW)),
//                         child: ClipRRect(
//                           borderRadius: BorderRadius.circular(10 * scaleW),
//                           child: Image.asset(
//                             'assets2/images2/paazta.jpeg',
//                             height: 200 * scaleH,
//                             width: 150 * scaleW,
//                             fit: BoxFit.cover,
//                           ),
//                         ),
//                       ),
//                     ),
//                     Text(
//                       ' Fatty and Fried Foods',
//                       style: TextStyle(
//                           color: Colors.green.shade800,
//                           fontSize: 14 * scaleW),
//                     )
//                   ],
//                 ),
//                 Column(
//                   children: [
//                     GestureDetector(
//                       onTap: () {
//                         Navigator.push(context,
//                             MaterialPageRoute(builder: (context) => spicyjapan()));
//                       },
//                       child: Card(
//                         elevation: 6,
//                         shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(10 * scaleW)),
//                         child: ClipRRect(
//                           borderRadius: BorderRadius.circular(10 * scaleW),
//                           child: Image.asset(
//                             'assets3/imgaes4/al.webp',
//                             height: 200 * scaleH,
//                             width: 150 * scaleW,
//                             fit: BoxFit.cover,
//                           ),
//                         ),
//                       ),
//                     ),
//                     Text(
//                       ' Spicy Foods',
//                       style: TextStyle(
//                           color: Colors.green.shade800,
//                           fontSize: 14 * scaleW),
//                     )
//                   ],
//                 ),
//               ],
//             ),
//           ),
//           Container(
//             width: double.infinity,
//             padding: EdgeInsets.all(10 * scaleW),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//               children: [
//                 Column(
//                   children: [
//                     GestureDetector(
//                       onTap: () {
//                         Navigator.push(context,
//                             MaterialPageRoute(builder: (context) => ultrajapan()));
//                       },
//                       child: Card(
//                         elevation: 6,
//                         shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(10 * scaleW)),
//                         child: ClipRRect(
//                           borderRadius: BorderRadius.circular(10 * scaleW),
//                           child: Image.asset(
//                             'assets2/images2/sweet.jpeg',
//                             height: 200 * scaleH,
//                             width: 150 * scaleW,
//                             fit: BoxFit.cover,
//                           ),
//                         ),
//                       ),
//                     ),
//                     Text(
//                       ' Ultra-Processed Foods',
//                       style: TextStyle(
//                           color: Colors.green.shade800,
//                           fontSize: 14 * scaleW),
//                     )
//                   ],
//                 ),
//                 Column(
//                   children: [
//                     GestureDetector(
//                       onTap: () {
//                         Navigator.push(context,
//                             MaterialPageRoute(builder: (context) => coffeejapan()));
//                       },
//                       child: Card(
//                         elevation: 6,
//                         shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(10 * scaleW)),
//                         child: ClipRRect(
//                           borderRadius: BorderRadius.circular(10 * scaleW),
//                           child: Image.asset(
//                             'assets3/imgaes4/cook.jpg',
//                             height: 200 * scaleH,
//                             width: 150 * scaleW,
//                             fit: BoxFit.cover,
//                           ),
//                         ),
//                       ),
//                     ),
//                     Text(
//                       'Carbonated Drinks',
//                       style: TextStyle(
//                           color: Colors.green.shade800,
//                           fontSize: 14 * scaleW),
//                     ),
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
//                   fontSize: 32 * scaleW,
//                   color: Colors.green.shade800,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//               Container(
//                   child: Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                       children: [
//                         Column(
//                           children: [
//                             GestureDetector(
//                               onTap: () {
//                                 Navigator.push(
//                                     context,
//                                     MaterialPageRoute(
//                                         builder: (context) => mondayGutJapan()));
//                               },
//                               child: Card(
//                                 elevation: 4,
//                                 shape: RoundedRectangleBorder(
//                                     borderRadius:
//                                     BorderRadius.circular(10 * scaleW)),
//                                 child: ClipRRect(
//                                   borderRadius:
//                                   BorderRadius.circular(10 * scaleW),
//                                   child: Image.asset(
//                                     'assets5/images5/eggroll.jpeg',
//                                     height: 200 * scaleH,
//                                     width: 150 * scaleW,
//                                     fit: BoxFit.cover,
//                                   ),
//                                 ),
//                               ),
//                             ),
//                             Text(
//                               'Monday',
//                               style: TextStyle(
//                                   color: Colors.green.shade800,
//                                   fontSize: 14 * scaleW),
//                             ),
//                           ],
//                         ),
//                         Column(
//                           children: [
//                             GestureDetector(
//                               onTap: () {
//                                 Navigator.push(
//                                     context,
//                                     MaterialPageRoute(
//                                         builder: (context) => tuesdayGutJapan()));
//                               },
//                               child: Card(
//                                 elevation: 4,
//                                 shape: RoundedRectangleBorder(
//                                     borderRadius:
//                                     BorderRadius.circular(10 * scaleW)),
//                                 child: ClipRRect(
//                                   borderRadius:
//                                   BorderRadius.circular(10 * scaleW),
//                                   child: Image.asset(
//                                     'assets5/images5/matcha.webp',
//                                     height: 200 * scaleH,
//                                     width: 150 * scaleW,
//                                     fit: BoxFit.cover,
//                                   ),
//                                 ),
//                               ),
//                             ),
//                             Text(
//                               'Tuesday',
//                               style: TextStyle(
//                                   color: Colors.green.shade800,
//                                   fontSize: 14 * scaleW),
//                             ),
//                           ],
//                         ),
//                       ])),
//               Container(
//                   child: Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                       children: [
//                         Column(
//                           children: [
//                             GestureDetector(
//                               onTap: () {
//                                 Navigator.push(
//                                     context,
//                                     MaterialPageRoute(
//                                         builder: (context) =>
//                                             wednesdayGutJapan()));
//                               },
//                               child: Card(
//                                 elevation: 4,
//                                 shape: RoundedRectangleBorder(
//                                     borderRadius:
//                                     BorderRadius.circular(10 * scaleW)),
//                                 child: ClipRRect(
//                                   borderRadius:
//                                   BorderRadius.circular(10 * scaleW),
//                                   child: Image.asset(
//                                     'assets5/images5/edamame.jpg',
//                                     height: 200 * scaleH,
//                                     width: 150 * scaleW,
//                                     fit: BoxFit.cover,
//                                   ),
//                                 ),
//                               ),
//                             ),
//                             Text(
//                               'wednesday',
//                               style: TextStyle(
//                                   color: Colors.green.shade800,
//                                   fontSize: 14 * scaleW),
//                             ),
//                           ],
//                         ),
//                         Column(
//                           children: [
//                             GestureDetector(
//                               onTap: () {
//                                 Navigator.push(
//                                     context,
//                                     MaterialPageRoute(
//                                         builder: (context) =>
//                                             thursdayGutJapan()));
//                               },
//                               child: Card(
//                                 elevation: 4,
//                                 shape: RoundedRectangleBorder(
//                                     borderRadius:
//                                     BorderRadius.circular(10 * scaleW)),
//                                 child: ClipRRect(
//                                   borderRadius:
//                                   BorderRadius.circular(10 * scaleW),
//                                   child: Image.asset(
//                                     'assets5/images5/choy.jpeg',
//                                     height: 200 * scaleH,
//                                     width: 150 * scaleW,
//                                     fit: BoxFit.cover,
//                                   ),
//                                 ),
//                               ),
//                             ),
//                             Text(
//                               'Thursday',
//                               style: TextStyle(
//                                   color: Colors.green.shade800,
//                                   fontSize: 14 * scaleW),
//                             ),
//                           ],
//                         ),
//                       ])),
//               Container(
//                   child: Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                       children: [
//                         Column(
//                           children: [
//                             GestureDetector(
//                               onTap: () {
//                                 Navigator.push(
//                                     context,
//                                     MaterialPageRoute(
//                                         builder: (context) => fridayGutJapan()));
//                               },
//                               child: Card(
//                                 elevation: 4,
//                                 shape: RoundedRectangleBorder(
//                                     borderRadius:
//                                     BorderRadius.circular(10 * scaleW)),
//                                 child: ClipRRect(
//                                   borderRadius:
//                                   BorderRadius.circular(10 * scaleW),
//                                   child: Image.asset(
//                                     'assets5/images5/anko.jpeg',
//                                     height: 200 * scaleH,
//                                     width: 150 * scaleW,
//                                     fit: BoxFit.cover,
//                                   ),
//                                 ),
//                               ),
//                             ),
//                             Text(
//                               'Friday',
//                               style: TextStyle(
//                                   color: Colors.green.shade800,
//                                   fontSize: 14 * scaleW),
//                             ),
//                           ],
//                         ),
//                         Column(
//                           children: [
//                             GestureDetector(
//                               onTap: () {
//                                 Navigator.push(
//                                     context,
//                                     MaterialPageRoute(
//                                         builder: (context) =>
//                                             saturdayGutJapan()));
//                               },
//                               child: Card(
//                                 elevation: 4,
//                                 shape: RoundedRectangleBorder(
//                                     borderRadius:
//                                     BorderRadius.circular(10 * scaleW)),
//                                 child: ClipRRect(
//                                   borderRadius:
//                                   BorderRadius.circular(10 * scaleW),
//                                   child: Image.asset(
//                                     'assets5/images5/boil.jpg',
//                                     height: 200 * scaleH,
//                                     width: 150 * scaleW,
//                                     fit: BoxFit.cover,
//                                   ),
//                                 ),
//                               ),
//                             ),
//                             Text(
//                               'Saturday',
//                               style: TextStyle(
//                                   color: Colors.green.shade800,
//                                   fontSize: 14 * scaleW),
//                             ),
//                           ],
//                         ),
//                       ])),
//             ],
//           ),
//         ]),
//       ),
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
import 'package:recepie_app/coffeejapan.dart';
import 'package:recepie_app/cracker.dart';
import 'package:recepie_app/crispy%20duck.dart';
import 'package:recepie_app/croc.dart';
import 'package:recepie_app/dairychinapcos.dart';
import 'package:recepie_app/duck.dart';
import 'package:recepie_app/fattyjapan2.dart';
import 'package:recepie_app/fridaychinagut.dart';
import 'package:recepie_app/fridaygut.dart';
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
import 'package:recepie_app/mondaygut.dart';
import 'package:recepie_app/okkkk.dart';
import 'package:recepie_app/ramen.dart';
import 'package:recepie_app/saturdaychinagut.dart';
import 'package:recepie_app/saturdaygut.dart';
import 'package:recepie_app/sauce.dart';
import 'package:recepie_app/spicyjapan.dart';
import 'package:recepie_app/tempura.dart';
import 'package:recepie_app/thursdaygut.dart';
import 'package:recepie_app/tofu.dart';
import 'package:recepie_app/tofuobese.dart';
import 'package:recepie_app/tonkatsu.dart';
import 'package:recepie_app/tonkatsujapan.dart';
import 'package:recepie_app/tso.dart';
import 'package:recepie_app/tuesdaygut.dart';
import 'package:recepie_app/tuesdaygutchina.dart';
import 'package:recepie_app/thursdaychinagut.dart';
import 'package:recepie_app/ultrajapan.dart';
import 'package:recepie_app/wednesdaychinagut.dart';
import 'package:recepie_app/wednesdaygut.dart';
import 'package:recepie_app/young.dart';

class gutjapan extends StatefulWidget {
  const gutjapan({super.key});

  @override
  State<gutjapan> createState() => _gutjapanState();
}

class _gutjapanState extends State<gutjapan> {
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
                    child: Text('Food To Avoid',
                        style: TextStyle(
                            fontSize: subtitleFontSize,
                            color: Colors.green.shade800)),
                  )),

              StreamBuilder<QuerySnapshot>(
                stream: FirebaseFirestore.instance.collection('japangut').snapshots(),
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
                                      builder: (_) => fattyjapan2()),
                                );
                              } else if (route == 'Spicy Foods') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => spicyjapan()),
                                );
                              } else if (route == 'Processed Food') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => ultrajapan()),
                                );
                              } else if (route == 'Carbonated Drinks') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (_) => coffeejapan()),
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
                stream: FirebaseFirestore.instance.collection('japangutdietplan').orderBy('index').snapshots(),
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
                                      builder: (_) => const mondayGutJapan()),
                                );
                              } else if (route == 'Tuesday') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => const tuesdayGutJapan()),
                                );
                              } else if (route == 'Wednesday') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => const wednesdayGutJapan()),
                                );
                              } else if (route == 'Thursday') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => const thursdayGutJapan()),
                                );
                              } else if (route == 'Friday') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => const fridayGutJapan()),
                                );
                              } else if (route == 'Saturday') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => const saturdayGutJapan()),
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







