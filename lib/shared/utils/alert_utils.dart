// import 'package:flushbar/flushbar.dart';
// import 'package:flutter/material.dart';

// class AlertUtils {
//   static void notifySuccess({required BuildContext context, String? message}) {
//     return AlertUtils.notify(
//       context: context,
//       message: message!,
//       color: Theme.of(context).primaryColor,
//       icon: Icons.check,
//       iconColor: Theme.of(context).primaryColor,
//     );
//   }

//   static void notifyError({BuildContext? context, String? message, String title = 'Erro'}) {
//     return AlertUtils.notify(
//       context: context!,
//       title: title,
//       message: message!,
//       color: Theme.of(context).errorColor,
//       icon: Icons.error,
//       iconColor: Theme.of(context).errorColor,
//     );
//   }

//   static void notify({
//     BuildContext? context,
//     String? title,
//     IconData? icon,
//     String? message,
//     Color? color,
//     Color? iconColor,
//     int duration = 3,
//   }) {
//     Flushbar(
//       margin: const EdgeInsets.all(8.0),
//       titleText: Row(
//         children: <Widget>[
//           Icon(
//             icon,
//             color: color,
//           ),
//           const SizedBox(width: 8.0),
//           Text(
//             (title ?? ''),
//             style: const TextStyle(color: Colors.white),
//           ),
//         ],
//       ),
//       message: (message ?? ''),
//       duration: Duration(seconds: duration),
//       leftBarIndicatorColor: color,
//       animationDuration: const Duration(milliseconds: 400),
//     ).show(context);
//   }

//   static Flushbar notifyLoading({
//     BuildContext? context,
//     String? title,
//     String? message,
//   }) {
//     return Flushbar(
//       margin: const EdgeInsets.all(8.0),
//       titleText: Row(
//         children: <Widget>[
//           const SizedBox(
//             width: 16.0,
//             height: 16.0,
//             child: CircularProgressIndicator(
//               valueColor: AlwaysStoppedAnimation<Color>(Colors.grey),
//               strokeWidth: 3.0,
//             ),
//           ),
//           const SizedBox(width: 8.0),
//           Text(
//             (title ?? ''),
//             style: const TextStyle(color: Colors.white),
//           ),
//         ],
//       ),
//       leftBarIndicatorColor: Colors.grey,
//       message: (message ?? ''),
//       isDismissible: false,
//       animationDuration: const Duration(milliseconds: 400),
//     );
//   }
// }
