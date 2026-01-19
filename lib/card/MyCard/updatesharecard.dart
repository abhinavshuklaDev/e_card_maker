import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:share/share.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

class UpdateShareCard extends StatefulWidget {
  const UpdateShareCard({Key? key}) : super(key: key);

  @override
  State<UpdateShareCard> createState() => _UpdateShareCardState();
}

class _UpdateShareCardState extends State<UpdateShareCard> {
  TextEditingController? controller;

  @override
  void initState() {
    super.initState();
  }

  Future<String> linkUrl() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    var token = prefs.get('jwt');
    var id = prefs.get('key');
    const url = 'http://192.168.6.141:5000/';
    var cardShareUrl = url + "api/cards/mycards/$id/share";
    http.Response response = await http
        .get(Uri.parse(cardShareUrl), headers: {"Cookie": "jwt=$token"});
    var jsonResponse = jsonDecode(response.body);
    String data = jsonResponse['link'];
    return data;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade800,
      body: SizedBox(
        width: 500,
        height: 1000,
        child: ListView(
          scrollDirection: Axis.vertical,
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 85.0),
              child: Center(
                  child: FutureBuilder<String>(
                future: linkUrl(),
                builder: (context, snapshot) {
                  return QrImage(
                    data: '${snapshot.data}',
                    version: QrVersions.auto,
                    size: 270,
                    backgroundColor: Colors.white,
                  );
                },
              )),
            ),
            const SizedBox(
              height: 35,
            ),
            Center(
              child: Container(
                height: 35,
                width: 35,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Center(
                  child: Text(
                    'Or',
                    style: TextStyle(
                      fontWeight: FontWeight.w800,
                      fontSize: 16,
                      color: Colors.black,
                      // backgroundColor: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(
              height: 35,
            ),
            Center(
              child: ElevatedButton(
                style: const ButtonStyle(
                    elevation: MaterialStatePropertyAll(5),
                    shape: MaterialStatePropertyAll(RoundedRectangleBorder(
                        borderRadius: BorderRadius.all(Radius.circular(18.0)))),
                    padding: MaterialStatePropertyAll(EdgeInsets.all(16))),
                onPressed: () async {
                  SharedPreferences prefs =
                      await SharedPreferences.getInstance();
                  var token = prefs.get('jwt');
                  var id = prefs.get('key');
                  const url = 'http://192.168.6.141:5000/';
                  var cardShareUrl = url + "api/cards/mycards/$id/share";
                  http.Response response = await http.get(
                      Uri.parse(cardShareUrl),
                      headers: {"Cookie": "jwt=$token"});
                  var jsonResponse = jsonDecode(response.body);
                  await Share.share('$jsonResponse', subject: 'generate link');
                },
                child: const Text(
                  'Share Link',
                  style: TextStyle(
                      fontSize: 16,
                      fontFamily: 'WorkSansRegular',
                      fontWeight: FontWeight.w500),
                ),
              ),
            ),
            const SizedBox(
              height: 35,
            ),
            Center(
              child: Container(
                height: 35,
                width: 35,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Center(
                  child: Text(
                    'Or',
                    style: TextStyle(
                      fontWeight: FontWeight.w800,
                      fontSize: 16,
                      color: Colors.black,
                      // backgroundColor: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(
              height: 35,
            ),
            Center(
              child: ElevatedButton(
                style: const ButtonStyle(
                    elevation: MaterialStatePropertyAll(5),
                    shape: MaterialStatePropertyAll(RoundedRectangleBorder(
                        borderRadius: BorderRadius.all(Radius.circular(18.0)))),
                    padding: MaterialStatePropertyAll(EdgeInsets.all(16))),
                onPressed: () async {
                  await currentLocation();
                  Navigator.pushNamed(context, 'GeoFencing');
                },
                child: const Text(
                  'GeoFencing',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                    fontFamily: 'WorkSansRegular',
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  Future<void> currentLocation() async {
    var latitude = "";
    var longitude = "";
    Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.best);
    latitude = position.latitude.toString();
    longitude = position.longitude.toString();
    print(latitude);
    print(longitude);
  }
}
