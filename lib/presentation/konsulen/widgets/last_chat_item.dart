// import 'package:flutter/material.dart';
// import 'package:gap/gap.dart';
// import 'package:rasa_app/core/utils/extensions/build_context_ext.dart';
// import 'package:rasa_app/presentation/profile/domain/entities/user_model.dart';

// class LastChatItem extends StatelessWidget {
//   final int index;
//   final UserModel data;
//   const LastChatItem({super.key, required this.data, required this.index});

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         Container(
//           width: context.deviceHeight * 0.1,
//           height: context.deviceHeight * 0.1,
//           decoration: BoxDecoration(
//             color: Colors.grey.shade300,
//             borderRadius: BorderRadius.circular(20),
//           ),
//           child: const Icon(
//             Icons.person,
//             size: 40,
//             color: Colors.white,
//           ),
//         ),
//         Gap(8),
//         Text(
//           data[index].fullName ?? 'User ${index + 1}',
//           style: Theme.of(context).textTheme.bodyMedium?.copyWith(
//                 fontWeight: FontWeight.w500,
//                 color: Colors.white,
//               ),
//         )
//       ],
//     );
//   }
// }
