import 'dart:convert';
import 'package:e_card_maker/card/MyCard/updatecard.dart';
import 'package:e_card_maker/card/MyCard/updatesharecard.dart';
import 'package:e_card_maker/user/Profile/Pages/config.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:http/http.dart' as http;
import '../../user/login_ui/style/theme.dart';
import '../ShareCard/card_share.dart';
import '../cardlist.model.dart';

class CardProfilePage extends StatefulWidget {
  const CardProfilePage({Key? key}) : super(key: key);

  @override
  State<CardProfilePage> createState() => _CardProfilePageState();
}

enum Data { edit, delete,share }

class _CardProfilePageState extends State<CardProfilePage> {

  Future<List<CardListModel>> getcards() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    var token = prefs.get('jwt');
    print(token);
    var response =
        await http.get(Uri.parse(myCardUrl), headers: {'Cookie': 'jwt=$token'});
    print(response.statusCode);
    List list = jsonDecode(response.body);
    List<CardListModel> cardData = list.map((e) => CardListModel.fromJson(e)).toList();

    return cardData;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: const Text('MyCard'),
          centerTitle: true,
          backgroundColor: Colors.pinkAccent,
        ),
        body: NotificationListener<OverscrollIndicatorNotification>(
          onNotification: (overscroll) {
            overscroll.disallowIndicator();
            return true;
          },
          child: SingleChildScrollView(
            physics: const NeverScrollableScrollPhysics(),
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
                  padding: const EdgeInsets.only(top: 10.0),
                  child: FutureBuilder<List<CardListModel>>(
                    future: getcards(),
                    builder: (context, data) {
                      if (data.hasData) {
                        List<CardListModel> cards = data.data!;
                        return GridView.builder(
                          shrinkWrap: true,
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisSpacing: 5.0,
                            crossAxisCount: 2,
                            childAspectRatio:
                                MediaQuery.of(context).size.width /
                                    (MediaQuery.of(context).size.height / 1.25),
                          ),
                          itemCount: cards.length,
                          scrollDirection: Axis.vertical,
                          itemBuilder: (BuildContext context, int index) {
                            var cardsId = cards[index].id;
                            return Stack(children: [
                              Card(
                                elevation: 2,
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10.0)),
                                color: Colors.grey.shade800,
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: <Widget>[
                                    Padding(
                                      padding: const EdgeInsets.only(top: 15.0),
                                      child: CircleAvatar(
                                        radius: 30.0,
                                        backgroundColor: Colors.white,
                                        child: Image.asset(
                                            'assets/images/logo.png'),
                                      ),
                                    ),
                                    const SizedBox(
                                      height: 5,
                                    ),
                                    Text(
                                      cards[index].title,
                                      style: const TextStyle(
                                        fontFamily: 'Pacifico',
                                        fontSize: 10.0,
                                        color: Colors.white,
                                      ),
                                    ),
                                    const SizedBox(
                                      height: 5,
                                    ),
                                    Text(
                                      cards[index].category,
                                      style: TextStyle(
                                        fontFamily: 'Source Sans Pro',
                                        fontSize: 8.0,
                                        letterSpacing: 2.5,
                                        color: Colors.teal.shade100,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    SizedBox(
                                      height: 10.0,
                                      width: 150.0,
                                      child: Divider(
                                        color: Colors.teal.shade50,
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.only(
                                          left: 28.0, right: 28),
                                      child: Card(
                                        color: Colors.white,
                                        child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceEvenly,
                                            children: [
                                              const Icon(
                                                Icons.phone,
                                                color: Colors.teal,
                                                size: 18,
                                              ),
                                              Text(
                                                "${cards[index].phoneNumber}",
                                                style: TextStyle(
                                                  fontSize: 8.0,
                                                  fontFamily: 'Source Sans Pro',
                                                  color: Colors.teal.shade900,
                                                ),
                                              ),
                                            ]),
                                      ),
                                    ),
                                    SizedBox(
                                      width: 130,
                                      child: Card(
                                        color: Colors.white,
                                        child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceEvenly,
                                            children: [
                                              const Icon(
                                                Icons.email,
                                                color: Colors.teal,
                                                size: 18,
                                              ),
                                              Flexible(
                                                child: Text(
                                                  cards[index].email,
                                                  style: TextStyle(
                                                    fontSize: 10.0,
                                                    fontFamily: 'Source Sans Pro',
                                                    color: Colors.teal.shade900,
                                                  ),
                                                ),
                                              ),
                                            ]),
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.only(
                                          left: 28.0, right: 28),
                                      child: Card(
                                        color: Colors.white,
                                        child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceEvenly,
                                            children: [
                                              const Icon(
                                                Icons.home,
                                                color: Colors.teal,
                                                size: 18,
                                              ),
                                              Flexible(
                                                child: Text(
                                                  cards[index].address,
                                                  style: TextStyle(
                                                    fontSize: 8.0,
                                                    fontFamily: 'Source Sans Pro',
                                                    color: Colors.teal.shade900,
                                                  ),
                                                ),
                                              ),
                                            ]),
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.only(
                                          bottom: 10,
                                          top: 5),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                        children: [
                                          InkWell(
                                              onTap: () {
                                                const AnimatedOpacity(
                                                  opacity: 0.5,
                                                  duration: Duration(
                                                      milliseconds: 500),
                                                  curve: Curves.bounceIn,
                                                );
                                                launchUrl(Uri.parse(
                                                    " ${cards[index].facebookLink},"));
                                              },
                                              child: Image.asset(
                                                'assets/images/facebook.png',
                                                scale: 1.5,
                                              )),
                                          InkWell(
                                              onTap: () {
                                                const AnimatedOpacity(
                                                    opacity: 0.5,
                                                    duration: Duration(
                                                        milliseconds: 500),
                                                    curve: Curves.bounceIn);
                                                launchUrl(Uri.parse(
                                                  cards[index].instagramLink,
                                                ));
                                              },
                                              child: Image.asset("assets/images/instagram.png",scale: 2.7),
                                              ),
                                          InkWell(
                                              onTap: () {
                                                const AnimatedOpacity(
                                                    opacity: 0.5,
                                                    duration: Duration(
                                                        milliseconds: 500),
                                                    curve: Curves.bounceIn);
                                                launchUrl(Uri.parse(
                                                  " ${cards[index].linkdinLink}",
                                                ));
                                              },
                                              child: Image.asset(
                                                'assets/images/linkedin.png',
                                                scale: 23,
                                              )),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  PopupMenuButton<Data>(
                                      icon: const Icon(
                                        Icons.more_vert,
                                        color: Colors.white,
                                      ),
                                      itemBuilder: (BuildContext context) =>
                                          <PopupMenuEntry<Data>>[
                                            PopupMenuItem<Data>(
                                                value: Data.edit,
                                                child: InkWell(
                                                  onTap: () async{
                                                    Navigator.push(
                                                      context,
                                                      MaterialPageRoute(
                                                          builder: (context) =>
                                                               updateCard(Id: cardsId,)));
                                                  },
                                                  child: const Text("Edit"),
                                                )),
                                             PopupMenuItem<Data>(
                                              value: Data.share,
                                              child: InkWell(
                                                onTap: () =>Navigator.push(context, MaterialPageRoute(builder: (builder)=>const CardShare())),
                                                  child: const Text("Share")
                                              ),
                                            ),
                                            PopupMenuItem<Data>(
                                                value: Data.delete,
                                                child: InkWell(
                                                  onTap: () async {
                                                    SharedPreferences prefs =
                                                        await SharedPreferences
                                                            .getInstance();
                                                    var token =
                                                        prefs.get('jwt');

                                                    final deleteCard =
                                                        'http://192.168.6.141:5000/api/cards/deletecard/$cardsId';
                                                    http.Response response =
                                                        await http.delete(
                                                            Uri.parse(
                                                                deleteCard),
                                                            headers: {
                                                          'Cookie': 'jwt=$token'
                                                        });
                                                    print(response.statusCode);
                                                    if (response.statusCode ==
                                                            200 ||
                                                        response.statusCode ==
                                                            201) {
                                                      Navigator.of(context).pop();
                                                    }
                                                  },
                                                  child: const Text("Delete"),
                                                ))
                                          ]),
                                ],
                              ),
                            ]);
                          },
                        );
                      }
                      return const Center(
                        child: CircularProgressIndicator(),
                      );
                    },
                  ),
                )),
          ),
        ));
  }
}
