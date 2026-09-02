// import 'package:flutter/material.dart';
//
// class mondayGutJapan extends StatefulWidget {
//   const mondayGutJapan({super.key});
//
//   @override
//   State<mondayGutJapan> createState() => _mondayGutJapanState();
// }
//
// class _mondayGutJapanState extends State<mondayGutJapan> {
//   final List<String> breakfast = [
//     "1 bowl Okayu (rice porridge) with tofu",
//     "Calories: ~180 kcal",
//     "Carbohydrates: 32 g",
//     "Protein: 6 g",
//     "Fats: 3 g",
//     "Fibre: 1 g",
//     "1 cup Hojicha tea (low caffeine)",
//     "Calories: 0–2 kcal",
//     "Carbohydrates: 0 g",
//     "Protein: 0 g",
//     "Fats: 0 g",
//     "Fibre: 0 g",
//   ];
//
//   final List<String> lunch = [
//     "1 bowl Soba noodles with vegetables & sesame dressing",
//     "Calories: ~350 kcal",
//     "Carbohydrates: 50 g",
//     "Protein: 12 g",
//     "Fats: 8 g",
//     "Fibre: 4 g",
//     "1 cup Miso soup (low sodium)",
//     "Calories: ~40 kcal",
//     "Carbohydrates: 3 g",
//     "Protein: 3 g",
//     "Fats: 1.5 g",
//     "Fibre: 1 g",
//   ];
//
//   final List<String> dinner = [
//     "Grilled salmon (small fillet) + Steamed spinach with sesame",
//     "Calories: ~300 kcal",
//     "Carbohydrates: 4 g",
//     "Protein: 25 g",
//     "Fats: 18 g",
//     "Fibre: 2 g",
//     "1 bowl Brown rice (small)",
//     "Calories: ~110 kcal",
//     "Carbohydrates: 23 g",
//     "Protein: 2.5 g",
//     "Fats: 1 g",
//     "Fibre: 1.5 g",
//   ];
//
//   bool isFoodItem(String text) {
//     return !text.contains(':') && !text.toLowerCase().contains("calories");
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     // MediaQuery variables exactly like mondaydiabetesjapan
//     final screenWidth = MediaQuery.of(context).size.width;
//     final screenHeight = MediaQuery.of(context).size.height;
//     final imageWidth = screenWidth * 0.4;
//     final imageHeight = screenHeight * 0.25;
//     final padding = screenWidth * 0.04;
//     final fontSizeTitle = screenWidth * 0.05;
//     final fontSizeText = screenWidth * 0.04;
//
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(
//           'Monday',
//           style: TextStyle(
//               fontWeight: FontWeight.bold,
//               fontSize: fontSizeTitle + 10,
//               color: Colors.green.shade800),
//         ),
//       ),
//       body: SingleChildScrollView(
//         child: Column(children: [
//           Padding(
//               padding: EdgeInsets.all(padding),
//               child: Align(
//                   alignment: Alignment.centerLeft,
//                   child: Text('BREAKFAST',
//                       style: TextStyle(
//                           fontSize: fontSizeTitle,
//                           fontWeight: FontWeight.normal,
//                           color: Colors.green.shade800)))),
//           Card(
//             elevation: 4,
//             shape:
//             RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
//             child: ClipRRect(
//               borderRadius: BorderRadius.circular(10),
//               child: Image.asset('assets5/images5/tea.jpg',
//                   height: imageHeight, width: imageWidth, fit: BoxFit.cover),
//             ),
//           ),
//           ListView.builder(
//             shrinkWrap: true,
//             physics: NeverScrollableScrollPhysics(),
//             itemCount: breakfast.length,
//             itemBuilder: (context, index) {
//               return ListTile(
//                 title: Text(
//                   breakfast[index],
//                   style: TextStyle(
//                     fontSize: fontSizeText,
//                     color: isFoodItem(breakfast[index])
//                         ? Colors.green.shade700
//                         : Colors.black,
//                     fontWeight: isFoodItem(breakfast[index])
//                         ? FontWeight.bold
//                         : FontWeight.normal,
//                   ),
//                 ),
//               );
//             },
//           ),
//           Align(
//               alignment: Alignment.centerLeft,
//               child: Transform.translate(
//                 offset: Offset(padding, 0),
//                 child: Text('LUNCH',
//                     style: TextStyle(
//                         color: Colors.green.shade800,
//                         fontWeight: FontWeight.normal,
//                         fontSize: fontSizeTitle)),
//               )),
//           Card(
//             elevation: 4,
//             shape:
//             RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
//             child: ClipRRect(
//               borderRadius: BorderRadius.circular(10),
//               child: Image.asset('assets5/images5/cahan.jpeg',
//                   height: imageHeight, width: imageWidth, fit: BoxFit.cover),
//             ),
//           ),
//           ListView.builder(
//             shrinkWrap: true,
//             physics: NeverScrollableScrollPhysics(),
//             itemCount: lunch.length,
//             itemBuilder: (context, index) {
//               return ListTile(
//                 title: Text(
//                   lunch[index],
//                   style: TextStyle(
//                     fontSize: fontSizeText,
//                     color: isFoodItem(lunch[index])
//                         ? Colors.green.shade700
//                         : Colors.black,
//                     fontWeight: isFoodItem(lunch[index])
//                         ? FontWeight.bold
//                         : FontWeight.normal,
//                   ),
//                 ),
//               );
//             },
//           ),
//           Align(
//               alignment: Alignment.centerLeft,
//               child: Transform.translate(
//                 offset: Offset(padding, 0),
//                 child: Text('DINNER',
//                     style: TextStyle(
//                         color: Colors.green.shade800,
//                         fontWeight: FontWeight.normal,
//                         fontSize: fontSizeTitle)),
//               )),
//           Card(
//             elevation: 4,
//             shape:
//             RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
//             child: ClipRRect(
//               borderRadius: BorderRadius.circular(10),
//               child: Image.asset('assets5/images5/k.jpeg',
//                   height: imageHeight, width: imageWidth, fit: BoxFit.cover),
//             ),
//           ),
//           ListView.builder(
//             shrinkWrap: true,
//             physics: NeverScrollableScrollPhysics(),
//             itemCount: dinner.length,
//             itemBuilder: (context, index) {
//               return ListTile(
//                 title: Text(
//                   dinner[index],
//                   style: TextStyle(
//                     fontSize: fontSizeText,
//                     color: isFoodItem(dinner[index])
//                         ? Colors.green.shade700
//                         : Colors.black,
//                     fontWeight: isFoodItem(dinner[index])
//                         ? FontWeight.bold
//                         : FontWeight.normal,
//                   ),
//                 ),
//               );
//             },
//           ),
//         ]),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
class mondayGutJapan extends StatefulWidget {
  const mondayGutJapan({super.key});

  @override
  State<mondayGutJapan> createState() => _mondayGutJapanState();
}

class _mondayGutJapanState extends State<mondayGutJapan> {
  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    final imageWidth = screenWidth * 0.4;
    final imageHeight = screenHeight * 0.32;
    final padding = screenWidth * 0.04;
    final fontSizeTitle = screenWidth * 0.05;
    final fontSizeText = screenWidth * 0.04;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Monday',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: fontSizeTitle + 10,
            color: Colors.green.shade800,
          ),
        ),
      ),

      body: StreamBuilder<DocumentSnapshot>(
        stream: FirebaseFirestore.instance
            .collection('mondaygutjapan')
            .doc('mWclvadciOcUFPDqDnjw')
            .snapshots(),

        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (!snapshot.hasData || !snapshot.data!.exists) {
            return const Center(
              child: Text("No data found"),
            );
          }

          final data =
          snapshot.data!.data() as Map<String, dynamic>;

          final List breakfast = data['breakfast'] ?? [];
          final List lunch = data['lunch'] ?? [];
          final List dinner = data['dinner'] ?? [];

          return SingleChildScrollView(
            child: Column(
              children: [

                // -------- BREAKFAST --------

                Padding(
                  padding: EdgeInsets.all(padding),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'BREAKFAST',
                      style: TextStyle(
                        fontSize: fontSizeTitle,
                        color: Colors.green.shade800,
                      ),
                    ),
                  ),
                ),

                if (breakfast.isNotEmpty)
                  Card(
                    elevation: 4,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.asset(
                        breakfast[0]['image'],
                        height: imageHeight,
                        width: imageWidth,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),

                SizedBox(height: padding),

                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: breakfast.length,
                  itemBuilder: (context, index) {
                    final item = breakfast[index];

                    return Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: padding,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item['name'] ?? '',
                            style: TextStyle(
                              fontSize: fontSizeText,
                              color: Colors.green.shade700,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          SizedBox(height: padding),

                          Text(
                            item['nutrients'] ?? '',
                            style: TextStyle(
                              fontSize: fontSizeText,
                              height: 2.5,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),

                SizedBox(height: padding),

                // -------- LUNCH --------

                Align(
                  alignment: Alignment.centerLeft,
                  child: Transform.translate(
                    offset: Offset(padding, 0),
                    child: Text(
                      'lunch',
                      style: TextStyle(
                        color: Colors.green.shade800,
                        fontSize: fontSizeTitle,
                      ),
                    ),
                  ),
                ),

                SizedBox(height: padding),

                if (lunch.isNotEmpty)
                  Card(
                    elevation: 4,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.asset(
                        lunch[0]['image'],
                        height: imageHeight,
                        width: imageWidth,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),

                SizedBox(height: padding),

                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: lunch.length,
                  itemBuilder: (context, index) {
                    final item = lunch[index];

                    return Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: padding,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item['name'] ?? '',
                            style: TextStyle(
                              fontSize: fontSizeText,
                              color: Colors.green.shade700,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          SizedBox(height: padding),

                          Text(
                            item['nutrients'] ?? '',
                            style: TextStyle(
                              fontSize: fontSizeText,
                              height: 2.5,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),

                SizedBox(height: padding),

                // -------- DINNER --------

                Align(
                  alignment: Alignment.centerLeft,
                  child: Transform.translate(
                    offset: Offset(padding, 0),
                    child: Text(
                      'DINNER',
                      style: TextStyle(
                        color: Colors.green.shade800,
                        fontSize: fontSizeTitle,
                      ),
                    ),
                  ),
                ),

                SizedBox(height: padding),

                if (dinner.isNotEmpty)
                  Card(
                    elevation: 4,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.asset(
                        dinner[0]['image'],
                        height: imageHeight,
                        width: imageWidth,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),

                SizedBox(height: padding),

                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: dinner.length,
                  itemBuilder: (context, index) {
                    final item = dinner[index];

                    return Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: padding,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item['name'] ?? '',
                            style: TextStyle(
                              fontSize: fontSizeText,
                              color: Colors.green.shade600,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          SizedBox(height: padding),

                          Text(
                            item['nutrients'] ?? '',
                            style: TextStyle(
                              fontSize: fontSizeText,
                              height: 2.5,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),

                SizedBox(height: padding),
              ],
            ),
          );
        },
      ),
    );
  }
}






