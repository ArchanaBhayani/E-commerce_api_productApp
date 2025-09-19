import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:image_picker/image_picker.dart';
import 'package:http/http.dart' as http;

class AddProduct extends StatefulWidget {
   void Function(String) onSave;
   int? productId;
   String? imagePath;
   TextEditingController proName;
   TextEditingController proDes;
   TextEditingController proPrize;

  AddProduct({this.productId, this.imagePath, required this.proName, required this.proDes, required this.proPrize, required this.onSave, super.key,});

  @override
  State<AddProduct> createState() => _AddProductState();
}

class _AddProductState extends State<AddProduct> {
  ImagePicker picker = ImagePicker();
  XFile? myImg;
  String? imgPath;

  @override
  void initState() {
    super.initState();

    print("path = ${imgPath}");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            'assets/images/bh.jpg',
            fit: BoxFit.cover,
          ),
          SingleChildScrollView(
            padding: EdgeInsets.all(20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  widget.productId == null ? 'Add Product' : 'Update Product',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                InkWell(
                  onTap: () async {
                    myImg=await picker.pickImage(source: ImageSource.gallery);
                    if(myImg!=null) {
                      setState(() {
                        imgPath = myImg!.path;
                      });
                    }
                  },
                  child: CircleAvatar(
                    radius: 70,
                    backgroundImage: (imgPath!=null)?FileImage(File(imgPath!)):widget.imagePath!=null?NetworkImage(widget.imagePath!):null,
                    child: (imgPath==null && widget.imagePath==null)?Icon(Icons.person):null,
                    backgroundColor: Colors.grey[300],
                    foregroundColor: Colors.white,
                  ),
                ),
                Container(
                  margin: EdgeInsets.all(10),
                  child: TextField(
                    controller: widget.proName,
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.black54,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12.0),
                      ),
                      hintText: 'Product Name',
                      hintStyle: TextStyle(color: Colors.white70),
                    ),
                    style: TextStyle(color: Colors.white),
                  ),
                ),
                SizedBox(height: 10),
                Container(
                  margin: EdgeInsets.all(10),
                  child: TextField(
                    controller: widget.proDes,
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.black54,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12.0),
                      ),
                      hintText: 'Product Description',
                      hintStyle: TextStyle(color: Colors.white70),
                    ),
                    style: TextStyle(color: Colors.white),
                  ),
                ),
                SizedBox(height: 10),
                Container(
                  margin: EdgeInsets.all(10),
                  child: TextField(
                    controller: widget.proPrize,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.black54,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12.0),
                      ),
                      hintText: 'Product Price',
                      hintStyle: TextStyle(color: Colors.white70),
                    ),
                    style: TextStyle(color: Colors.white),
                  ),
                ),
                SizedBox(height: 10),
                InkWell(
                  onTap: () async {
                    String img64;
                    if(imgPath!=null) {
                      final bytes = File(imgPath!).readAsBytesSync();
                       img64 = base64Encode(bytes);
                    }
                    else {
                      var res = await http.get(Uri.parse(widget.imagePath!));
                      var bytes = res.bodyBytes;
                      img64 = base64Encode(bytes);
                    }
                    if (imgPath!.isNotEmpty &&
                        widget.proName.text.isNotEmpty &&
                        widget.proDes.text.isNotEmpty &&
                        widget.proPrize.text.isNotEmpty) {
                      widget.onSave(img64!);
                    } else {
                      Fluttertoast.showToast(
                        msg: "Please fill in all information",
                        toastLength: Toast.LENGTH_LONG,
                        gravity: ToastGravity.CENTER,
                        timeInSecForIosWeb: 1,
                        backgroundColor: Colors.black54,
                        textColor: Colors.white,
                        fontSize: 16.0,
                      );
                    }

                  },
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                    decoration: BoxDecoration(
                      color: Colors.blue,
                      borderRadius: BorderRadius.circular(12.0),
                    ),
                    child: Text(
                      widget.productId==null?"Submit":"Update",
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
