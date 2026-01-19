import 'dart:convert';
import 'dart:core';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:string_validator/string_validator.dart';
import '../../login_ui/style/theme.dart';
import 'dart:io';
import 'package:http/http.dart' as http;
import '../../login_ui/ui/login_page.dart';
import 'config.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<StatefulWidget> createState() => ProfilePageState();
}

class ProfilePageState extends State<ProfilePage> {
  final _formKey = GlobalKey<FormState>();
  TextEditingController? nameController;
  TextEditingController? contactController;
  TextEditingController? emailController;
  bool circular = true;
  ProfileModel? profileModel;
  @override
  void initState() {
    nameController = TextEditingController();
    contactController = TextEditingController();
    emailController = TextEditingController();
    super.initState();
    fetchData();
  }

  Future<void> fetchData() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    var token = prefs.get('jwt');
    print(token);
    http.Response response = await http
        .get(Uri.parse(myProfileUrl), headers: {'Cookie': 'jwt=$token'});
    print(response.statusCode);
    var jsonResponse = jsonDecode(response.body);
    if (response.statusCode == 200 || response.statusCode == 201) {
      setState(() {
        profileModel = ProfileModel.fromJson(jsonResponse);
        circular = false;
      });
      nameController?.text = '${profileModel?.name}';
      emailController?.text = '${profileModel?.email}';
      contactController?.text = '${profileModel?.contect}';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: const Text(
            'MyProfile',
            style: TextStyle(fontFamily: 'WorkSansRegular'),
          ),
          backgroundColor: Colors.pinkAccent,
          centerTitle: true,
        ),
        body: NotificationListener<OverscrollIndicatorNotification>(
            onNotification: (overscroll) {
              overscroll.disallowIndicator();
              return true;
            },
            child: SingleChildScrollView(
                scrollDirection: Axis.vertical,
                child: Container(
                    width: MediaQuery.of(context).size.width,
                    height: MediaQuery.of(context).size.height >= 775.0
                        ? MediaQuery.of(context).size.height
                        : 775.0,
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                          colors: [
                            ColorTheme.loginGradientStart,
                            ColorTheme.loginGradientEnd
                          ],
                          begin: FractionalOffset(0.0, 0.0),
                          end: FractionalOffset(1.0, 1.0),
                          stops: [0.0, 1.0],
                          tileMode: TileMode.clamp),
                    ),
                    child: Form(
                      key: _formKey,
                      child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            const SizedBox(
                              height: 20.0,
                            ),
                            ImageProfile(),
                            circular
                                ? const Center(
                                    child: CircularProgressIndicator(),
                                  )
                                : const SizedBox(
                                    height: 10,
                                  ),
                            Padding(
                              padding: const EdgeInsets.all(15.0),
                              child: TextFormField(
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return 'Please enter your  name';
                                  }
                                  return null;
                                },
                                decoration:
                                    const InputDecoration(labelText: 'Name'),
                                controller: nameController,
                                style: const TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.black,
                                ),
                              ),
                            ),
                            const SizedBox(
                              height: 2,
                            ),
                            Padding(
                              padding: const EdgeInsets.all(15.0),
                              child: TextFormField(
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return 'Please enter your contact number';
                                  } else if (isAlpha(value)) {
                                    return 'Only Numbers Please';
                                  } else if (value.length < 10) {
                                    return 'Please enter a VALID phone number';
                                  }
                                  return null;
                                },
                                decoration:
                                    const InputDecoration(labelText: 'Contact'),
                                controller: contactController,
                                style: const TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.black,
                                ),
                              ),
                            ),
                            const SizedBox(
                              height: 2,
                            ),
                            Padding(
                              padding: const EdgeInsets.all(15.0),
                              child: TextFormField(
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return 'Please enter your email.';
                                  }
                                  return null;
                                },
                                decoration:
                                    const InputDecoration(labelText: 'Email'),
                                controller: emailController,
                                style: const TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.black,
                                ),
                              ),
                            ),
                            const SizedBox(
                              height: 2,
                            ),
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceEvenly,
                                children: [
                                  ElevatedButton(
                                    style: const ButtonStyle(
                                      backgroundColor: MaterialStatePropertyAll(
                                          Colors.pinkAccent),
                                    ),
                                    onPressed: () async{
                                      SharedPreferences prefs = await SharedPreferences.getInstance();
                                      var token = prefs.get('jwt');
                                         http.Response response = await http.delete(Uri.parse(deleteUrl),
                                         headers: {'Cookie':"jwt=$token"}
                                         );
                                         print(response.statusCode);
                                         if(response.statusCode == 200 || response.statusCode==201){
                                           Navigator.pushReplacement(
                                               context, MaterialPageRoute(builder: (context) => const LoginPage()));
                                         }
                                    },
                                    child: const Text('Delete'),
                                  ),
                                  ElevatedButton(
                                      style: const ButtonStyle(
                                        backgroundColor:
                                            MaterialStatePropertyAll(
                                                Colors.pinkAccent),
                                      ),
                                      onPressed: () async {
                                        if (_formKey.currentState!.validate()) {
                                          final String? name =
                                              nameController?.text;
                                          final String? contect =
                                              contactController?.text;
                                          final String? email =
                                              emailController?.text;

                                          String? updateName = name;
                                          String? updateEmail = email;
                                          String? updateContect = contect;
                                          setState(() {
                                            circular = true;
                                          });

                                          SharedPreferences prefs =
                                              await SharedPreferences
                                                  .getInstance();
                                          var token = prefs.get('jwt');
                                          http.Response response = await http
                                              .put(Uri.parse(updateProfileUrl),
                                                  headers: {
                                                'Cookie': 'jwt=$token'
                                              },
                                                  body: {
                                                'name': updateName,
                                                'email': updateEmail,
                                                'contect': updateContect,
                                              });

                                          var jsonResponse =
                                              jsonDecode(response.body);
                                          print(response.statusCode);
                                          if (response.statusCode == 200 ||
                                              response.statusCode == 201) {
                                            setState(() {
                                              profileModel =
                                                  ProfileModel.fromJson(
                                                      jsonResponse['user']);
                                              circular = false;
                                            });
                                          }
                                          if (response != null) {
                                            Fluttertoast.showToast(
                                                msg:
                                                    "Profile updated successfully!",
                                                toastLength: Toast.LENGTH_LONG,
                                                gravity: ToastGravity.CENTER,
                                                backgroundColor: Colors.green,
                                                textColor: Colors.white,
                                                fontSize: 16.0);
                                          } else {
                                            Fluttertoast.showToast(
                                                msg: "Error! Please try again.",
                                                toastLength: Toast.LENGTH_LONG,
                                                gravity: ToastGravity.CENTER,
                                                backgroundColor: Colors.red,
                                                textColor: Colors.white,
                                                fontSize: 16.0);
                                          }
                                        }
                                      },
                                      child: const Text('Update'))
                                ],
                              ),
                            )
                          ]),
                    )))));
  }

  XFile? image;
  final ImagePicker imagePicker = ImagePicker();

  Widget BottomSheet() {
    return Container(
      height: 120,
      width: MediaQuery.of(context).size.width,
      margin: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 20.0),
      child: Column(
        children: [
          const Text(
            'Choose Profile Photo',
            style: TextStyle(
                fontSize: 20.0,
                fontWeight: FontWeight.bold,
                color: Colors.black),
          ),
          const SizedBox(
            height: 25,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              ElevatedButton.icon(
                  style: const ButtonStyle(
                      backgroundColor: MaterialStatePropertyAll(Colors.white)),
                  onPressed: _getCameraImage,
                  icon: const Icon(Icons.camera, color: Colors.black),
                  label: const Text(
                    'Camera',
                    style: TextStyle(color: Colors.black),
                  )),
              ElevatedButton.icon(
                  style: const ButtonStyle(
                      backgroundColor: MaterialStatePropertyAll(Colors.white)),
                  onPressed: _getImageGallery,
                  icon: const Icon(
                    Icons.image,
                    color: Colors.black,
                  ),
                  label: const Text(
                    'Gallery',
                    style: TextStyle(color: Colors.black),
                  ))
            ],
          )
        ],
      ),
    );
  }

  Widget ImageProfile() {
    return Stack(
      children: [
        CircleAvatar(
            radius: 80,
            backgroundColor: Colors.white,
            backgroundImage:
                image == null ? null : FileImage(File(image!.path)),
            child: Image.asset('assets/images/logo.png')),
        Positioned(
            bottom: 19.0,
            right: 19.0,
            child: GestureDetector(
              onTap: () {
                showModalBottomSheet(
                  context: context,
                  builder: ((builder) => BottomSheet()),
                );
              },
              child: const Icon(
                Icons.camera_alt,
                color: Colors.black,
                size: 28,
              ),
            ))
      ],
    );
  }

  _getCameraImage() async {
    image = await imagePicker.pickImage(source: ImageSource.camera);
    setState(() {
      image;
    });
    Navigator.pop(context);
  }

  _getImageGallery() async {
    image = await imagePicker.pickImage(source: ImageSource.gallery);

    setState(() {
      image;
    });
    Navigator.pop(context);
  }
}
