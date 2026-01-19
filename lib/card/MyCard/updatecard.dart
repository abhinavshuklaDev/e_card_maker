import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../user/login_ui/style/theme.dart';
import 'package:http/http.dart' as http;
import 'updateviewcard.dart';
import '../cardmodel.dart';

class updateCard extends StatefulWidget {
  var Id;
   updateCard({Key? key,this.Id}) : super(key: key);

  @override
  State<updateCard> createState() => updateCardState();
}

class updateCardState extends State<updateCard> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  CardModel? cardModel;
  final _formKey = GlobalKey<FormState>();
  TextEditingController? titleController;
  TextEditingController? categoryController;
  TextEditingController? phoneNumberController;
  TextEditingController? emailController;
  TextEditingController? descriptionController;
  TextEditingController? addressController;
  TextEditingController? websiteLinkController;
  TextEditingController? linkdinLinkController;
  TextEditingController? facebookLinkController;
  TextEditingController? instagramLinkController;
  var id;
  @override
  void initState() {
    id = widget.Id;
    titleController = TextEditingController();
    categoryController = TextEditingController();
    phoneNumberController = TextEditingController();
    emailController = TextEditingController();
    descriptionController = TextEditingController();
    addressController = TextEditingController();
    websiteLinkController = TextEditingController();
    linkdinLinkController = TextEditingController();
    facebookLinkController = TextEditingController();
    instagramLinkController = TextEditingController();
    super.initState();
    fetchData();
  }


  Future<void> fetchData() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setString('key', id);
    const url = 'http://192.168.6.141:5000/';
    final fetchCard = url + "api/cards/mycards/$id";
    var token = prefs.get('jwt');
    http.Response response =
        await http.get(Uri.parse(fetchCard), headers: {'Cookie': 'jwt=$token'});
    print(response.statusCode);
    var jsonResponse = jsonDecode(response.body);
    if (response.statusCode == 200 || response.statusCode == 201) {
      setState(() {
        cardModel = CardModel.fromJson(jsonResponse);
      });
      titleController?.text = "${cardModel?.title}";
      categoryController?.text = "${cardModel?.category}";
      phoneNumberController?.text = "${cardModel?.phoneNumber}";
      emailController?.text = "${cardModel?.email}";
      addressController?.text = "${cardModel?.address}";
      linkdinLinkController?.text = "${cardModel?.linkdinLink}";
      facebookLinkController?.text = "${cardModel?.facebookLink}";
      instagramLinkController?.text = "${cardModel?.instagramLink}";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: const Text('UpdateCard'),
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
                child:Padding(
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
                                    SharedPreferences prefs =
                                    await SharedPreferences.getInstance();
                                    var token = prefs.get('jwt');
                                    final UpdateCard =
                                        "http://192.168.6.141:5000/api/cards/updatecard/$id";
                                    final String? title = titleController?.text;
                                    final String? phoneNumber =
                                        phoneNumberController?.text;
                                    final String? email = emailController?.text;
                                    final String? category = categoryController?.text;
                                    final String? address =
                                        phoneNumberController?.text;
                                    final String? linkdinLink =
                                        linkdinLinkController?.text;
                                    final String? facebookLink =
                                        facebookLinkController?.text;
                                    final String? instagramLink =
                                        instagramLinkController?.text;
                                    String? updateTitle = title;
                                    String? updateEmail = email;
                                    String? updateContact = phoneNumber;
                                    String? updateCategory = category;
                                    String? updateAddress = address;
                                    String? updatelinkdinLink = linkdinLink;
                                    String? updatefacebookLink = facebookLink;
                                    String? updateinstagramLink = instagramLink;

                                    http.Response response = await http
                                        .put(Uri.parse(UpdateCard), headers: {
                                      'Cookie': 'jwt=$token'
                                    }, body: {
                                      'title': updateTitle,
                                      'email': updateEmail,
                                      'phoneNamber': updateContact,
                                      'category': updateCategory,
                                      'address': updateAddress,
                                      'linkdinLink': updatelinkdinLink,
                                      'facebookLink': updatefacebookLink,
                                      'instagramLink': updateinstagramLink
                                    });
                                    print(response.statusCode);
                                    if (response.statusCode == 200 ||
                                        response.statusCode == 201) {
                                      Navigator.push(context, MaterialPageRoute(builder: (builder)=>const UpdateCardView()));
                                    }
                                  },
                                  style: const ButtonStyle(
                                    backgroundColor:
                                    MaterialStatePropertyAll(Colors.pinkAccent),
                                  ),
                                  child: const Text(
                                    "Update",
                                    style: TextStyle(
                                        fontFamily: 'WorkSansRegular',
                                        fontSize: 18,
                                        fontWeight: FontWeight.w700),
                                  ))
                            ]),
                      ),)
                ),
              ),
            ));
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
