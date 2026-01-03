// import 'package:dharmayana/features/auth/components/commer_helper_widgets.dart';
// import 'package:flutter/material.dart';
// import '../components/state_card.dart';

// class SelectRegionPage extends StatelessWidget {
//   final VoidCallback onContinue;

//   const SelectRegionPage({super.key, required this.onContinue});

//   @override
//   Widget build(BuildContext context) {
//     return whiteContainer(
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           const Text(
//             "Select Your Native Region or\nTradition",
//             style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
//           ),

//           const SizedBox(height: 16),

//           Expanded(
//             child: SingleChildScrollView(
//               child: Column(
//                 children: [
//                   GridView.count(
//                     crossAxisCount: 2,
//                     childAspectRatio: 1.9,
//                     shrinkWrap: true,
//                     physics: const NeverScrollableScrollPhysics(),
//                     children: const [
//                       StateCard(title: "Uttar Pradesh", sub: "उत्तर प्रदेश"),
//                       StateCard(title: "Bihar", sub: "बिहार"),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//           ),

//           continueButton(onContinue),
//         ],
//       ),
//     );
//   }
// }
