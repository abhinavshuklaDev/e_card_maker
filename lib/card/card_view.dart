import 'dart:async';
import 'dart:convert';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:e_card_maker/card/ShareCard/card_share.dart';
import 'package:e_card_maker/user/Profile/Pages/config.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';
import '../user/login_ui/style/theme.dart';
import 'package:http/http.dart' as http;
import 'cardmodel.dart';

class CardView extends StatefulWidget {
  const CardView({Key? key}) : super(key: key);

  @override
  State<CardView> createState() => _CardViewState();
}

class _CardViewState extends State<CardView> {


  bool circular = true;
  final GlobalKey globalKey = GlobalKey();
  CardModel? cardModel;

  @override
  void initState(){
    super.initState();
    fetchData();
  }

  Future<void> fetchData() async{
    SharedPreferences prefs = await SharedPreferences.getInstance();
    var id = prefs.get("_id");
    const url = 'http://192.168.6.141:5000/';
    final cardViewUrl = url + "api/cards/mycards/$id";
    var token = prefs.get('jwt');
    http.Response response = await http
        .get(Uri.parse(cardViewUrl), headers: {'Cookie': 'jwt=$token'});
    print(response.statusCode);
    var jsonResponse = jsonDecode(response.body);
    var _id = jsonResponse['_id'];
    print(_id);

    if(response.statusCode==200||response.statusCode==201){
      setState(() {
        cardModel = CardModel.fromJson(jsonResponse);
        circular = false;
      });

    }
  }
  void pageRoute(Widget CardShare) {
    Route route = MaterialPageRoute(builder: (context) => CardShare);
    Navigator.push(context, route);
  }


  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
          backgroundColor: Colors.black,
          body: ListView(
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 10.0, left: 15),
                child: Row(mainAxisAlignment: MainAxisAlignment.end, children: [
                  MaterialButton(
                      minWidth: 15,
                      highlightColor: Colors.transparent,
                      splashColor: ColorTheme.loginGradientEnd,
                      color: Colors.black,
                      shape: const RoundedRectangleBorder(
                          borderRadius: BorderRadius.all(Radius.circular(5.0))),
                      child: const Padding(
                          padding:
                          EdgeInsets.symmetric(vertical: 5.0, horizontal: 8.0),
                          child: Icon(
                            Icons.share,
                            color: Colors.white,
                            size: 35,
                          )),
                      onPressed: ()=>pageRoute(const CardShare())),
                ]),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 5, right: 5, top: 5),
                child:Card(
                        elevation: 2,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20.0)),
                        color: Colors.grey.shade800,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: <Widget>[
                             Padding(
                              padding: const EdgeInsets.only(top: 58.0),
                              child: CircleAvatar(
                                  radius: 70.0,
                                  backgroundColor: Colors.white,
                                child: Image.asset('assets/images/logo.png'),
                              ),
                            ),
                            const SizedBox(
                              height: 10,
                            ),
                            Text(
                              "${cardModel?.title}",
                              style: const TextStyle(
                                fontFamily: 'Pacifico',
                                fontSize: 30.0,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(
                              height: 10,
                            ),
                            Text(
                              '${cardModel?.category}',
                              style: TextStyle(
                                fontFamily: 'Source Sans Pro',
                                fontSize: 20.0,
                                letterSpacing: 2.5,
                                color: Colors.teal.shade100,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(
                              height: 20.0,
                              width: 150.0,
                              child: Divider(
                                color: Colors.teal.shade50,
                              ),
                            ),
                            Card(
                              color: Colors.white,
                              margin: const EdgeInsets.symmetric(
                                  vertical: 10.0, horizontal: 25.0),
                              child: ListTile(
                                leading: const Icon(
                                  Icons.phone,
                                  color: Colors.teal,
                                ),
                                title: Text(
                                  '${cardModel?.phoneNumber}',
                                  style: TextStyle(
                                    fontSize: 20.0,
                                    fontFamily: 'Source Sans Pro',
                                    color: Colors.teal.shade900,
                                  ),
                                ),
                              ),
                            ),
                            Card(
                              color: Colors.white,
                              margin: const EdgeInsets.symmetric(
                                  vertical: 10.0, horizontal: 25.0),
                              child: ListTile(
                                leading: const Icon(
                                  Icons.email,
                                  color: Colors.teal,
                                ),
                                title: Text(
                                  '${cardModel?.email}',
                                  style: TextStyle(
                                    fontSize: 20.0,
                                    fontFamily: 'Source Sans Pro',
                                    color: Colors.teal.shade900,
                                  ),
                                ),
                              ),
                            ),
                            Card(
                              color: Colors.white,
                              margin: const EdgeInsets.symmetric(
                                  vertical: 10.0, horizontal: 25.0),
                              child: ListTile(
                                leading: const Icon(
                                  Icons.home,
                                  color: Colors.teal,
                                ),
                                title: Text(
                                  '${cardModel?.address}',
                                  style: TextStyle(
                                    fontSize: 20.0,
                                    fontFamily: 'Source Sans Pro',
                                    color: Colors.teal.shade900,
                                  ),
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(15.0),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                mainAxisSize: MainAxisSize.max,
                                children: [
                                  InkWell(
                                      onTap: () {
                                        const AnimatedOpacity(
                                          opacity: 0.5,
                                          duration: Duration(milliseconds: 500),
                                          curve: Curves.bounceIn,
                                        );
                                        launchUrl(Uri.parse(
                                            '${cardModel?.facebookLink}'));
                                      },
                                      child: Image.network(
                                        'https://upload.wikimedia.org/wikipedia/commons/0/05/Facebook_Logo_%282019%29.png',
                                        scale: 47,
                                      )),
                                  InkWell(
                                      onTap: () {
                                        const AnimatedOpacity(
                                            opacity: 0.5,
                                            duration: Duration(milliseconds: 500),
                                            curve: Curves.bounceIn);
                                        launchUrl(Uri.parse(
                                            '${cardModel?.instagramLink}'));
                                      },
                                      child: Image.network(
                                        'https://png.pngtree.com/png-clipart/20221019/original/pngtree-instagram-icon-png-image_8704817.png',
                                        scale: 30,
                                      )),
                                  InkWell(
                                      onTap: () {
                                        const AnimatedOpacity(
                                            opacity: 0.5,
                                            duration: Duration(milliseconds: 500),
                                            curve: Curves.bounceIn);
                                        launchUrl(Uri.parse(
                                            '${cardModel?.linkdinLink}'));
                                      },
                                      child: Image.asset(
                                        'assets/images/linkedin.png',
                                        scale: 13,
                                      )),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
              )
            ],
          ),
        ));
  }
}



