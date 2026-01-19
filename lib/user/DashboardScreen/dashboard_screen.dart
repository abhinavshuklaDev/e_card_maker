import 'dart:convert';

import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import '../login_ui/style/theme.dart';
import '../login_ui/ui/login_page.dart';
import 'Search/searchcard.dart';


class DashboardScreen extends StatefulWidget {
  final token;
  const DashboardScreen({Key? key, required this.token}) : super(key: key);

  @override
  DashboardScreenState createState() => DashboardScreenState();
}

class DashboardScreenState extends State<DashboardScreen> {
  @override
  void initState(){
    super.initState();
  }

  Future<void> logout() async {
    Navigator.pushReplacement(
        context, MaterialPageRoute(builder: (context) => const LoginPage()));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: const Padding(
            padding: EdgeInsets.only(right: 18.0),
            child: Text(
              'CARDMANT',
              style:
                  TextStyle(color: Colors.black, fontFamily: "WorkSansRegular"),
            ),
          ),
          // centerTitle: true,
          elevation: 1.5,
          backgroundColor: Colors.pinkAccent,
          actions: [
             Padding(
               padding: const EdgeInsets.all(8.0),
               child: IconButton(onPressed: () {
                 Navigator.push(context, MaterialPageRoute(builder: (builder)=>const SearchCard()));
    },
               icon: const Icon(Icons.search,color: Colors.black,)),
             ),

            Padding(
              padding: const EdgeInsets.only(right: 21.0),
              child: InkWell(
                  onTap: logout,
                  child: const Icon(
                    Icons.logout_outlined,
                    color: Colors.black,
                    size: 23,
                  )),
            )
          ],
        ),
        body: NotificationListener<OverscrollIndicatorNotification>(
            onNotification: (overscroll) {
              overscroll.disallowIndicator();
              return true;
            },
            child: Container(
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
              child: ListView(scrollDirection: Axis.vertical, children: [
                Padding(
                  padding: const EdgeInsets.only(top: 8.0),
                  child: CarouselSlider(
                    items: [
                      Container(
                        margin: const EdgeInsets.all(8.0),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10.0),
                          image: const DecorationImage(
                            image: AssetImage('assets/images/card1.jpg'),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      Container(
                        margin: const EdgeInsets.all(8.0),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10.0),
                          image: const DecorationImage(
                            image: AssetImage('assets/images/card2.jpg'),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      Container(
                        margin: const EdgeInsets.all(8.0),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10.0),
                          image: const DecorationImage(
                            image: AssetImage('assets/images/card3.jpg'),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      Container(
                        margin: const EdgeInsets.all(8.0),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10.0),
                          image: const DecorationImage(
                            image: AssetImage('assets/images/Eco card.png'),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      Container(
                        margin: const EdgeInsets.all(8.0),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10.0),
                          image: const DecorationImage(
                            image: AssetImage('assets/images/card.jpg'),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      Container(
                        margin: const EdgeInsets.all(8.0),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10.0),
                          image: const DecorationImage(
                            image: AssetImage('assets/images/Card.png'),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ],
                    options: CarouselOptions(
                      height: 220.0,
                      enlargeCenterPage: true,
                      autoPlay: true,
                      // aspectRatio: 16 / 9,
                      autoPlayCurve: Curves.fastOutSlowIn,
                      enableInfiniteScroll: true,
                      autoPlayAnimationDuration:
                          const Duration(milliseconds: 800),
                      viewportFraction: 0.9,
                    ),
                  ),
                ),
                const SizedBox(
                  height: 25,
                ),
                Center(
                  child: Container(
                      decoration: const BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(5.0)),
                        boxShadow: <BoxShadow>[
                          BoxShadow(
                            color: ColorTheme.loginGradientStart,
                            offset: Offset(1.0, 6.0),
                            blurRadius: 20.0,
                          ),
                          BoxShadow(
                            color: ColorTheme.loginGradientEnd,
                            offset: Offset(1.0, 6.0),
                            blurRadius: 20.0,
                          ),
                        ],
                        gradient: LinearGradient(
                            colors: [
                              ColorTheme.loginGradientEnd,
                              ColorTheme.loginGradientStart
                            ],
                            begin: FractionalOffset(0.2, 0.2),
                            end: FractionalOffset(1.0, 1.0),
                            stops: [0.0, 1.0],
                            tileMode: TileMode.clamp),
                      ),
                      child: MaterialButton(
                          highlightColor: Colors.transparent,
                          splashColor: ColorTheme.loginGradientEnd,
                          shape: const RoundedRectangleBorder(
                              borderRadius:
                                  BorderRadius.all(Radius.circular(5.0))),
                          onPressed: () => Navigator.pushNamed(
                              context, 'CreateCardButtonPage'),
                          child: const Text(
                            "CreateCard",
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: 25.0,
                                fontFamily: "WorkSansBold"),
                          )
                          // showInSnackBar("Login button pressed")),
                          )),
                ),
                const SizedBox(
                  height: 20,
                ),
                AnimatedContainer(
                  duration: const Duration(seconds: 5),
                  curve: Curves.bounceIn,
                  child: GridView.count(
                    crossAxisSpacing: 5,
                    crossAxisCount: 2,
                    shrinkWrap: true,
                    scrollDirection: Axis.vertical,
                    physics: const ScrollPhysics(),
                    children: const [
                      makeDashboardItem(
                        title: "Profile",
                        icon: Icons.account_circle_outlined,
                        route: 'ProfilePage',
                      ),
                      makeDashboardItem(
                          title: "MyCard",
                          icon: Icons.credit_card_sharp,
                          route: 'MyCard'),
                      makeDashboardItem(
                        title: "About us",
                        icon: Icons.diversity_3_outlined,
                        route: 'AboutusPage',
                      ),
                      makeDashboardItem(
                        title: "Send feedback",
                        icon: Icons.feedback_outlined,
                        route: 'SendFeedbackPage',
                      ),
                    ],
                  ),
                )
              ]),
            )));
  }
}

class makeDashboardItem extends StatelessWidget {
  final String title;
  final IconData icon;
  final String route;

  const makeDashboardItem(
      {super.key,
      required this.title,
      required this.icon,
      required this.route});
  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2.0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(5.0),
      ),
      margin: const EdgeInsets.all(18.0),
      child: Container(
          decoration: const BoxDecoration(color: Colors.white),
          child: InkWell(
            onTap: () {
                  Navigator.pushNamed(
                    context,
                    route,
                  );
            },
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisSize: MainAxisSize.min,
              verticalDirection: VerticalDirection.down,
              children: <Widget>[
                const SizedBox(height: 40.0),
                Center(
                    child: Icon(
                  icon,
                  size: 50.0,
                  color: Colors.black87,
                )),
                const SizedBox(height: 10.0),
                Center(
                  child: Text(title,
                      style: const TextStyle(
                          fontSize: 21.0,
                          color: Colors.black87,
                          fontWeight: FontWeight.w400,
                          fontFamily: 'WorkSansRegular')),
                )
              ],
            ),
          )),
    );
  }
}
