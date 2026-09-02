// import 'package:flutter/material.dart';
//
// class tuesdaydiabetesjapan extends StatefulWidget {
//   const tuesdaydiabetesjapan({super.key});
//
//   @override
//   State<tuesdaydiabetesjapan> createState() => _tuesdaydiabetesjapanState();
// }
//
// class _tuesdaydiabetesjapanState extends State<tuesdaydiabetesjapan> {
//   final List<String> breakfast = [
//     "1 small bowl of Miso Soup",
//     "Calories: 50 kcal",
//     "Protein: 4 g",
//     "Carbs: 5 g",
//     "Fat: 1.5 g",
//     "Fiber: 1 g",
//     "1 whole Boiled Egg ",
//     "Calories: 70 kcal",
//     "Protein: 6 g",
//     "Carbs: 0.6 g",
//     "Fat: 5 g",
//     "Fiber: 0 g",
//     "½ medium of guava",
//     "Calories: 57 kcal",
//     "Protein: 1 g",
//     "Carbs: 12 g",
//     "Fat: 0.5 g",
//     "Fiber: 5 g",
//   ];
//
//   final List<String> lunch = [
//     "½ plate of Tofu Steak ",
//     "Calories: 160 kcal",
//     "Protein: 14 g",
// //     "Carbs: 4 g",
//     "Fat: 11 g",
//     "Fiber: 2 g",
//     "1 bowl of Stir-Fried Vegetables",
//     "Calories: 50 kcal",
//     "Protein: 3 g",
//     "Carbs: 8 g",
//     "Fat: 0.5 g",
//     "Fiber: 3 g",
//     "½ bowl of Brown Rice",
//     "Calories: 110 kcal",
//     "Protein: 2.5 g",
//     "Carbs: 23 g",
//     "Fat: 1 g",
//     "Fiber: 1.8 g",
//   ];
//
//   final List<String> dinner = [
//     "1 bowl of Soybean-Veg Stir-Fry",
//     "Calories: 180 kcal",
//     "Protein: 16 g",
//     "Carbs: 10 g",
//     "Fat: 6 g",
//     "Fiber: 5 g",
//     "1 bowl of Shirataki Noodles",
//     "Calories: 10 kcal",
//     "Protein: 1 g",
//     "Carbs: 2 g",
//     "Fat: 0 g",
//     "Fiber: 2 g",
//   ];
//
//   bool isFoodItem(String text) {
//     return !text.contains(':') && !text.toLowerCase().contains("calories");
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     // MediaQuery values same as Monday's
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
//           'Tuesday',
//           style: TextStyle(
//               fontWeight: FontWeight.bold,
//               fontSize: fontSizeTitle + 10,
//               color: Colors.green.shade800),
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
//                     fontSize: fontSizeTitle,
//                     fontWeight: FontWeight.normal,
//                     color: Colors.green.shade800),
//               ),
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
//             child: Transform.translate(
//               offset: Offset(padding, 0),
//               child: Text(
//                 'LUNCH',
//                 style: TextStyle(
//                     color: Colors.green.shade800,
//                     fontWeight: FontWeight.normal,
//                     fontSize: fontSizeTitle),
//               ),
//             ),
//           ),
//           Card(
//             elevation: 4,
//             shape:
//             RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
//             child: ClipRRect(
//               borderRadius: BorderRadius.circular(10),
//               child: Image.asset(
//                 'assets5/images5/rice.jpeg',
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
//             child: Transform.translate(
//               offset: Offset(padding, 0),
//               child: Text(
//                 'DINNER',
//                 style: TextStyle(
//                     color: Colors.green.shade800,
//                     fontWeight: FontWeight.normal,
//                     fontSize: fontSizeTitle),
//               ),
//             ),
//           ),
//           Card(
//             elevation: 4,
//             shape:
//             RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
//             child: ClipRRect(
//               borderRadius: BorderRadius.circular(10),
//               child: Image.asset(
//                 'assets5/images5/shirataki.jpg',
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

class tuesdaydiabetesjapan extends StatefulWidget {
  const tuesdaydiabetesjapan({super.key});

  @override
  State<tuesdaydiabetesjapan> createState() => _tuesdaydiabetesjapanState();
}

class _tuesdaydiabetesjapanState extends State<tuesdaydiabetesjapan> {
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
            .collection('tuesdaydiabetesjapan')
            .doc('FV6UJNZiU2UfyL7ScKWU')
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



