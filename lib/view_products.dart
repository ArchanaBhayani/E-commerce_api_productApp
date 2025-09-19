import 'dart:convert';
import 'dart:io';
import 'package:ecommerce/add_product.dart';
import 'package:ecommerce/main.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';

class ViewProducts extends StatefulWidget {
  const ViewProducts({super.key});

  @override
  State<ViewProducts> createState() => _ViewProductsState();
}

class _ViewProductsState extends State<ViewProducts> {
  List<dynamic> product = [];
  int? userid;
  ImagePicker imagePicker = ImagePicker();

  @override
  void initState() {
    super.initState();
    userid = Preference.prefs!.getInt("user_id") ?? 0;
    product.clear();
    print("inti = $product");
    // viewData(userid!);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: Text(
          'Products',
          style: TextStyle(color: Colors.white),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          TextEditingController proName = TextEditingController();
          TextEditingController proDes = TextEditingController();
          TextEditingController proPrize = TextEditingController();

          Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) {
                return AddProduct(
                  productId: null,
                  imagePath: null,
                  proName: proName,
                  proDes: proDes,
                  proPrize: proPrize,
                  onSave: (imagePath) async {
                    if(proName.text.isNotEmpty && proDes.text.isNotEmpty && proPrize.text.isNotEmpty && imagePath.isNotEmpty) {
                   await addPro(
                        proName.text,
                        proDes.text,
                        proPrize.text,
                        imagePath,
                      ).then((value){
                     if(value) {
                       Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) {
                             return ViewProducts();
                         }));
                     }
                     else {
                       Fluttertoast.showToast(
                         msg: "Failed to add product",
                         toastLength: Toast.LENGTH_LONG,
                         gravity: ToastGravity.CENTER,
                         timeInSecForIosWeb: 1,
                         backgroundColor: Colors.black54,
                         textColor: Colors.white,
                         fontSize: 16.0,
                       );
                     }
                   });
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
                );
              },
            ),
          );
        },
        child: Icon(CupertinoIcons.plus),
      ),
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            'assets/images/bg.jpg',
            fit: BoxFit.cover,
          ),
          FutureBuilder(
              future: viewData(userid!),
              builder: (BuildContext context, AsyncSnapshot<dynamic> snapshot) {
                if(snapshot.hasData)
                {
                  print("Data = $product");
                  product = snapshot.data;
                  print("data = $product");
                  return ListView.builder(
                    itemCount: product.length,
                    itemBuilder: (context, index) {
                      return Card(
                        margin: EdgeInsets.all(10),
                        child: ListTile(
                          leading: Image.network(
                            'http://10.0.2.2/products/${product[index]['PRO_IMAGE']}?timestamp=${DateTime.now().millisecondsSinceEpoch}',
                            width: 50,
                            height: 50,
                            fit: BoxFit.contain,
                          ),
                          title: Text(product[index]['PRO_NAME']),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(product[index]['PRO_DES']),
                              Text('\$${product[index]['PRO_PRICE']}'),
                            ],
                          ),
                          trailing: PopupMenuButton(
                            itemBuilder: (context) {
                              return [
                                PopupMenuItem(
                                  onTap: () {
                                    TextEditingController proName = TextEditingController(text: product[index]['PRO_NAME']);
                                    TextEditingController proDes = TextEditingController(text: product[index]['PRO_DES']);
                                    TextEditingController proPrize = TextEditingController(text: product[index]['PRO_PRICE']);
                                    Navigator.push(context, MaterialPageRoute(builder: (context) {
                                          return AddProduct(
                                            productId: int.parse(product[index]['ID']),
                                            imagePath: 'http://10.0.2.2/products/${product[index]['PRO_IMAGE']}',
                                            proName: proName,
                                            proDes: proDes,
                                            proPrize: proPrize,
                                            onSave: (imagePath) async {
                                               await updatePro(
                                                int.parse(product[index]['ID']),
                                                proName.text,
                                                proDes.text,
                                                proPrize.text,
                                                imagePath,
                                                product[index]['PRO_IMAGE'],
                                              ).then((value) {
                                                 if(value) {
                                                   Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) {
                                                         return ViewProducts();
                                                     }));
                                                 } else {
                                                   Fluttertoast.showToast(
                                                     msg: "Failed to update product",
                                                     toastLength: Toast.LENGTH_LONG,
                                                     gravity: ToastGravity.CENTER,
                                                     timeInSecForIosWeb: 1,
                                                     backgroundColor: Colors.black54,
                                                     textColor: Colors.white,
                                                     fontSize: 16.0,
                                                   );
                                                 }
                                              },);
                                            },
                                          );
                                        },
                                      ),
                                    );
                                  },
                                  child: Text("Update"),
                                ),
                                PopupMenuItem(
                                  onTap: () {
                                    int id = int.parse(product[index]['ID']);
                                    deleteProduct(id);
                                  },
                                  child: Text('Delete'),
                                ),
                              ];
                            },
                          ),
                        ),
                      );
                    },
                  );
                }
                else if (snapshot.connectionState == ConnectionState.waiting) {
                  return CircularProgressIndicator();
                }
                return CircularProgressIndicator();
              })
        ],
      ),
    );
  }

  Future<List> viewData(int userid)
  async {
    var baseUrl = Uri.parse("http://10.0.2.2/products/viewProduct.php");
    var res = await http.post(baseUrl, body: {
      'userid': userid.toString(),
    });
    var responseData = jsonDecode(res.body);
    return responseData['productdata'];
  }

  Future<void> deleteProduct(int id)
  async {
    var baseUrl = Uri.parse("http://10.0.2.2/products/deleteproduct.php");
    var response = await http.post(baseUrl, body: {
      'id': id.toString(),
    });
    if (response.statusCode == 200) {
      var result = jsonDecode(response.body);
      if (result['result'] == 1) {
        viewData(userid!);
      }
    } else {
      print("Failed to delete product: ${response.statusCode}");
    }
  }

  Future<bool> addPro(String proName, String proDes, String proPrize, String imgPath)
  async {
    var baseUrl = Uri.parse("http://10.0.2.2/products/addProduct.php");
    var res = await http.post(baseUrl, body: {
      'userid': userid.toString(),
      'pname': proName,
      'pprize': proPrize,
      'pdes': proDes,
      'productimage': imgPath,
    });

    print("Response Status Code: ${res.statusCode}");
    print("Response Body: ${res.body}");

    Map data = jsonDecode(res.body);

    if(data['productaddd']==1)
    {
      print("Product added successfully");
      return true;
    }
    else {
      print("Failed to add product: ${data['message']}");
      return false;
    }
  }

  Future<bool> updatePro(int id, String proName, String proDes, String proPrize, String imgPath, String imgName)
  async {
    var baseUrl = Uri.parse("http://10.0.2.2/products/updateproduct.php");
    var res = await http.post(baseUrl, body: {
      'id': id.toString(),
      'name': proName,
      'price': proPrize,
      'description': proDes,
      'imagedata': imgPath ?? '',
      'imagename': imgName ?? '',
    });
    // print("Response Status Code: ${res.statusCode}");
    // print("Response Body: ${res.body}");
    await Future.delayed(Duration(seconds: 2));
    Map data = jsonDecode(res.body);
    if (data['result'] == 1) {
      print("Product updated");
      return true;
    } else {
      print("Failed to update product");
    }
    return false;
  }
}
