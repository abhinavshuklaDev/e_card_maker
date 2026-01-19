import 'dart:convert';
import 'package:e_card_maker/user/DashboardScreen/Search/SearchModel.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';

class SearchCard extends StatefulWidget {
  const SearchCard({Key? key}) : super(key: key);

  @override
  State<SearchCard> createState() => _SearchCardState();
}

class _SearchCardState extends State<SearchCard> {
  SearchModel? searchModel;
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _categoryController = TextEditingController();

  List<SearchModel> searchCard = [];

  @override
  void dispose() {
    super.dispose();
    _titleController.dispose();
    _categoryController.dispose();
  }


  Future<List<SearchModel>?> fetchData() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    var token = prefs.get('jwt');
    String btitle= _titleController.text;
    String category = _categoryController.text;
    String search = 'btitle=$btitle&category=$category';
    var searchUrl ='http://192.168.6.141:5000/api/cards/search?$search';
    if (btitle.isNotEmpty && category.isNotEmpty) {
      var response = await http.get(Uri.parse(searchUrl), headers: {'Cookie': 'jwt=$token'});
      print(response.statusCode);
      if (response.statusCode == 200) {
        List list = jsonDecode(response.body);
        searchCard = list.map((e) => SearchModel.fromJson(e)).toList();
        return searchCard;
      }
    } else if (btitle.isNotEmpty &&category.isEmpty) {
      var search = 'btitle=$btitle';
      var titleUrl =
          'http://192.168.6.141:5000/api/cards/search?$search';
      var response = await http
          .get(Uri.parse(titleUrl), headers: {'Cookie': 'jwt=$token'});
      if (response.statusCode == 200) {
        List list = jsonDecode(response.body);
        searchCard = list.map((e) => SearchModel.fromJson(e)).toList();
        return searchCard;
      }
    } else if (btitle.isEmpty && category.isNotEmpty) {
      var search = 'category=$category';
      var categoryUrl ='http://192.168.6.141:5000/api/cards/search?$search';
      var response = await http.get(Uri.parse(categoryUrl), headers: {'Cookie': 'jwt=$token'});
      if (response.statusCode == 200) {
        List list = jsonDecode(response.body);
        searchCard = list.map((e) => SearchModel.fromJson(e)).toList();
        return searchCard;
      }
    }
  }

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: Colors.white,
      body: ListView(
        scrollDirection: Axis.vertical,
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Container(
              height: 220,
              width: 220,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: Colors.grey.shade300
              ),
              child: Padding(
                padding: const EdgeInsets.all(18.0),
                child: Form(
                  key: _formKey,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      TextFormField(
                        controller: _titleController,
                        decoration: InputDecoration(
                            labelText: 'Title',
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10.0))),
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      TextFormField(
                        controller: _categoryController,
                        decoration: InputDecoration(
                            labelText: 'Category',
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10.0))),
                      ),
                      const SizedBox(height: 7,),
                      ElevatedButton(
                        onPressed: () {
                          setState(() {
                             fetchData();
                          });
                        },
                        style: const ButtonStyle(
                          backgroundColor: MaterialStatePropertyAll(Colors.blueGrey)
                        ),
                        child: const Text('Search',style: TextStyle(
                          fontSize: 16,
                          color: Colors.black
                        ),),
                      )
                    ],
                  ),
                ),
              ),
            ),
          ),
          GridView.builder(
            physics: const BouncingScrollPhysics(),
            shrinkWrap: true,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisSpacing: 5.0,
              crossAxisCount: 2,
              childAspectRatio: MediaQuery.of(context).size.width /
                  (MediaQuery.of(context).size.height / 1.5),
            ),
            itemCount: searchCard.length,
            scrollDirection: Axis.vertical,
            itemBuilder: (BuildContext context, int index) {
              return Card(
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
                        child: Image.asset('assets/images/logo.png'),
                      ),
                    ),
                    const SizedBox(
                      height: 5,
                    ),
                    Text(
                      "${searchCard[index].title}",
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
                     ' ${searchCard[index].category}',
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
                      padding: const EdgeInsets.only(left: 28.0, right: 28),
                      child: Card(
                        color: Colors.white,
                        child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              const Icon(
                                Icons.phone,
                                color: Colors.teal,
                                size: 18,
                              ),
                              Text(
                                "${searchCard[index].phoneNumber}",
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
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              const Icon(
                                Icons.email,
                                color: Colors.teal,
                                size: 18,
                              ),
                              Flexible(
                                child: Text(
                                  '${searchCard[index].email}',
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
                      padding: const EdgeInsets.only(left: 28.0, right: 28),
                      child: Card(
                        color: Colors.white,
                        child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              const Icon(
                                Icons.home,
                                color: Colors.teal,
                                size: 18,
                              ),
                              Flexible(
                                fit: FlexFit.loose,
                                child: Text(
                                  '${searchCard[index].address}',
                                  style: TextStyle(
                                    fontSize: 8.0,
                                    fontFamily: 'Source Sans Pro',
                                    color: Colors.teal.shade900,
                                  ),
                                )
                              ),
                            ]),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(
                          left: 15.0, right: 15, bottom: 15, top: 8),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          InkWell(
                              onTap: () {
                                const AnimatedOpacity(
                                  opacity: 0.5,
                                  duration: Duration(milliseconds: 500),
                                  curve: Curves.bounceIn,
                                );
                                launchUrl(Uri.parse(
                                    " ${searchCard[index].facebookLink},"));
                              },
                              child: Image.network(
                                'https://upload.wikimedia.org/wikipedia/commons/0/05/Facebook_Logo_%282019%29.png',
                                scale: 85,
                              )),
                          InkWell(
                              onTap: () {
                                const AnimatedOpacity(
                                    opacity: 0.5,
                                    duration: Duration(milliseconds: 500),
                                    curve: Curves.bounceIn);
                                launchUrl(Uri.parse(
                                  '${searchCard[index].instagramLink}',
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
                                    duration: Duration(milliseconds: 500),
                                    curve: Curves.bounceIn);
                                launchUrl(Uri.parse(
                                  " ${searchCard[index].linkdinLink}",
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
              );
            },
          )
        ],
      ),
    );
  }
}
