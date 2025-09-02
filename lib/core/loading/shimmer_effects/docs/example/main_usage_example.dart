// import 'package:flutter/material.dart';
//
// import '../../shimmer_config.dart';
//
// /// Main application entry point with comprehensive shimmer usage examples
// void main() {
//   runApp(const MyApp());
// }
//
// class MyApp extends StatelessWidget {
//   const MyApp({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return ShimmerEffects.theme(
//       child: MaterialApp(
//         title: 'Shimmer Effects Demo',
//         theme: ThemeData(primarySwatch: Colors.blue),
//         home: const HomePage(),
//       ),
//     );
//   }
// }
//
// class HomePage extends StatefulWidget {
//   const HomePage({super.key});
//
//   @override
//   State<HomePage> createState() => _HomePageState();
// }
//
// class _HomePageState extends State<HomePage> {
//   bool _isLoading = true;
//
//   @override
//   void initState() {
//     super.initState();
//     // Simulate data loading
//     Future.delayed(const Duration(seconds: 3), () {
//       setState(() {
//         _isLoading = false;
//       });
//     });
//   }
//
//   void _refreshData() {
//     setState(() {
//       _isLoading = true;
//     });
//
//     Future.delayed(const Duration(seconds: 2), () {
//       setState(() {
//         _isLoading = false;
//       });
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Shimmer Effects Demo'),
//         actions: [
//           IconButton(
//             icon: const Icon(Icons.refresh),
//             onPressed: _refreshData,
//             tooltip: 'Refresh data',
//           ),
//         ],
//       ),
//       body: ListView(
//         padding: const EdgeInsets.all(16),
//         children: [
//           // Default ListView Example
//           _buildSectionTitle('Default ListView'),
//           ShimmerEffects.listviewDefault(
//             isLoading: _isLoading,
//             itemCount: 3,
//             child: ListView.builder(
//               shrinkWrap: true,
//               physics: const NeverScrollableScrollPhysics(),
//               itemCount: 3,
//               itemBuilder: (context, index) => ListTile(
//                 title: Text('Item ${index + 1}'),
//                 subtitle: Text('Subtitle ${index + 1}'),
//               ),
//             ),
//           ),
//
//           const SizedBox(height: 24),
//
//           // Complex Cards Example
//           _buildSectionTitle('Complex Cards'),
//           ShimmerEffects.complexCards(
//             isLoading: _isLoading,
//             itemCount: 2,
//             child: Column(
//               children: [
//                 _buildExampleCard('Card 1'),
//                 _buildExampleCard('Card 2'),
//               ],
//             ),
//           ),
//
//           const SizedBox(height: 24),
//
//           // Paragraphs Example
//           _buildSectionTitle('Text Paragraphs'),
//           ShimmerEffects.paragraphs(
//             isLoading: _isLoading,
//             paragraphCount: 2,
//             linesPerParagraph: 3,
//             child: const Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   'This is actual content that appears when loading is complete.',
//                   style: TextStyle(fontSize: 16),
//                 ),
//                 SizedBox(height: 16),
//                 Text(
//                   'Another paragraph of meaningful content that replaces the shimmer effect.',
//                   style: TextStyle(fontSize: 16),
//                 ),
//               ],
//             ),
//           ),
//
//           const SizedBox(height: 24),
//
//           // Custom Effect Example
//           _buildSectionTitle('Custom Gradient Effect'),
//           ShimmerEffects.customEffect(
//             isLoading: _isLoading,
//             customGradient: const LinearGradient(
//               colors: [Colors.purple, Colors.pink, Colors.purple],
//             ),
//             child: const Center(
//               child: CircleAvatar(
//                 radius: 50,
//                 backgroundColor: Colors.purple,
//                 child: Icon(Icons.person, size: 40, color: Colors.white),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildSectionTitle(String title) {
//     return Padding(
//       padding: const EdgeInsets.only(bottom: 12),
//       child: Text(
//         title,
//         style: const TextStyle(
//           fontSize: 18,
//           fontWeight: FontWeight.bold,
//           color: Colors.blue,
//         ),
//       ),
//     );
//   }
//
//   Widget _buildExampleCard(String title) {
//     return Card(
//       margin: const EdgeInsets.only(bottom: 12),
//       child: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
//             const SizedBox(height: 8),
//             const Text(
//                 'This is example card content that appears when loading is complete.'),
//           ],
//         ),
//       ),
//     );
//   }
// }
