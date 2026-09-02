// import 'package:flutter/material.dart';
//
// class fridaydiabetesjapan extends StatefulWidget {
//   const fridaydiabetesjapan({super.key});
//
//   @override
//   State<fridaydiabetesjapan> createState() => _fridaydiabetesjapanState();
// }
//
// class _fridaydiabetesjapanState extends State<fridaydiabetesjapan> {
//   final List<String> breakfast = [
//     "1 bowl of Oatmeal with Soy Milk",
//     "Calories: 150 kcal",
//     "Protein: 6 g",
//     "Carbs: 22 g",
//     "Fat: 5 g",
//     "Fiber: 3 g",
//     "1 Boiled Egg",
//     "Calories: 70 kcal",
//     "Protein: 6 g",
//     "Carbs: 0.6 g",
//     "Fat: 5 g",
//     "Fiber: 0 g",
//     "½ Papaya (medium)",
//     "Calories: 55 kcal",
//     "Protein: 0.5 g",
//     "Carbs: 14 g",
//     "Fat: 0.2 g",
//     "Fiber: 2.5 g",
//   ];
//
//   final List<String> lunch = [
//     "1 bowl of Grilled Salmon",
//     "Calories: 200 kcal",
//     "Protein: 22 g",
//     "Carbs: 0 g",
//     "Fat: 13 g",
//     "Fiber: 0 g",
//     "1 bowl of Kinpira Gobo (burdock & carrot)",
//     "Calories: 70 kcal",
//     "Protein: 2 g",
//     "Carbs: 10 g",
//     "Fat: 3 g",
//     "Fiber: 3 g",
//     "½ bowl of Mixed Grain Rice",
//     "Calories: 120 kcal",
//     "Protein: 3 g",
//     "Carbs: 24 g",
//     "Fat: 1 g",
//     "Fiber: 2 g",
//   ];
//
//   final List<String> dinner = [
//     "1 bowl of Tofu and Seaweed Soup",
//     "Calories: 90 kcal",
//     "Protein: 7 g",
//     "Carbs: 4 g",
//     "Fat: 5 g",
//     "Fiber: 1 g",
//     "1 bowl of Stir-Fried Bok Choy with Garlic",
//     "Calories: 60 kcal",
//     "Protein: 2 g",
//     "Carbs: 6 g",
//     "Fat: 3 g",
//     "Fiber: 2.5 g",
//   ];
//
//   bool isFoodItem(String text) {
//     return !text.contains(':') && !text.toLowerCase().contains("calories");
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     // MediaQuery values same as Thursday's
//     final screenWidth = MediaQuery.of(context).size.width;
//     final screenHeight = MediaQuery.of(context).size.height;
//     final imageWidth = screenWidth * 0.4;
//     final imageHeight = screenHeight * 0.25;
//     final padding = screenWidth * 0.04;
//     final fontSizeTitle = screenWidth * 0.05;
//     final fontSizeText = screenWidth * 0.04;
//
//     return Scaffold(
//         appBar: AppBar(
//           title: Text('Friday',
//               style: TextStyle(
//                   fontWeight: FontWeight.bold,
//                   fontSize: fontSizeTitle + 10,
//                   color: Colors.green.shade800)),
//         ),
//         body: SingleChildScrollView(
//             child: Column(children: [
//               Padding(
//                 padding: EdgeInsets.all(padding),
//                 child: Align(
//                   alignment: Alignment.centerLeft,
//                   child: Text('BREAKFAST',
//                       style: TextStyle(
//                           fontSize: fontSizeTitle,
//                           fontWeight: FontWeight.normal,
//                           color: Colors.green.shade800)),
//                 ),
//               ),
//               Card(
//                 elevation: 4,
//                 shape:
//                 RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
//                 child: ClipRRect(
//                   borderRadius: BorderRadius.circular(10),
//                   child: Image.asset(
//                     'assets5/images5/wasabi.jpeg',
//                     height: imageHeight,
//                     width: imageWidth,
//                     fit: BoxFit.cover,
//                   ),
//                 ),
//               ),
//               ListView.builder(
//                   shrinkWrap: true,
//                   physics: NeverScrollableScrollPhysics(),
//                   itemCount: breakfast.length,
//                   itemBuilder: (context, index) {
//                     return ListTile(
//                       title: Text(breakfast[index],
//                           style: TextStyle(
//                             fontSize: fontSizeText,
//                             color: isFoodItem(breakfast[index])
//                                 ? Colors.green.shade700
//                                 : Colors.black,
//                             fontWeight: isFoodItem(breakfast[index])
//                                 ? FontWeight.bold
//                                 : FontWeight.normal,
//                           )),
//                     );
//                   }),
//               Align(
//                 alignment: Alignment.centerLeft,
//                 child: Transform.translate(
//                   offset: Offset(padding, 0),
//                   child: Text('LUNCH',
//                       style: TextStyle(
//                           color: Colors.green.shade800,
//                           fontWeight: FontWeight.normal,
//                           fontSize: fontSizeTitle)),
//                 ),
//               ),
//               Card(
//                 elevation: 4,
//                 shape:
//                 RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
//                 child: ClipRRect(
//                   borderRadius: BorderRadius.circular(10),
//                   child: Image.asset(
//                     'assets6/images6/b.jpeg',
//                     height: imageHeight,
//                     width: imageWidth,
//                     fit: BoxFit.cover,
//                   ),
//                 ),
//               ),
//               ListView.builder(
//                   shrinkWrap: true,
//                   physics: NeverScrollableScrollPhysics(),
//                   itemCount: lunch.length,
//                   itemBuilder: (context, index) {
//                     return ListTile(
//                       title: Text(lunch[index],
//                           style: TextStyle(
//                             fontSize: fontSizeText,
//                             color: isFoodItem(lunch[index])
//                                 ? Colors.green.shade700
//                                 : Colors.black,
//                             fontWeight: isFoodItem(lunch[index])
//                                 ? FontWeight.bold
//                                 : FontWeight.normal,
//                           )),
//                     );
//                   }),
//               Align(
//                 alignment: Alignment.centerLeft,
//                 child: Transform.translate(
//                   offset: Offset(padding, 0),
//                   child: Text('DINNER',
//                       style: TextStyle(
//                           color: Colors.green.shade800,
//                           fontWeight: FontWeight.normal,
//                           fontSize: fontSizeTitle)),
//                 ),
//               ),
//               Card(
//                 elevation: 4,
//                 shape:
//                 RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
//                 child: ClipRRect(
//                   borderRadius: BorderRadius.circular(10),
//                   child: Image.asset(
//                     'assets6/images6/clon.jpeg',
//                     height: imageHeight,
//                     width: imageWidth,
//                     fit: BoxFit.cover,
//                   ),
//                 ),
//               ),
//               ListView.builder(
//                   shrinkWrap: true,
//                   physics: NeverScrollableScrollPhysics(),
//                   itemCount: dinner.length,
//                   itemBuilder: (context, index) {
//                     return ListTile(
//                       title: Text(dinner[index],
//                           style: TextStyle(
//                             fontSize: fontSizeText,
//                             color: isFoodItem(dinner[index])
//                                 ? Colors.green.shade700
//                                 : Colors.black,
//                             fontWeight: isFoodItem(dinner[index])
//                                 ? FontWeight.bold
//                                 : FontWeight.normal,
//                           )),
//                     );
//                   }),
//             ])));
//   }
//
//
//
//
//
// }

import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
class fridaydiabetesjapan extends StatefulWidget {
  const fridaydiabetesjapan({super.key});

  @override
  State<fridaydiabetesjapan> createState() => _fridaydiabetesjapanState();
}

class _fridaydiabetesjapanState extends State<fridaydiabetesjapan> {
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
            .collection('fridaydiabetesjapan')
            .doc('r4GEjCM8Hvf7t6l5kQMI')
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






