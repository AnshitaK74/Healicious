// import 'package:flutter/material.dart';
//
// class WednesdayDiabetesChineseDishes extends StatefulWidget {
//   const WednesdayDiabetesChineseDishes({super.key});
//
//   @override
//   State<WednesdayDiabetesChineseDishes> createState() => _WednesdayDiabetesChineseDishesState();
// }
//
// class _WednesdayDiabetesChineseDishesState extends State<WednesdayDiabetesChineseDishes> {
//
//   final List<String> breakfast = [
//     "Chinese Scrambled Eggs with Tomatoes",
//     "Calories: 180 kcal",
//     "Protein: 12g",
//     "Carbohydrates: 8g",
//     "Fats: 12g",
//     "Fibre: 2g",
//
//     "Green Tea",
//     "Calories: 2 kcal",
//   ];
//
//   final List<String> lunch = [
//     "1 Bowl Stir-fried Chicken with Snow Peas",
//     "Calories: 230 kcal",
//     "Protein: 25g",
//     "Carbohydrates: 12g",
//     "Fats: 10g",
//     "Fibre: 3g",
//
//     "1 Cup Steamed Brown Rice",
//     "Calories: 165 kcal",
//     "Protein: 3.5g",
//     "Carbohydrates: 34g",
//     "Fibre: 1.8g",
//     "Fats: 1.3g",
//
//     "1 Bowl Hot and Sour Soup",
//     "Calories: 80 kcal",
//     "Protein: 6g",
//     "Carbohydrates: 12g",
//     "Fats: 2g",
//     "Fibre: 2g",
//   ];
//
//   final List<String> dinner = [
//     "1 Bowl Stir-fried Tofu with Bok Choy",
//     "Calories: 220 kcal",
//     "Protein: 20g",
//     "Carbohydrates: 10g",
//     "Fats: 14g",
//     "Fibre: 4g",
//
//     "1 Cup Steamed Broccoli",
//     "Calories: 55 kcal",
//     "Protein: 5g",
//     "Carbohydrates: 11g",
//     "Fats: 0g",
//     "Fibre: 4g",
//
//     "1 Cup Jasmine Tea (unsweetened)",
//     "Calories: 2 kcal",
//   ];
//
//   bool isFoodItem(String text) {
//     return !text.contains(':') && !text.toLowerCase().contains("calories");
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     // Responsive sizing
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
//           'Wednesday',
//           style: TextStyle(
//               fontWeight: FontWeight.bold,
//               fontSize: fontSizeTitle + 10,
//               color: Colors.green.shade800),
//         ),
//       ),
//       body: SingleChildScrollView(
//         child: Column(
//           children: [
//             // BREAKFAST
//             Padding(
//               padding: EdgeInsets.all(padding),
//               child: Align(
//                 alignment: Alignment.centerLeft,
//                 child: Text('BREAKFAST (~180 kcal)',
//                     style: TextStyle(
//                         fontSize: fontSizeTitle,
//                         fontWeight: FontWeight.normal,
//                         color: Colors.green.shade800)),
//               ),
//             ),
//             Card(
//               elevation: 4,
//               shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
//               child: ClipRRect(
//                 borderRadius: BorderRadius.circular(10),
//                 child: Image.asset(
//                   'assets16/images16/x.jpeg',
//                   height: imageHeight,
//                   width: imageWidth,
//                   fit: BoxFit.cover,
//                 ),
//               ),
//             ),
//             ListView.builder(
//               shrinkWrap: true,
//               physics: NeverScrollableScrollPhysics(),
//               itemCount: breakfast.length,
//               itemBuilder: (context, index) {
//                 return ListTile(
//                   title: Text(
//                     breakfast[index],
//                     style: TextStyle(
//                       fontSize: fontSizeText,
//                       color: isFoodItem(breakfast[index]) ? Colors.green.shade700 : Colors.black,
//                       fontWeight: isFoodItem(breakfast[index]) ? FontWeight.bold : FontWeight.normal,
//                     ),
//                   ),
//                 );
//               },
//             ),
//
//             // LUNCH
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
//               shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
//               child: ClipRRect(
//                 borderRadius: BorderRadius.circular(10),
//                 child: Image.asset(
//                   'assets16/images16/khush.jpeg',
//                   height: imageHeight,
//                   width: imageWidth,
//                   fit: BoxFit.cover,
//                 ),
//               ),
//             ),
//             ListView.builder(
//               shrinkWrap: true,
//               physics: NeverScrollableScrollPhysics(),
//               itemCount: lunch.length,
//               itemBuilder: (context, index) {
//                 return ListTile(
//                   title: Text(
//                     lunch[index],
//                     style: TextStyle(
//                       fontSize: fontSizeText,
//                       color: isFoodItem(lunch[index]) ? Colors.green.shade700 : Colors.black,
//                       fontWeight: isFoodItem(lunch[index]) ? FontWeight.bold : FontWeight.normal,
//                     ),
//                   ),
//                 );
//               },
//             ),
//
//             // DINNER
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
//               shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
//               child: ClipRRect(
//                 borderRadius: BorderRadius.circular(10),
//                 child: Image.asset(
//                   'assets16/images16/ok1.jpeg',
//                   height: imageHeight,
//                   width: imageWidth,
//                   fit: BoxFit.cover,
//                 ),
//               ),
//             ),
//             ListView.builder(
//               shrinkWrap: true,
//               physics: NeverScrollableScrollPhysics(),
//               itemCount: dinner.length,
//               itemBuilder: (context, index) {
//                 return ListTile(
//                   title: Text(
//                     dinner[index],
//                     style: TextStyle(
//                       fontSize: fontSizeText,
//                       color: isFoodItem(dinner[index]) ? Colors.green.shade700 : Colors.black,
//                       fontWeight: isFoodItem(dinner[index]) ? FontWeight.bold : FontWeight.normal,
//                     ),
//                   ),
//                 );
//               },
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
class WednesdayDiabetesChineseDishes extends StatefulWidget {
  const WednesdayDiabetesChineseDishes ({super.key});

  @override
  State<WednesdayDiabetesChineseDishes > createState() => _WednesdayDiabetesChineseDishesState();
}

class _WednesdayDiabetesChineseDishesState extends State<WednesdayDiabetesChineseDishes> {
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
          'Wednesday',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: fontSizeTitle + 10,
            color: Colors.green.shade800,
          ),
        ),
      ),

      body: StreamBuilder<DocumentSnapshot>(
        stream: FirebaseFirestore.instance
            .collection('wednesdaydiabteeschina')
            .doc('em7jWskLGDKJMVVO3vtK')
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



