import 'package:ecommerce/Reg_Page.dart';
import 'package:ecommerce/view_products.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

import 'main.dart';

class splash_screen extends StatefulWidget {
  const splash_screen({super.key});

  @override
  State<splash_screen> createState() => _splash_screenState();
}

class _splash_screenState extends State<splash_screen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    redirect();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: LottieBuilder.asset("assets/loading.json"),
      ),
    );
  }
  Future<void> redirect()
  async {
    await Future.delayed(Duration(seconds: 5));
    if(Preference.prefs!.getInt("user_id")!=null)
      // if(Preference.prefs!.getBool("isLogin")==true)
        {
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) {
        return ViewProducts();
      }));
    }
    else
    {
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) {
        return RegPage();
      }));
    }
  }
}
