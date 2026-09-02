// import 'package:flutter/material.dart';
//
// class tuesdaypcosthai extends StatefulWidget {
//   const tuesdaypcosthai({super.key});
//
//   @override
//   State<tuesdaypcosthai> createState() => _tuesdaypcosthaiState();
// }
//
// class _tuesdaypcosthaiState extends State<tuesdaypcosthai> {
//   final List<String> breakfast = [
//     "1 bowl of Thai coconut chia pudding with mango",
//     "Calories: 250 kcal",
//     "Carbohydrates: 30 g",
//     "Protein: 5 g",
//     "Fats: 12 g",
//     "Fibre: 8 g",
//     "1 cup green tea",
//     "Calories: 2 kcal",
//     "Carbohydrates: 0.5 g",
//     "Protein: 0 g",
//     "Fats: 0 g",
//     "Fibre: 0 g",
//     "1 apple",
//     "Calories: 95 kcal",
//     "Carbohydrates: 25 g",
//     "Protein: 0 g",
//     "Fats: 0 g",
//     "Fibre: 4 g"
//   ];
//
//   final List<String> lunch = [
//     "1 bowl of Thai basil chicken (with tofu option)",
//     "Calories: 350 kcal",
//     "Carbohydrates: 20 g",
//     "Protein: 35 g",
//     "Fats: 15 g",
//     "Fibre: 4 g",
//     "1 small serving of jasmine rice",
//     "Calories: 130 kcal",
//     "Carbohydrates: 28 g",
//     "Protein: 2 g",
//     "Fats: 0 g",
//     "Fibre: 1 g",
//     "1 cup Thai cucumber salad",
//     "Calories: 100 kcal",
//     "Carbohydrates: 10 g",
//     "Protein: 2 g",
//     "Fats: 6 g",
//     "Fibre: 3 g"
//   ];
//
//   final List<String> dinner = [
//     "1 bowl of Thai shrimp soup (Tom Yum)",
//     "Calories: 200 kcal",
//     "Carbohydrates: 12 g",
//     "Protein: 25 g",
//     "Fats: 7 g",
//     "Fibre: 2 g",
//     "1 small serving of sautéed spinach with garlic",
//     "Calories: 80 kcal",
//     "Carbohydrates: 5 g",
//     "Protein: 4 g",
//     "Fats: 6 g",
//     "Fibre: 3 g"
//   ];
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
//         appBar: AppBar(
//           title: Text(
//             'Tuesday',
//             style: TextStyle(
//                 fontWeight: FontWeight.bold,
//                 fontSize: fontSizeTitle + 10,
//                 color: Colors.green.shade800),
//           ),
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
//               Column(children: [
//                 Card(
//                   elevation: 4,
//                   shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(10)),
//                   child: ClipRRect(
//                     borderRadius: BorderRadius.circular(10),
//                     child: Image.asset(
//                       'assets20/images20/j.jpeg',
//                       height: imageHeight,
//                       width: imageWidth,
//                       fit: BoxFit.cover,
//                     ),
//                   ),
//                 ),
//                 ListView.builder(
//                     shrinkWrap: true,
//                     physics: NeverScrollableScrollPhysics(),
//                     itemCount: breakfast.length,
//                     itemBuilder: (context, index) {
//                       return ListTile(
//                         title: Text(breakfast[index],
//                             style: TextStyle(
//                               fontSize: fontSizeText,
//                               color: isFoodItem(breakfast[index])
//                                   ? Colors.green.shade700
//                                   : Colors.black,
//                               fontWeight: isFoodItem(breakfast[index])
//                                   ? FontWeight.bold
//                                   : FontWeight.normal,
//                             )),
//                       );
//                     }),
//                 Align(
//                   alignment: Alignment.centerLeft,
//                   child: Transform.translate(
//                     offset: Offset(padding, 0),
//                     child: Text('LUNCH',
//                         style: TextStyle(
//                             color: Colors.green.shade800,
//                             fontWeight: FontWeight.normal,
//                             fontSize: fontSizeTitle)),
//                   ),
//                 ),
//                 Card(
//                   elevation: 4,
//                   shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(10)),
//                   child: ClipRRect(
//                     borderRadius: BorderRadius.circular(10),
//                     child: Image.asset(
//                       'assets20/images20/i.jpeg',
//                       height: imageHeight,
//                       width: imageWidth,
//                       fit: BoxFit.cover,
//                     ),
//                   ),
//                 ),
//                 ListView.builder(
//                     shrinkWrap: true,
//                     physics: NeverScrollableScrollPhysics(),
//                     itemCount: lunch.length,
//                     itemBuilder: (context, index) {
//                       return ListTile(
//                         title: Text(lunch[index],
//                             style: TextStyle(
//                               fontSize: fontSizeText,
//                               color: isFoodItem(lunch[index])
//                                   ? Colors.green.shade700
//                                   : Colors.black,
//                               fontWeight: isFoodItem(lunch[index])
//                                   ? FontWeight.bold
//                                   : FontWeight.normal,
//                             )),
//                       );
//                     }),
//                 Align(
//                   alignment: Alignment.centerLeft,
//                   child: Transform.translate(
//                     offset: Offset(padding, 0),
//                     child: Text('DINNER',
//                         style: TextStyle(
//                             color: Colors.green.shade800,
//                             fontWeight: FontWeight.normal,
//                             fontSize: fontSizeTitle)),
//                   ),
//                 ),
//                 Card(
//                   elevation: 4,
//                   shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(10)),
//                   child: ClipRRect(
//                     borderRadius: BorderRadius.circular(10),
//                     child: Image.asset(
//                       'assets20/images20/h.jpeg',
//                       height: imageHeight,
//                       width: imageWidth,
//                       fit: BoxFit.cover,
//                     ),
//                   ),
//                 ),
//                 ListView.builder(
//                     shrinkWrap: true,
//                     physics: NeverScrollableScrollPhysics(),
//                     itemCount: dinner.length,
//                     itemBuilder: (context, index) {
//                       return Padding(
//                         padding: EdgeInsets.all(2),
//                         child: ListTile(
//                             title: Text(dinner[index],
//                                 style: TextStyle(
//                                   fontSize: fontSizeText,
//                                   color: isFoodItem(dinner[index])
//                                       ? Colors.green.shade600
//                                       : Colors.black,
//                                   fontWeight: isFoodItem(dinner[index])
//                                       ? FontWeight.bold
//                                       : FontWeight.normal,
//                                 ))),
//                       );
//                     }),
//               ])
//             ])));
//   }
// }


import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class tuesdaypcosthai extends StatefulWidget {
  const tuesdaypcosthai({super.key});

  @override
  State<tuesdaypcosthai> createState() => _tuesdaypcosthaiState();
}

class _tuesdaypcosthaiState extends State<tuesdaypcosthai> {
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
            .collection('tuesdaypcosthai')
            .doc('NgnJMJGGD2EGjoZCTWzn')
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



