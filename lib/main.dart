import 'package:ecommerce/Login_page.dart';
import 'package:ecommerce/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  Preference.initPrefs();

  runApp(
      MaterialApp(
        debugShowCheckedModeBanner: false,
    home: splash_screen(),
  ));
}

// class HomePage extends StatefulWidget {
//   const HomePage({super.key});
//
//   @override
//   State<HomePage> createState() => _HomePageState();
// }
//
// class _HomePageState extends State<HomePage> {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: SafeArea(child: Center(
//         child: ElevatedButton(onPressed: () async {
//
//           register();
//         }, child: Text("Button")),
//       )),
//     );
//   }
//
//   Future<void> register()
//   async {
//     var baseUrl = Uri.parse("http://10.0.2.2/products/Register.php");
//     var res = await http.post(baseUrl,body: {
//       'name':'admin1',
//       'email':'admin1@gmail.com',
//       'password':'123'
//     });
//
//     Map data = jsonDecode(res.body);
//
//     print("Res = ${data['result']}");
//   }
//
// }
class Preference
{
  static SharedPreferences? prefs;
  static Future<void> initPrefs()
  async {
    prefs = await SharedPreferences.getInstance();
  }
}