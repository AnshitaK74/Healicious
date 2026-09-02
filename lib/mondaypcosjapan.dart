// import 'package:flutter/material.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
//
// class mondaypcosjapan extends StatefulWidget {
//   const mondaypcosjapan({super.key});
//
//   @override
//   State<mondaypcosjapan> createState() => _mondaypcosjapanState();
// }
//
// class _mondaypcosjapanState extends State<mondaypcosjapan> {
//   final List<String> breakfast = [
//     "2 miso peanut butter toast",
//     "Calories:210-230 kcal",
//     "Carbohydrates:17-22 g",
//     "Protein:7-9 g",
//     "Fats:13-15 g",
//     "Fibre:3-5 g",
//     "1 cup green tea",
//     "Calories:2 kcal",
//     "Carbohydrates:0.5 g",
//     "Protein:0 g",
//     "Fats:0 g",
//     "Fibre:0 g",
//   ];
//
//   final List<String> lunch = [
//     "1 large bowl teriyaki  chicken bowl",
//     "Calories:550 kcal",
//     "Carbohydrates:35 g",
//     "Protein:40 g",
//     "Fats:15 g",
//     "Fibre:6 g",
//     "sodium:700 mg",
//     "1 small bowl edamame with salt",
//     "Calories:120 kcal",
//     "Carbohydrates:9 g",
//     "Protein:9 g",
//     "Fats:15 g",
//     "Fibre:4 g",
//     "sodium:30-40 mg",
//   ];
//
//   final List<String> dinner = [
//     "1 large bowl of Chicken & Vegetable Hotpot",
//     "Calories: 220 kcal",
//     "Protein: 25 g",
//     "Carbs: 10 g",
//     "Fat: 8 g",
//     "Fiber: 3 g",
//   ];
//   Future<void> uploadMondayData() async {
//     await FirebaseFirestore.instance
//         .collection('pcos_japan')
//         .doc('monday')
//         .set({
//       'breakfast': breakfast,
//       'lunch': lunch,
//       'dinner': dinner,
//     });
//
//     print("Data uploaded to Firestore");
//   }
//
//   @override
//   void initState() {
//     super.initState();
//     uploadMondayData(); // runs once when screen opens
//   }
//
//   bool isFoodItem(String text) {
//     return !text.contains(':') && !text.toLowerCase().contains("calories");
//   }
//
//   @override
//   Widget build(BuildContext context) {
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
//         child: Column(
//           children: [
//             Padding(
//               padding: EdgeInsets.all(padding),
//               child: Align(
//                 alignment: Alignment.centerLeft,
//                 child: Text(
//                   'BREAKFAST',
//                   style: TextStyle(
//                       fontSize: fontSizeTitle,
//                       fontWeight: FontWeight.normal,
//                       color: Colors.green.shade800),
//                 ),
//               ),
//             ),
//             Column(
//               children: [
//                 Card(
//                   elevation: 4,
//                   shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(10)),
//                   child: ClipRRect(
//                     borderRadius: BorderRadius.circular(10),
//                     child: Image.asset(
//                       'assets5/images5/n.jpeg',
//                       height: imageHeight,
//                       width: imageWidth,
//                       fit: BoxFit.cover,
//                     ),
//                   ),
//                 ),
//                 ListView.builder(
//                   shrinkWrap: true,
//                   physics: NeverScrollableScrollPhysics(),
//                   itemCount: breakfast.length,
//                   itemBuilder: (context, index) {
//                     return ListTile(
//                       title: Text(
//                         breakfast[index],
//                         style: TextStyle(
//                           fontSize: fontSizeText,
//                           color: isFoodItem(breakfast[index])
//                               ? Colors.green.shade700
//                               : Colors.black,
//                           fontWeight: isFoodItem(breakfast[index])
//                               ? FontWeight.bold
//                               : FontWeight.normal,
//                         ),
//                       ),
//                     );
//                   },
//                 ),
//                 Align(
//                   alignment: Alignment.centerLeft,
//                   child: Transform.translate(
//                     offset: Offset(padding, 0),
//                     child: Text(
//                       'LUNCH',
//                       style: TextStyle(
//                           color: Colors.green.shade800,
//                           fontWeight: FontWeight.normal,
//                           fontSize: fontSizeTitle),
//                     ),
//                   ),
//                 ),
//                 Column(
//                   children: [
//                     Card(
//                       elevation: 4,
//                       shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(10)),
//                       child: ClipRRect(
//                         borderRadius: BorderRadius.circular(10),
//                         child: Image.asset(
//                           'assets5/images5/ttt.webp',
//                           height: imageHeight,
//                           width: imageWidth,
//                           fit: BoxFit.cover,
//                         ),
//                       ),
//                     )
//                   ],
//                 ),
//                 ListView.builder(
//                   shrinkWrap: true,
//                   physics: NeverScrollableScrollPhysics(),
//                   itemCount: lunch.length,
//                   itemBuilder: (context, index) {
//                     return ListTile(
//                       title: Text(
//                         lunch[index],
//                         style: TextStyle(
//                           fontSize: fontSizeText,
//                           color: isFoodItem(lunch[index])
//                               ? Colors.green.shade700
//                               : Colors.black,
//                           fontWeight: isFoodItem(lunch[index])
//                               ? FontWeight.bold
//                               : FontWeight.normal,
//                         ),
//                       ),
//                     );
//                   },
//                 ),
//                 Align(
//                   alignment: Alignment.centerLeft,
//                   child: Transform.translate(
//                     offset: Offset(padding, 0),
//                     child: Text(
//                       'DINNER',
//                       style: TextStyle(
//                           color: Colors.green.shade800,
//                           fontWeight: FontWeight.normal,
//                           fontSize: fontSizeTitle),
//                     ),
//                   ),
//                 ),
//                 Column(
//                   children: [
//                     Card(
//                       elevation: 4,
//                       shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(10)),
//                       child: ClipRRect(
//                         borderRadius: BorderRadius.circular(10),
//                         child: Image.asset(
//                           'assets5/images5/cc.jpg',
//                           height: imageHeight,
//                           width: imageWidth,
//                           fit: BoxFit.cover,
//                         ),
//                       ),
//                     )
//                   ],
//                 ),
//                 ListView.builder(
//                   shrinkWrap: true,
//                   physics: NeverScrollableScrollPhysics(),
//                   itemCount: dinner.length,
//                   itemBuilder: (context, index) {
//                     return ListTile(
//                       title: Text(
//                         dinner[index],
//                         style: TextStyle(
//                           fontSize: fontSizeText,
//                           color: isFoodItem(dinner[index])
//                               ? Colors.green.shade600
//                               : Colors.black,
//                           fontWeight: isFoodItem(dinner[index])
//                               ? FontWeight.bold
//                               : FontWeight.normal,
//                         ),
//                       ),
//                     );
//                   },
//                 )
//               ],
//             )
//           ],
//         ),
//       ),
//     );
//   }
// }



import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class mondaypcosjapan extends StatefulWidget {
  const mondaypcosjapan({super.key});

  @override
  State<mondaypcosjapan> createState() => _mondaypcosjapanState();
}

class _mondaypcosjapanState extends State<mondaypcosjapan> {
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
            .collection('mondaypcosjapan')
            .doc('JVt09ZpA8XYqsZ66Q0xI')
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