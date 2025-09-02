// // File: lib/features/area/ui/screens/area_screen.dart
// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
//
// import '../../logic/provider/area_provider.dart';
// import '../../logic/viewmodel/area_viewmodel.dart';
// import '../widgets/area_tab_widget.dart';
//
// class AreaScreen extends StatefulWidget {
//   const AreaScreen({super.key});
//
//   @override
//   State<AreaScreen> createState() => _AreaScreenState();
// }
//
// class _AreaScreenState extends State<AreaScreen> {
//   late AreaViewModel _viewModel;
//
//   @override
//   void initState() {
//     super.initState();
//     final areaProvider = Provider.of<AreaProvider>(context, listen: false);
//     _viewModel = AreaViewModel(areaProvider);
//     _viewModel.loadAreas();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('Select Area')),
//       body: Column(
//         children: [
//           const Padding(
//             padding: EdgeInsets.all(8.0),
//             child: AreaTabWidget(isTop: true),
//           ),
//           Expanded(
//             child: Center(
//               child: Consumer<AreaProvider>(
//                 builder: (context, provider, child) {
//                   return Text(
//                     provider.selectedArea != null
//                         ? 'Selected Area: ${provider.selectedArea!.areaName ?? "Unknown"}'
//                         : 'No area selected',
//                   );
//                 },
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
