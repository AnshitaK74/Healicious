// import 'package:flutter/material.dart';
// import 'package:recepie_app/can.dart';
// import 'package:recepie_app/dump.dart';
// import 'package:recepie_app/instant2.dart';
// import 'package:recepie_app/msg.dart';
//
// class ChinaProcessedFood extends StatefulWidget {
//   const ChinaProcessedFood({super.key});
//
//   @override
//   State<ChinaProcessedFood> createState() => _ChinaProcessedFoodState();
// }
//
// class _ChinaProcessedFoodState extends State<ChinaProcessedFood> {
//   @override
//   Widget build(BuildContext context) {
//     final screenWidth = MediaQuery.of(context).size.width;
//     final screenHeight = MediaQuery.of(context).size.height;
//
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(
//           'Processed Foods',
//           style: TextStyle(
//             fontSize: screenWidth * 0.08,
//             fontWeight: FontWeight.bold,
//             color: Colors.green.shade800,
//           ),
//         ),
//       ),
//       body: SingleChildScrollView(
//         child: Column(
//           children: [
//             Padding(
//               padding: EdgeInsets.all(screenWidth * 0.05),
//               child: Align(
//                 alignment: Alignment.centerLeft,
//                 child: Text(
//                   'Foods to Avoid',
//                   style: TextStyle(
//                     fontSize: screenWidth * 0.05,
//                     color: Colors.green.shade800,
//                   ),
//                 ),
//               ),
//             ),
//             SizedBox(height: screenHeight * 0.02),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//               children: [
//                 Column(
//                   children: [
//                     GestureDetector(
//                       onTap: () {
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                               builder: (context) => InstantNoodlesPage()),
//                         );
//                       },
//                       child: Card(
//                         elevation: 4,
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(screenWidth * 0.025),
//                         ),
//                         child: ClipRRect(
//                           borderRadius: BorderRadius.circular(screenWidth * 0.025),
//                           child: Image.asset(
//                             'assets16/images16/0909.jpeg',
//                             height: screenHeight * 0.25,
//                             width: screenWidth * 0.4,
//                             fit: BoxFit.cover,
//                           ),
//                         ),
//                       ),
//                     ),
//                     SizedBox(height: screenHeight * 0.01),
//                     Text(
//                       'Instant Noodles',
//                       style: TextStyle(
//                         fontSize: screenWidth * 0.035,
//                         color: Colors.green.shade800,
//                       ),
//                     ),
//                   ],
//                 ),
//                 Column(
//                   children: [
//                     GestureDetector(
//                       onTap: () {
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                               builder: (context) =>
//                                   ChineseSaucesWithMSGPage()),
//                         );
//                       },
//                       child: Card(
//                         elevation: 4,
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(screenWidth * 0.025),
//                         ),
//                         child: ClipRRect(
//                           borderRadius: BorderRadius.circular(screenWidth * 0.025),
//                           child: Image.asset(
//                             'assets16/images16/0808.jpeg',
//                             height: screenHeight * 0.25,
//                             width: screenWidth * 0.4,
//                             fit: BoxFit.cover,
//                           ),
//                         ),
//                       ),
//                     ),
//                     SizedBox(height: screenHeight * 0.01),
//                     Text(
//                       'Sauces with MSG',
//                       style: TextStyle(
//                         fontSize: screenWidth * 0.035,
//                         color: Colors.green.shade800,
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//             SizedBox(height: screenHeight * 0.02),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//               children: [
//                 Column(
//                   children: [
//                     GestureDetector(
//                       onTap: () {
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                               builder: (context) => CannedChineseSoupPage()),
//                         );
//                       },
//                       child: Card(
//                         elevation: 4,
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(screenWidth * 0.025),
//                         ),
//                         child: ClipRRect(
//                           borderRadius: BorderRadius.circular(screenWidth * 0.025),
//                           child: Image.asset(
//                             'assets16/images16/ssop.jpeg',
//                             height: screenHeight * 0.25,
//                             width: screenWidth * 0.4,
//                             fit: BoxFit.cover,
//                           ),
//                         ),
//                       ),
//                     ),
//                     SizedBox(height: screenHeight * 0.01),
//                     Text(
//                       'Canned Chinese Soup',
//                       style: TextStyle(
//                         fontSize: screenWidth * 0.035,
//                         color: Colors.green.shade800,
//                       ),
//                     ),
//                   ],
//                 ),
//                 Column(
//                   children: [
//                     GestureDetector(
//                       onTap: () {
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                               builder: (context) => ChineseFrozenDumplingsPage()),
//                         );
//                       },
//                       child: Card(
//                         elevation: 4,
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(screenWidth * 0.025),
//                         ),
//                         child: ClipRRect(
//                           borderRadius: BorderRadius.circular(screenWidth * 0.025),
//                           child: Image.asset(
//                             'assets16/images16/dump.jpeg',
//                             height: screenHeight * 0.25,
//                             width: screenWidth * 0.4,
//                             fit: BoxFit.cover,
//                           ),
//                         ),
//                       ),
//                     ),
//                     SizedBox(height: screenHeight * 0.01),
//                     Text(
//                       'Frozen Dumplings',
//                       style: TextStyle(
//                         fontSize: screenWidth * 0.035,
//                         color: Colors.green.shade800,
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//             SizedBox(height: screenHeight * 0.02),
//           ],
//         ),
//       ),
//     );
//   }
// }


import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:recepie_app/can.dart';
import 'package:recepie_app/dump.dart';
import 'package:recepie_app/instant2.dart';
import 'package:recepie_app/msg.dart';


class chinaprocess extends StatefulWidget {
  const chinaprocess({super.key});

  @override
  State<chinaprocess> createState() => _chinaprocessState();
}

class _chinaprocessState extends State<chinaprocess> {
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
            'Processed Foods',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: titleFontSize,
              color: Colors.green.shade800,
            ),
          ),
        ),
        body: SingleChildScrollView(
            child: Column(
                children: [
                  Padding(
                    padding: EdgeInsets.only(
                      left: screenWidth * 0.05,
                      top: screenHeight * 0.015,
                    ),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'Food To Avoid',
                        style: TextStyle(
                          fontSize: subtitleFontSize,
                          color: Colors.green.shade800,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: screenHeight * 0.025),

                  StreamBuilder<QuerySnapshot>(
                      stream:FirebaseFirestore.instance.collection('chinaprocesedfoodgut').snapshots(),
                      builder:(context,snapshot){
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

                                    if (route == 'Instant Noodles') {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                            builder: (_) => InstantNoodlesPage()),
                                      );
                                    } else if (route == 'Sauces with MSG') {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                            builder: (_) => ChineseSaucesWithMSGPage()),
                                      );
                                    } else if (route == 'Canned Soup') {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                            builder: (_) => CannedChineseSoupPage()),
                                      );
                                    } else if (route == 'Frozen Dumplings') {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(builder: (_) =>ChineseFrozenDumplingsPage()),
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
                      }
                  )
                ]
            )
        )
    );
  }
}


