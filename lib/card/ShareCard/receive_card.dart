import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'package:url_launcher/url_launcher.dart';

class ReceiverCard extends StatefulWidget {
  const ReceiverCard({Key? key}) : super(key: key);

  @override
  State<ReceiverCard> createState() => _ReceiverCardState();
}

class _ReceiverCardState extends State<ReceiverCard> {

  Future<List> reciverData() async{
    SharedPreferences prefs = await SharedPreferences.getInstance();
    var token = prefs.get('jwt');
    var receiverUrl = 'http://192.168.6.141:5000/api/cards/recivecards';
    http.Response response = await http.get(Uri.parse(receiverUrl),
        headers: {"Cookie": "jwt=$token"}
    );
    print(response.statusCode);
    print(response.body);
    List list = jsonDecode(response.body);
    return list;

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Receive Card'),
        centerTitle: true,
      ),
      body: FutureBuilder(
        future: reciverData(),
          builder: (context,snapshot){

        if(snapshot.hasData){
          List cards = snapshot.data!;
          return GridView.builder(
            physics: const BouncingScrollPhysics(),
            shrinkWrap: true,
            gridDelegate:
            SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisSpacing: 5.0,
              crossAxisCount: 2,
              childAspectRatio:
              MediaQuery.of(context).size.width /
                  (MediaQuery.of(context).size.height / 1.6),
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
                            left: 15.0,
                            right: 15,
                            bottom: 15,
                            top: 8),
                        child: Row(
                          mainAxisAlignment:
                          MainAxisAlignment.spaceEvenly,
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
                                child: Image.network(
                                  'https://upload.wikimedia.org/wikipedia/commons/0/05/Facebook_Logo_%282019%29.png',
                                  scale: 85,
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
                                child: Image.network(
                                  'https://png.pngtree.com/png-clipart/20221019/original/pngtree-instagram-icon-png-image_8704817.png',
                                  scale: 50,
                                )),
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
              ]);
            },
          );
        }
        return const Center(child: CircularProgressIndicator(),);
      })
    );
  }
}
