// import 'package:flutter/material.dart';
//
// class fridaypcos extends StatefulWidget {
//   const fridaypcos({super.key});
//
//   @override
//   State<fridaypcos> createState() => _fridaypcosState();
// }
//
// class _fridaypcosState extends State<fridaypcos> {
//   final List<String> breakfast = [
//     "Poha",
//     "Calories: 180 kcal",
//     "Protein: 4g",
//     "Carbohydrates: 30g",
//     "Fats: 5g",
//     "Fibre: 4g",
//     "Tofu Scramble",
//     "Calories: 130 kcal",
//     "Protein: 12g",
//     "Carbohydrates: 3g",
//     "Fats: 8g",
//     "Fibre: 2g",
//     "1 Sourdough Bread",
//     "Calories: 90 kcal",
//     "Protein: 3g",
//     "Carbohydrates: 18g",
//     "Fats: 0.5g",
//     "Fibre: 2g",
//     "1 Coconut Water",
//     "Calories: 45 kcal",
//     "Protein: 0.5g",
//     "Carbohydrates: 9g",
//     "Fats: 0g",
//     "Fibre: 0g",
//   ];
//
//   final List<String> lunch = [
//     "Chickpea Quinoa",
//     "Calories: 450 kcal",
//     "Protein: 20g",
//     "Carbohydrates: 35g",
//     "Fats: 22g",
//     "Fibre: 10g",
//   ];
//
//   final List<String> dinner = [
//     "1 Bowl Mixed Dal",
//     "Calories: 180–200 kcal",
//     "Protein: 13–15g",
//     "Carbs: 25g",
//     "Fats: 4g",
//     "Fibre: 7g",
//     "1 Bowl Vegetable Stir Fry",
//     "Calories: 120–150 kcal",
//     "Protein: 4–5g",
//     "Carbs: 20g",
//     "Fats: 7g",
//     "Fibre: 6g",
//     "1 Bajra Roti",
//     "Calories: 140–150 kcal",
//     "Protein: 4g",
//     "Carbs: 28g",
//     "Fats: 1–2g",
//     "Fibre: 4g",
//   ];
//
//   bool isFoodItem(String text) {
//     return !text.contains(":") && !text.toLowerCase().contains("calories");
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     // MediaQuery responsive sizing
//     final screenWidth = MediaQuery.of(context).size.width;
//     final screenHeight = MediaQuery.of(context).size.height;
//
//     final double padding = screenWidth * 0.04;
//     final double fontSizeTitle = screenWidth * 0.05;
//     final double fontSizeText = screenWidth * 0.04;
//     final double borderRadius = 10; // can adjust if you want scaling with screenWidth * 0.025
//     final double imageHeight = screenHeight * 0.25;
//     final double imageWidth = screenWidth * 0.4;
//
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(
//           'Friday',
//           style: TextStyle(
//             fontSize: fontSizeTitle + 10,
//             fontWeight: FontWeight.bold,
//             color: Colors.green.shade800,
//           ),
//         ),
//       ),
//       body: SingleChildScrollView(
//         child: Column(children: [
//           Padding(
//             padding: EdgeInsets.all(padding),
//             child: Align(
//               alignment: Alignment.centerLeft,
//               child: Text(
//                 'BREAKFAST',
//                 style: TextStyle(
//                   fontSize: fontSizeTitle,
//                   fontWeight: FontWeight.normal,
//                   color: Colors.green.shade800,
//                 ),
//               ),
//             ),
//           ),
//           Card(
//             elevation: 4,
//             shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.circular(borderRadius),
//             ),
//             child: ClipRRect(
//               borderRadius: BorderRadius.circular(borderRadius),
//               child: Image.asset(
//                 'assets2/images2/juice.jpeg',
//                 height: imageHeight,
//                 width: imageWidth,
//                 fit: BoxFit.cover,
//               ),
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
//             alignment: Alignment.centerLeft,
//             child: Padding(
//               padding: EdgeInsets.only(left: padding, top: padding),
//               child: Text(
//                 'LUNCH',
//                 style: TextStyle(
//                   fontSize: fontSizeTitle,
//                   fontWeight: FontWeight.normal,
//                   color: Colors.green.shade800,
//                 ),
//               ),
//             ),
//           ),
//           Card(
//             elevation: 4,
//             shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.circular(borderRadius),
//             ),
//             child: ClipRRect(
//               borderRadius: BorderRadius.circular(borderRadius),
//               child: Image.asset(
//                 'assets2/images2/rice.jpeg',
//                 height: imageHeight,
//                 width: imageWidth,
//                 fit: BoxFit.cover,
//               ),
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
//             alignment: Alignment.centerLeft,
//             child: Padding(
//               padding: EdgeInsets.only(left: padding, top: padding),
//               child: Text(
//                 'DINNER',
//                 style: TextStyle(
//                   fontSize: fontSizeTitle,
//                   fontWeight: FontWeight.normal,
//                   color: Colors.green.shade800,
//                 ),
//               ),
//             ),
//           ),
//           Card(
//             elevation: 4,
//             shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.circular(borderRadius),
//             ),
//             child: ClipRRect(
//               borderRadius: BorderRadius.circular(borderRadius),
//               child: Image.asset(
//                 'assets2/images2/paratha.jpeg',
//                 height: imageHeight,
//                 width: imageWidth,
//                 fit: BoxFit.cover,
//               ),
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
class fridaypcos extends StatefulWidget {
  const fridaypcos({super.key});

  @override
  State<fridaypcos> createState() => _fridaypcosState();
}

class _fridaypcosState extends State<fridaypcos> {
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
          'Friday',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: fontSizeTitle + 10,
            color: Colors.green.shade800,
          ),
        ),
      ),

      body: StreamBuilder<DocumentSnapshot>(
        stream: FirebaseFirestore.instance
            .collection('fridaypcosindia')
            .doc('b4fp16a1gNMhEX1sYAYD')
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

