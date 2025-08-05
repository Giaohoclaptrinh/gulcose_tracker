// import 'package:flutter/material.dart';
// import 'package:glucose_tracker/services/auth_service.dart';
// import 'package:glucose_tracker/pages/home_page.dart';
//
// class RegisterPage extends StatefulWidget {
//   const RegisterPage({super.key});
//
//   @override
//   State<RegisterPage> createState() => _RegisterPageState();
// }
//
// class _RegisterPageState extends State<RegisterPage> {
//   final emailController = TextEditingController();
//   final passwordController = TextEditingController();
//   final displayNameController = TextEditingController();
//
//   bool isLoading = false;
//
//   void _register() async {
//     setState(() => isLoading = true);
//     try {
//       final user = await AuthServices.signUpWithEmail(
//         emailController.text.trim(),
//         passwordController.text.trim(),
//         displayNameController.text.trim(),
//       );
//       if (user != null) {
//         Navigator.pushReplacement(
//           context,
//           MaterialPageRoute(builder: (_) => const GlucoseHomePage()),
//         );
//       }
//     } catch (e) {
//       _showError(e.toString());
//     } finally {
//       setState(() => isLoading = false);
//     }
//   }
//
//   void _showError(String message) {
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(content: Text(message)),
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("Đăng ký")),
//       body: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           children: [
//             TextField(
//               controller: displayNameController,
//               decoration: const InputDecoration(labelText: 'Họ và tên'),
//             ),
//             const SizedBox(height: 12),
//             TextField(
//               controller: emailController,
//               decoration: const InputDecoration(labelText: 'Email'),
//             ),
//             const SizedBox(height: 12),
//             TextField(
//               controller: passwordController,
//               obscureText: true,
//               decoration: const InputDecoration(labelText: 'Mật khẩu'),
//             ),
//             const SizedBox(height: 20),
//             ElevatedButton(
//               onPressed: isLoading ? null : _register,
//               child: isLoading
//                   ? const CircularProgressIndicator()
//                   : const Text('Đăng ký'),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
