// import 'package:flutter/material.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
//
// class thursdaygutindian extends StatefulWidget {
//   const thursdaygutindian({super.key});
//
//   @override
//   State<thursdaygutindian> createState() => _thursdaygutindianState();
// }
//
// class _thursdaygutindianState extends State<thursdaygutindian> {
//   final List<String> breakfast = [
//     "1 bowl of poha with vegetables (peas, carrots, onion)",
//     "Calories: 210 kcal",
//     "Protein: 5 g",
//     "Carbohydrates: 35 g",
//     "Fibre: 3 g",
//     "Fats: 6 g",
//
//     "1 cup of jeera-ajwain herbal water",
//     "Calories: 5 kcal",
//     "Protein: 0 g",
//     "Carbohydrates: 1 g",
//     "Fats: 0 g",
//     "Fiber: 0 g",
//   ];
//
//   final List<String> lunch = [
//     "1 bowl of bhindi sabzi (okra, minimal oil)",
//     "Calories: 120 kcal",
//     "Protein: 3 g",
//     "Carbs: 10 g",
//     "Fats: 7 g",
//     "Fiber: 4 g",
//
//     "1 phulka (without ghee)",
//     "Calories: 90 kcal",
//     "Protein: 3 g",
//     "Carbs: 18 g",
//     "Fats: 1.5 g",
//     "Fiber: 2 g",
//
//     "½ cup curd with pinch of roasted jeera",
//     "Calories: 40 kcal",
//     "Protein: 2 g",
//     "Carbs: 3 g",
//     "Fats: 2.5 g",
//     "Fiber: 0 g",
//   ];
//
//   final List<String> dinner = [
//     "1 bowl of vegetable clear soup (carrot, beans, cabbage)",
//     "Calories: 60 kcal",
//     "Protein: 2 g",
//     "Carbs: 8 g",
//     "Fat: 2 g",
//     "Fiber: 2 g",
//
//     "1 small bowl of steamed moong dal cheela pieces",
//     "Calories: 140 kcal",
//     "Protein: 8 g",
//     "Carbs: 15 g",
//     "Fat: 4 g",
//     "Fiber: 3 g",
//
//     "1 cup of chamomile tea",
//     "Calories: 2 kcal",
//     "Protein: 0 g",
//     "Carbs: 0.5 g",
//     "Fat: 0 g",
//     "Fiber: 0 g",
//   ];
//
//   Future<void> uploadMondayData() async {
//     await FirebaseFirestore.instance
//         .collection('diabetes_india')
//         .doc('thursday')
//         .set({
//       'breakfast': breakfast,
//       'lunch': lunch,
//       'dinner': dinner,
//     });
//
//     print("Data uploaded to Firestore");
//   }
//
//
//   bool isFoodItem(String text) {
//     return !text.contains(':') && !text.toLowerCase().contains("calories");
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     // MediaQuery variables for responsiveness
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
//         title: Text('Thursday',
//             style: TextStyle(
//                 fontWeight: FontWeight.bold,
//                 fontSize: fontSizeTitle + 10,
//                 color: Colors.green.shade800)),
//       ),
//       body: SingleChildScrollView(
//         child: Column(
//           children: [
//             Padding(
//               padding: EdgeInsets.all(padding),
//               child: Align(
//                 alignment: Alignment.centerLeft,
//                 child: Text('BREAKFAST',
//                     style: TextStyle(
//                         fontSize: fontSizeTitle,
//                         fontWeight: FontWeight.normal,
//                         color: Colors.green.shade800)),
//               ),
//             ),
//             Card(
//               elevation: 4,
//               shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(10)),
//               child: ClipRRect(
//                 borderRadius: BorderRadius.circular(10),
//                 child: Image.asset(
//                   'assets2/images2/poha.jpeg',
//                   height: imageHeight,
//                   width: imageWidth,
//                   fit: BoxFit.cover,
//                 ),
//               ),
//             ),
//             ListView.builder(
//                 shrinkWrap: true,
//                 physics: NeverScrollableScrollPhysics(),
//                 itemCount: breakfast.length,
//                 itemBuilder: (context, index) {
//                   return ListTile(
//                     title: Text(
//                       breakfast[index],
//                       style: TextStyle(
//                         fontSize: fontSizeText,
//                         color: isFoodItem(breakfast[index])
//                             ? Colors.green.shade700
//                             : Colors.black,
//                         fontWeight: isFoodItem(breakfast[index])
//                             ? FontWeight.bold
//                             : FontWeight.normal,
//                       ),
//                     ),
//                   );
//                 }),
//             Align(
//               alignment: Alignment.centerLeft,
//               child: Transform.translate(
//                 offset: Offset(padding, 0),
//                 child: Text('LUNCH',
//                     style: TextStyle(
//                         color: Colors.green.shade800,
//                         fontWeight: FontWeight.normal,
//                         fontSize: fontSizeTitle)),
//               ),
//             ),
//             Card(
//               elevation: 4,
//               shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(10)),
//               child: ClipRRect(
//                 borderRadius: BorderRadius.circular(10),
//                 child: Image.asset(
//                   'assets2/images2/ji.jpeg',
//                   height: imageHeight,
//                   width: imageWidth,
//                   fit: BoxFit.cover,
//                 ),
//               ),
//             ),
//             ListView.builder(
//                 shrinkWrap: true,
//                 physics: NeverScrollableScrollPhysics(),
//                 itemCount: lunch.length,
//                 itemBuilder: (context, index) {
//                   return ListTile(
//                     title: Text(
//                       lunch[index],
//                       style: TextStyle(
//                         fontSize: fontSizeText,
//                         color: isFoodItem(lunch[index])
//                             ? Colors.green.shade700
//                             : Colors.black,
//                         fontWeight: isFoodItem(lunch[index])
//                             ? FontWeight.bold
//                             : FontWeight.normal,
//                       ),
//                     ),
//                   );
//                 }),
//             Align(
//               alignment: Alignment.centerLeft,
//               child: Transform.translate(
//                 offset: Offset(padding, 0),
//                 child: Text('DINNER',
//                     style: TextStyle(
//                         color: Colors.green.shade800,
//                         fontWeight: FontWeight.normal,
//                         fontSize: fontSizeTitle)),
//               ),
//             ),
//             Card(
//               elevation: 4,
//               shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(10)),
//               child: ClipRRect(
//                 borderRadius: BorderRadius.circular(10),
//                 child: Image.asset(
//                   'assets2/images2/sabu.jpeg',
//                   height: imageHeight,
//                   width: imageWidth,
//                   fit: BoxFit.cover,
//                 ),
//               ),
//             ),
//             ListView.builder(
//                 shrinkWrap: true,
//                 physics: NeverScrollableScrollPhysics(),
//                 itemCount: dinner.length,
//                 itemBuilder: (context, index) {
//                   return ListTile(
//                     title: Text(
//                       dinner[index],
//                       style: TextStyle(
//                         fontSize: fontSizeText,
//                         color: isFoodItem(dinner[index])
//                             ? Colors.green.shade700
//                             : Colors.black,
//                         fontWeight: isFoodItem(dinner[index])
//                             ? FontWeight.bold
//                             : FontWeight.normal,
//                       ),
//                     ),
//                   );
//                 }),
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class thursdaygutindian extends StatefulWidget {
  const thursdaygutindian({super.key});

  @override
  State<thursdaygutindian> createState() => _thursdaygutindianState();
}

class _thursdaygutindianState extends State<thursdaygutindian> {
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
          'Thursday',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: fontSizeTitle + 10,
            color: Colors.green.shade800,
          ),
        ),
      ),

      body: StreamBuilder<DocumentSnapshot>(
        stream: FirebaseFirestore.instance
            .collection('thursdayindiangut')
            .doc('OL1bn71yimRuAs1PIQU9')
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


