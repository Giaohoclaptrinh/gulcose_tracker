// import 'package:flutter/material.dart';
// import 'package:glucose_tracker/pages/register_page.dart';
// import 'package:glucose_tracker/services/auth_service.dart';
// import 'package:glucose_tracker/pages/home_page.dart';
//
// class LoginPage extends StatefulWidget {
//   const LoginPage({super.key});
//
//   @override
//   State<LoginPage> createState() => _LoginPageState();
// }
//
// class _LoginPageState extends State<LoginPage> {
//   final emailController = TextEditingController();
//   final passwordController = TextEditingController();
//
//   bool isLoading = false;
//
//   void _login() async {
//     setState(() => isLoading = true);
//     try {
//       final user = await AuthServices.signInWithEmail(
//         emailController.text.trim(),
//         passwordController.text.trim(),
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
//       appBar: AppBar(title: const Text("Đăng nhập")),
//       body: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           children: [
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
//               onPressed: isLoading ? null : _login,
//               child: isLoading
//                   ? const CircularProgressIndicator()
//                   : const Text('Đăng nhập'),
//             ),
//             const SizedBox(height: 10),
//             TextButton(
//               onPressed: () {
//                 Navigator.push(context,
//                   MaterialPageRoute(builder: (_) => const RegisterPage()),
//                 );
//               },
//               child: const Text("Chưa có tài khoản? Đăng ký"),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
