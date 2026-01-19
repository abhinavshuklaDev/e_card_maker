import 'dart:convert';
import 'package:e_card_maker/user/Profile/Pages/config.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../user/login_ui/style/theme.dart';
import 'package:http/http.dart' as http;

class CardPage extends StatefulWidget {
  const CardPage({Key? key}) : super(key: key);

  @override
  State<CardPage> createState() => _CardPageState();
}

final _formKey = GlobalKey<FormState>();
final titleController = TextEditingController();
final categoryController = TextEditingController();
final phoneNumberController = TextEditingController();
final emailController = TextEditingController();
final descriptionController = TextEditingController();
final addressController = TextEditingController();
final websiteLinkController = TextEditingController();
final linkdinLinkController = TextEditingController();
final facebookLinkController = TextEditingController();
final instagramLinkController = TextEditingController();

class _CardPageState extends State<CardPage> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();


  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: const Text('CreateCard'),
          centerTitle: true,
          backgroundColor: Colors.pinkAccent,
        ),
        key: _scaffoldKey,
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
                child: Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Form(
                    key: _formKey,
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          ElevatedButton(
                            onPressed: getLogo,
                            style: const ButtonStyle(
                                backgroundColor:
                                    MaterialStatePropertyAll(Colors.pinkAccent),
                                padding: MaterialStatePropertyAll(
                                    EdgeInsets.only(bottom: 8.0))),
                            child: Stack(children: const [
                              Padding(
                                padding: EdgeInsets.all(15.0),
                                child: Icon(Icons.add),
                              ),
                              Padding(
                                padding: EdgeInsets.only(top: 52.0, left: 13),
                                child: Text('Logo'),
                              ),
                            ]),
                          ),
                          const SizedBox(
                            height: 5,
                          ),
                          TextFormField(
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Enter Business';
                              }
                              return null;
                            },
                            decoration: const InputDecoration(
                              hintText: 'Title',
                            ),
                            controller: titleController,
                          ),
                          const SizedBox(
                            height: 5,
                          ),
                          TextFormField(
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Enter Category';
                              }
                              return null;
                            },
                            decoration:
                                const InputDecoration(hintText: 'Category'),
                            controller: categoryController,
                          ),
                          const SizedBox(
                            height: 5,
                          ),
                          TextFormField(
                            validator: (value) {
                              if (value == null ||
                                  value.isEmpty && value.length < 10) {
                                return 'Enter your contact number';
                              }
                              return null;
                            },
                            decoration:
                                const InputDecoration(hintText: 'Contact'),
                            controller: phoneNumberController,
                          ),
                          const SizedBox(
                            height: 5,
                          ),
                          TextFormField(
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Enter your email.';
                              }
                              return null;
                            },
                            decoration:
                                const InputDecoration(hintText: 'Email'),
                            controller: emailController,
                          ),
                          const SizedBox(
                            height: 5,
                          ),
                          TextFormField(
                            maxLines: null,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Enter your address.';
                              }
                              return null;
                            },
                            decoration:
                                const InputDecoration(hintText: 'Address'),
                            controller: addressController,
                          ),
                          const SizedBox(
                            height: 5,
                          ),
                          TextFormField(
                            maxLines: null,
                            decoration: const InputDecoration(
                              hintText: 'Description',
                            ),
                            controller: descriptionController,
                          ),
                          const SizedBox(
                            height: 5,
                          ),
                          TextFormField(
                            decoration:
                                const InputDecoration(hintText: 'WebsiteLink'),
                            controller: websiteLinkController,
                          ),
                          const SizedBox(
                            height: 5,
                          ),
                          TextFormField(
                            decoration:
                                const InputDecoration(hintText: 'FacebookLink'),
                            controller: facebookLinkController,
                          ),
                          const SizedBox(
                            height: 5,
                          ),
                          TextFormField(
                            decoration: const InputDecoration(
                                hintText: 'InstagramLink'),
                            controller: instagramLinkController,
                          ),
                          const SizedBox(
                            height: 5,
                          ),
                          TextFormField(
                            decoration:
                                const InputDecoration(hintText: 'LinkdinLink'),
                            controller: linkdinLinkController,
                          ),
                          const SizedBox(
                            height: 5,
                          ),
                          ElevatedButton(
                              onPressed: () async {
                                if (_formKey.currentState!.validate()) {
                                  Map<String, dynamic> cardDetails = {
                                    'title': titleController.text,
                                    "category": categoryController.text,
                                    "email": emailController.text,
                                    "phoneNumber": phoneNumberController.text,
                                    "address": addressController.text,
                                    "facebookLink" : facebookLinkController.text,
                                    "instagramLink" : instagramLinkController.text,
                                    "linkdinLink" : linkdinLinkController.text
                                  };
                                  SharedPreferences prefs =
                                      await SharedPreferences.getInstance();
                                  var token = prefs.get('jwt');
                                  http.Response response = await http.post(
                                      Uri.parse(cardCreateUrl),
                                      headers: {
                                        'Content-Type': 'application/json',
                                        'Cookie': 'jwt=$token'
                                      },
                                      body: jsonEncode(cardDetails));
                                 var jsonResponse = jsonDecode(response.body);
                                  var id = jsonResponse['_id'];
                                  print(id);
                                  prefs.setString("_id", id);
                                  print(response.statusCode);
                                  if (response.statusCode == 200 ||
                                      response.statusCode == 201) {
                                    Navigator.pushNamed(context, 'CardView');
                                  }
                                } else {
                                  var a = debugPrint('nothing');
                                  return a;
                                }
                              },
                              style: const ButtonStyle(
                                backgroundColor:
                                    MaterialStatePropertyAll(Colors.pinkAccent),
                              ),
                              child: const Text(
                                "New Card",
                                style: TextStyle(
                                    fontFamily: 'WorkSansRegular',
                                    fontSize: 18,
                                    fontWeight: FontWeight.w700),
                              ))
                        ]),
                  ),
                ),
              ),
            )));
  }


  getLogo() async {
    XFile? image;
    final ImagePicker imagePicker = ImagePicker();
    image = await imagePicker.pickImage(source: ImageSource.gallery);
    setState(() {
      image;
    });
  }
}
