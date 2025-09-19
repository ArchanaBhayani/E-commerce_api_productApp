import 'dart:convert';

import 'package:ecommerce/Reg_Page.dart';
import 'package:ecommerce/main.dart';
import 'package:ecommerce/view_products.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:http/http.dart' as http;


class Login_page extends StatefulWidget {
  Login_page({super.key});

  @override
  State<Login_page> createState() => _Login_pageState();
}

class _Login_pageState extends State<Login_page> {

  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();

  void initState() {
    super.initState();

  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            'assets/images/bg11.jpeg',
            fit: BoxFit.cover,
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Welcome',
                style: TextStyle(
                  fontSize: 30,
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 10),
              Container(
                margin: EdgeInsets.all(10),
                child: TextField(
                  controller: email,
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.black54,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12.0),
                    ),
                    hintText: 'Enter Email',
                    hintStyle: TextStyle(color: Colors.white70),
                  ),
                  style: TextStyle(color: Colors.white),
                ),
              ),
              SizedBox(height: 20),
              Container(
                margin: EdgeInsets.all(10),
                child: TextField(
                  controller: password,
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.black54,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12.0),
                    ),
                    hintText: 'Enter Password',
                    hintStyle: TextStyle(color: Colors.white70),
                  ),
                  style: TextStyle(color: Colors.white),
                ),
              ),
              SizedBox(height: 20),
              InkWell(
                onTap: (){
                  login(email.text, password.text).then((value) {
                    print("Login response: $value");
                    // print("Result = ${value['result']}");
                    if(value['result']==1)
                    {
                      print("values=${value['userdata']['ID']}");
                      int id = int.parse(value['userdata']['ID']);
                      Preference.prefs!.setInt("user_id", id);
                      print("pref = ${Preference.prefs!.getInt("user_id")}");
                      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context){
                        return ViewProducts();
                      }));
                    }
                    else
                      {
                        Fluttertoast.showToast(
                            msg: "Invalid email or Password",
                            toastLength: Toast.LENGTH_LONG,
                            gravity: ToastGravity.CENTER,
                            timeInSecForIosWeb: 1,
                            backgroundColor: Colors.black54,
                            textColor: Colors.white,
                            fontSize: 16.0
                        );
                      }
                  },);
                },
                child: Text(
                  "Submit",
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              InkWell(
                onTap: (){
                  Navigator.pushReplacement(context, MaterialPageRoute(builder: (context){
                    return RegPage();
                  }));
                },
                child: Container(
                  margin: EdgeInsets.all(10),
                  child: Text(
                    'If you want not Sign in Go Login Page',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          )
        ],
      ),
    );
  }

  Future<Map> login(String email, String password)
  async {
    var baseUrl = Uri.parse("http://10.0.2.2/products/Login.php");
    var res = await http.post(baseUrl, body: {
      'email': email,
      'password': password,
    });

    Map data = jsonDecode(res.body);
    if(data['result']==1)
    {
      print("Login successful");
    }
    else
    {
      print("Login failed: ${data['message']}");
    }
    return data;
  }
}
