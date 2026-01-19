import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../login_ui/style/theme.dart';

class AboutusPage extends StatefulWidget {
  const AboutusPage({Key? key}) : super(key: key);

  @override
  State<AboutusPage> createState() => _AboutusPageState();
}

class _AboutusPageState extends State<AboutusPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: const Text('About us',style: TextStyle(
            fontFamily: 'WorkSansMedium'
          ),),
          backgroundColor: Colors.pinkAccent,
        ),
        body: NotificationListener<OverscrollIndicatorNotification>(
          onNotification: (overscroll) {
            overscroll.disallowIndicator();
            return true;
          },
          child: SingleChildScrollView(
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
                padding: const EdgeInsets.only(top: 5.0,bottom: 5),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    SizedBox(
                      height: 70,
                      child: Card(
                        elevation: 2,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.0)),
                        margin: const EdgeInsets.only(top: 10,bottom: 5),
                        child: Image.asset(
                          'assets/images/logo.png',
                          width: 240,
                          height: 110,
                          fit: BoxFit.fill,
                        ),
                      ),
                    ),
                    Container(
                        width: 370,
                        padding: const EdgeInsets.only(top: 20),
                        child: const Text(
                          'Easiest tool on the market to design just about anything: greeting cards, web graphics, invitations, you name it. Oh, and its free. The tool comes with customizable templates, beautiful ready-to-use fonts, and images. The possibilities are endless.',
                          style: TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.w500,
                            fontSize: 17,
                            fontStyle: FontStyle.italic,
                            fontFamily: 'WorkSansMedium',
                          ),
                        )
                    ),
                    const SizedBox(height: 8),
                    Container(
                        width: 370,
                        padding: const EdgeInsets.all(8),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Contact Us:',
                              style: TextStyle(
                                color: Colors.black,
                                fontWeight: FontWeight.w500,
                                fontSize: 18,
                                fontStyle: FontStyle.italic,
                                fontFamily: 'WorkSansMedium',
                              ),
                            ),
                            const SizedBox(height: 8),
                            const ListTile(
                              leading: Icon(Icons.location_on,color:Colors.black),
                              title: Text('Block A - 7th Floor, Safal Profitaire, Corporate Rd, Prahlad Nagar,',style: TextStyle(
                                color: Colors.black,
                                // fontWeight: FontWeight.w500,
                                fontSize: 15,
                                fontStyle: FontStyle.italic,
                                fontFamily: 'WorkSansMedium',
                              ),),
                              subtitle: Text('Ahmedabad, Gujarat 380015',style: TextStyle(
                                color: Colors.black,
                                // fontWeight: FontWeight.w500,
                                fontSize: 15,
                                fontStyle: FontStyle.italic,
                                fontFamily: 'WorkSansMedium',
                              ),),
                            ),
                            const ListTile(
                              leading: Icon(Icons.phone,color:Colors.black),
                              title: Text('079 4004 1994',style: TextStyle(
                                color: Colors.black,
                                // fontWeight: FontWeight.w500,
                                fontSize: 15,
                                fontStyle: FontStyle.italic,
                                fontFamily: 'WorkSansMedium',
                              ),),
                            ),
                            const ListTile(
                              leading: Icon(Icons.email,color:Colors.black),
                              title: Text('Recruitment@volansys.com',style: TextStyle(
                                color: Colors.black,
                                // fontWeight: FontWeight.w500,
                                fontSize: 15,
                                fontStyle: FontStyle.italic,
                                fontFamily: 'WorkSansMedium',
                              ),),
                            ),
                            const SizedBox(height: 8,),
                            Container(
                                width: 300,
                                padding: const EdgeInsets.all(8),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text(
                                      'Follow Us:',
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontWeight: FontWeight.w500,
                                        fontSize: 18,
                                        fontStyle: FontStyle.italic,
                                        fontFamily: 'WorkSansMedium',
                                      ),
                                    ),
                                    const SizedBox(height: 5),
                                    ListTile(
                                      leading: const Icon(Icons.link,color:Colors.black),
                                      title: const Text('Facebook',style: TextStyle(
                                        color: Colors.black,
                                        // fontWeight: FontWeight.w500,
                                        fontSize: 15,
                                        fontStyle: FontStyle.italic,
                                        fontFamily: 'WorkSansMedium',
                                      ),),
                                      onTap: () => launchUrl(Uri.parse('https://www.facebook.com/yourpage')),
                                    ),
                                    ListTile(
                                      leading: const Icon(Icons.link,color:Colors.black),
                                      title: const Text('Twitter',style: TextStyle(
                                        color: Colors.black,
                                        // fontWeight: FontWeight.w500,
                                        fontSize: 15,
                                        fontStyle: FontStyle.italic,
                                        fontFamily: 'WorkSansMedium',
                                      ),),
                                      onTap: () => launchUrl(Uri.parse('https://www.twitter.com/yourpage')),
                                    ),
                                    ListTile(
                                      leading: const Icon(Icons.link,color: Colors.black,),
                                      title: const Text('Instagram',style: TextStyle(
                                        color: Colors.black,
                                        // fontWeight: FontWeight.w500,
                                        fontSize: 15,
                                        fontStyle: FontStyle.italic,
                                        fontFamily: 'WorkSansMedium',
                                      ),),
                                      onTap: () => launchUrl(Uri.parse('https://www.instagram.com/yourpage')),
                                    ),
                                  ],
                                )
                            )
                          ],
                        )
                    )

                  ],
                ),
              ),
            ),
          ),
        ));
  }
}
