// import 'package:flutter/material.dart';
//
// class tuesdaypcos extends StatefulWidget {
//   const tuesdaypcos({super.key});
//
//   @override
//   State<tuesdaypcos> createState() => _tuesdaypcosState();
// }
//
// class _tuesdaypcosState extends State<tuesdaypcos> {
//   final List<String> breakfast = [
//     "Besan Chilla with grated vegetables (2 pieces)",
//     "Calories: 260 kcal",
//     "Protein: 12g",
//     "Carbohydrates: 24g",
//     "Fats: 10g",
//     "Fibre: 4g",
//     "Tulsi Ginger Herbal Tea (no sugar)",
//     "Calories: 2 kcal",
//   ];
//
//   final List<String> lunch = [
//     "Quinoa Khichdi with vegetables (1 bowl)",
//     "Calories: 300 kcal",
//     "Protein: 12g",
//     "Carbohydrates: 38g",
//     "Fibre: 5g",
//     "Fats: 8g",
//     "1 small bowl cucumber raita",
//     "Calories: 90 kcal",
//     "Protein: 4g",
//     "Carbohydrates: 6g",
//     "Fats: 5g"
//   ];
//
//   final List<String> dinner = [
//     "Stuffed Lauki with Paneer (1 bowl)",
//     "Calories: 220 kcal",
//     "Protein: 14g",
//     "Carbohydrates: 12g",
//     "Fats: 10g",
//     "Fibre: 4g",
//     "2 Jowar Roti",
//     "Calories: 200 kcal",
//     "Protein: 6g",
//     "Carbohydrates: 38g",
//     "Fats: 2g",
//     "Fibre: 6g"
//   ];
//
//   bool isFoodItem(String text) {
//     return !text.contains(':') && !text.toLowerCase().contains("calories");
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     // MediaQuery responsive sizing
//     final screenWidth = MediaQuery.of(context).size.width;
//     final screenHeight = MediaQuery.of(context).size.height;
//
//     final double paddingHorizontal = screenWidth * 0.04;
//     final double paddingTopSection = screenWidth * 0.05;
//     final double paddingBottomSection = screenWidth * 0.015;
//
//     final double fontSizeTitle = screenWidth * 0.05;
//     final double fontSizeText = screenWidth * 0.04;
//     final double borderRadius = 10; // fixed for neatness
//     final double imageHeight = screenHeight * 0.25;
//     final double imageWidth = screenWidth * 0.4;
//
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(
//           'Tuesday',
//           style: TextStyle(
//             fontSize: fontSizeTitle + 10,
//             fontWeight: FontWeight.bold,
//             color: Colors.green.shade800,
//           ),
//         ),
//       ),
//       body: SingleChildScrollView(
//         child: Column(
//           children: [
//             buildSectionTitle('BREAKFAST', paddingHorizontal, paddingTopSection, paddingBottomSection, fontSizeTitle),
//             buildMealCardWithList(
//               imagePath: 'assets2/images2/bowl.webp',
//               mealList: breakfast,
//               imageHeight: imageHeight,
//               imageWidth: imageWidth,
//               borderRadius: borderRadius,
//               fontSizeText: fontSizeText,
//             ),
//             buildSectionTitle('LUNCH', paddingHorizontal, paddingTopSection, paddingBottomSection, fontSizeTitle),
//             buildMealCardWithList(
//               imagePath: 'assets2/images2/kk.webp',
//               mealList: lunch,
//               imageHeight: imageHeight,
//               imageWidth: imageWidth,
//               borderRadius: borderRadius,
//               fontSizeText: fontSizeText,
//             ),
//             buildSectionTitle('DINNER', paddingHorizontal, paddingTopSection, paddingBottomSection, fontSizeTitle),
//             buildMealCardWithList(
//               imagePath: 'assets2/images2/dd.jpeg',
//               mealList: dinner,
//               imageHeight: imageHeight,
//               imageWidth: imageWidth,
//               borderRadius: borderRadius,
//               fontSizeText: fontSizeText,
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget buildSectionTitle(String title, double paddingLeft, double paddingTop, double paddingBottom, double fontSize) {
//     return Padding(
//       padding: EdgeInsets.only(left: paddingLeft, top: paddingTop, bottom: paddingBottom),
//       child: Align(
//         alignment: Alignment.centerLeft,
//         child: Text(
//           title,
//           style: TextStyle(
//             color: Colors.green.shade800,
//             fontWeight: FontWeight.normal,
//             fontSize: fontSize,
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget buildMealCardWithList({
//     required String imagePath,
//     required List<String> mealList,
//     required double imageHeight,
//     required double imageWidth,
//     required double borderRadius,
//     required double fontSizeText,
//   }) {
//     return Column(
//       children: [
//         Card(
//           elevation: 4,
//           shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(borderRadius)),
//           child: ClipRRect(
//             borderRadius: BorderRadius.circular(borderRadius),
//             child: Image.asset(
//               imagePath,
//               height: imageHeight,
//               width: imageWidth,
//               fit: BoxFit.cover,
//             ),
//           ),
//         ),
//         ListView.builder(
//           shrinkWrap: true,
//           physics: const NeverScrollableScrollPhysics(),
//           itemCount: mealList.length,
//           itemBuilder: (context, index) {
//             return Padding(
//               padding: EdgeInsets.all(fontSizeText * 0.5),
//               child: ListTile(
//                 title: Text(
//                   mealList[index],
//                   style: TextStyle(
//                     fontSize: fontSizeText,
//                     color: isFoodItem(mealList[index]) ? Colors.green.shade600 : Colors.black,
//                     fontWeight: isFoodItem(mealList[index]) ? FontWeight.bold : FontWeight.normal,
//                   ),
//                 ),
//               ),
//             );
//           },
//         )
//       ],
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
class tuesdaypcos extends StatefulWidget {
  const tuesdaypcos({super.key});

  @override
  State<tuesdaypcos> createState() => _tuesdaypcosState();
}

class _tuesdaypcosState extends State<tuesdaypcos> {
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
          'Tuesday',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: fontSizeTitle + 10,
            color: Colors.green.shade800,
          ),
        ),
      ),

      body: StreamBuilder<DocumentSnapshot>(
        stream: FirebaseFirestore.instance
            .collection('tuesdaypcosindia')
            .doc('Buwji8JWoLf7R9nl1nLF')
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







