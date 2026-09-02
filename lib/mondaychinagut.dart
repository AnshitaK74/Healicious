// import 'package:flutter/material.dart';
//
// class MondayChineseGutDiet extends StatefulWidget {
//   const MondayChineseGutDiet({super.key});
//
//   @override
//   State<MondayChineseGutDiet> createState() => _MondayChineseGutDietState();
// }
//
// class _MondayChineseGutDietState extends State<MondayChineseGutDiet> {
//   final List<String> breakfast = [
//     "1 bowl of miso soup\n",
//     "Calories: 50 kcal\n",
//     "Protein: 4 g\n",
//     "Carbohydrates: 5 g\n",
//     "Fibre: 1 g\n",
//     "Fats: 1.5 g",
//
//     "1 boiled egg\n",
//     "Calories: 70 kcal\n",
//     "Protein: 6 g\n",
//     "Carbohydrates: 0.6 g\n",
//     "Fibre: 0 g\n",
//     "Fats: 5 g",
//   ];
//
//   final List<String> lunch = [
//     "1 plate of grilled salmon\n",
//     "Calories: 230 kcal\n",
//     "Protein: 25 g\n",
//     "Carbohydrates: 0 g\n",
//     "Fats: 15 g\n",
//     "Fibre: 0 g",
//
//     "1 bowl of steamed vegetables (bok choy, broccoli, carrots)\n",
//     "Calories: 50 kcal\n",
//     "Protein: 3 g\n",
//     "Carbohydrates: 8 g\n",
//     "Fats: 0.5 g\n",
//     "Fibre: 3 g",
//
//     "½ bowl of brown rice\n",
//     "Calories: 110 kcal\n",
//     "Protein: 2.5 g\n",
//     "Carbohydrates: 23 g\n",
//     "Fats: 1 g\n",
//     "Fibre: 1.8 g",
//   ];
//
//   final List<String> dinner = [
//     "½ plate of grilled chicken breast\n",
//     "Calories: 165 kcal\n",
//     "Protein: 31 g\n",
//     "Carbohydrates: 0 g\n",
//     "Fats: 3.6 g\n",
//     "Fibre: 0 g",
//
//     "1 bowl of shirataki noodles\n",
//     "Calories: 10 kcal\n",
//     "Carbohydrates: 2 g\n",
//     "Fats: 0 g\n",
//     "Fibre: 2 g",
//
//     "½ bowl of stir-fried vegetables\n",
//     "Calories: 50 kcal\n",
//     "Protein: 2 g\n",
//     "Carbohydrates: 6 g\n",
//     "Fats: 2 g\n",
//     "Fibre: 2 g",
//   ];
//
//   bool isFoodItem(String text) {
//     return !text.contains(':') && !text.toLowerCase().contains("calories");
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     // MediaQuery for responsive sizing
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
//             fontWeight: FontWeight.bold,
//             fontSize: fontSizeTitle + 10,
//             color: Colors.green.shade800,
//           ),
//         ),
//       ),
//       body: SingleChildScrollView(
//         child: Column(children: [
//           // BREAKFAST
//           Padding(
//             padding: EdgeInsets.all(padding),
//             child: Align(
//               alignment: Alignment.centerLeft,
//               child: Text('BREAKFAST',
//                   style: TextStyle(
//                       fontSize: fontSizeTitle,
//                       fontWeight: FontWeight.normal,
//                       color: Colors.green.shade800)),
//             ),
//           ),
//           Card(
//             elevation: 4,
//             shape:
//             RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
//             child: ClipRRect(
//               borderRadius: BorderRadius.circular(10),
//               child: Image.asset(
//                 'assets5/images5/miso.jpg',
//                 height: imageHeight,
//                 width: imageWidth,
//                 fit: BoxFit.cover,
//               ),
//             ),
//           ),
//           ListView.builder(
//               shrinkWrap: true,
//               physics: NeverScrollableScrollPhysics(),
//               itemCount: breakfast.length,
//               itemBuilder: (context, index) {
//                 return ListTile(
//                   title: Text(breakfast[index],
//                       style: TextStyle(
//                         fontSize: fontSizeText,
//                         color: isFoodItem(breakfast[index])
//                             ? Colors.green.shade700
//                             : Colors.black,
//                         fontWeight: isFoodItem(breakfast[index])
//                             ? FontWeight.bold
//                             : FontWeight.normal,
//                       )),
//                 );
//               }),
//           // LUNCH
//           Align(
//             alignment: Alignment.centerLeft,
//             child: Transform.translate(
//               offset: Offset(padding, 0),
//               child: Text('LUNCH',
//                   style: TextStyle(
//                       color: Colors.green.shade800,
//                       fontWeight: FontWeight.normal,
//                       fontSize: fontSizeTitle)),
//             ),
//           ),
//           Card(
//             elevation: 4,
//             shape:
//             RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
//             child: ClipRRect(
//               borderRadius: BorderRadius.circular(10),
//               child: Image.asset(
//                 'assets5/images5/shemai.jpeg',
//                 height: imageHeight,
//                 width: imageWidth,
//                 fit: BoxFit.cover,
//               ),
//             ),
//           ),
//           ListView.builder(
//               shrinkWrap: true,
//               physics: NeverScrollableScrollPhysics(),
//               itemCount: lunch.length,
//               itemBuilder: (context, index) {
//                 return ListTile(
//                   title: Text(lunch[index],
//                       style: TextStyle(
//                         fontSize: fontSizeText,
//                         color: isFoodItem(lunch[index])
//                             ? Colors.green.shade700
//                             : Colors.black,
//                         fontWeight: isFoodItem(lunch[index])
//                             ? FontWeight.bold
//                             : FontWeight.normal,
//                       )),
//                 );
//               }),
//           // DINNER
//           Align(
//             alignment: Alignment.centerLeft,
//             child: Transform.translate(
//               offset: Offset(padding, 0),
//               child: Text('DINNER',
//                   style: TextStyle(
//                       color: Colors.green.shade800,
//                       fontWeight: FontWeight.normal,
//                       fontSize: fontSizeTitle)),
//             ),
//           ),
//           Card(
//             elevation: 4,
//             shape:
//             RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
//             child: ClipRRect(
//               borderRadius: BorderRadius.circular(10),
//               child: Image.asset(
//                 'assets5/images5/regular.jpeg',
//                 height: imageHeight,
//                 width: imageWidth,
//                 fit: BoxFit.cover,
//               ),
//             ),
//           ),
//           ListView.builder(
//               shrinkWrap: true,
//               physics: NeverScrollableScrollPhysics(),
//               itemCount: dinner.length,
//               itemBuilder: (context, index) {
//                 return ListTile(
//                   title: Text(dinner[index],
//                       style: TextStyle(
//                         fontSize: fontSizeText,
//                         color: isFoodItem(dinner[index])
//                             ? Colors.green.shade700
//                             : Colors.black,
//                         fontWeight: isFoodItem(dinner[index])
//                             ? FontWeight.bold
//                             : FontWeight.normal,
//                       )),
//                 );
//               }),
//         ]),
//       ),
//     );
//   }
// }


import 'package:flutter/material.dart';
import  'package:cloud_firestore/cloud_firestore.dart';
class MondayChineseGutDiet extends StatefulWidget {
  const MondayChineseGutDiet ({super.key});

  @override
  State<MondayChineseGutDiet> createState() => _MondayChineseGutDietState();
}

class _MondayChineseGutDietState extends State<MondayChineseGutDiet> {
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
            .collection('mondaygutchina')
            .doc('AU9hz45Igr4xQaMwJEF6')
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



