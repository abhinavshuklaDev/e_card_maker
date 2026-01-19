import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import '../login_ui/style/theme.dart';
import 'package:rating_dialog/rating_dialog.dart';



class SendFeedbackPage extends StatefulWidget {
  const SendFeedbackPage({Key? key}) : super(key: key);

  @override
  State<SendFeedbackPage> createState() => _SendFeedbackPageState();
}

enum Availability { loading, available, unavailable }

class _SendFeedbackPageState extends State<SendFeedbackPage> {
  final TextEditingController  _controller = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: const Text(
            'SendFeedback',
            style: TextStyle(fontFamily: 'WorkSansMedium'),
          ),
          centerTitle: true,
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
                child: SizedBox(
                  height: 200,
                  child: Padding(
                    padding: const EdgeInsets.only(
                        top: 50.0, left: 20, right: 15, bottom: 480),
                    child: Card(
                      elevation: 2.0,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          const Padding(
                            padding: EdgeInsets.all(10.0),
                            child: Text(
                              ' App Review ',
                              style: TextStyle(
                                  fontFamily: 'WorkSansMedium',
                                  fontSize: 18,
                                  color: Colors.black),
                            ),
                          ),
                           Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: TextField(
                              controller: _controller,
                              keyboardType: TextInputType.text,
                              autocorrect: true,
                              maxLines: null,
                              style: const TextStyle(
                                  fontStyle: FontStyle.italic,
                                  fontFamily: 'WorkSansMedium'),
                              decoration:
                                  const InputDecoration(hintText: 'App Feedback'),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(top: 10.0),
                            child: ElevatedButton(
                              onPressed: () {
                                print(_controller.text);
                                showDialog(
                                    context: context,
                                    builder: (BuildContext context) {
                                      return RatingDialog(
                                        title: const Text('Give Us Rate'),
                                        submitButtonText: 'Submit',
                                        onCancelled: () => Navigator.pushNamedAndRemoveUntil(
                                            context, "DashboardScreen", (_) => false),
                                        onSubmitted: (response) {
                                          Navigator.pushNamedAndRemoveUntil(
                                              context, "DashboardScreen", (_) => false);
                                          // _showDialog();
                                          _showToast();
                                          print('rating: ${response.rating}, '
                                              'comment: ${response.comment}');

                                          if (response.rating < 3.0) {
                                            print('response.rating: ${response.rating}');
                                          } else {
                                            Container();
                                          }
                                        },
                                      );
                                    });
                              },
                              child: const Text(
                                'Send Review',
                                style: TextStyle(
                                    fontSize: 20, fontFamily: 'WorkSansMedium'),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            )));

  }
  FToast? fToast;
  @override
  void initState() {
    super.initState();
    fToast = FToast();
    fToast?.init(context);
  }
  _showToast() {
    fToast?.showToast(
      child: const AlertDialog(
        title: Text('Thank You',
            style:TextStyle(
            fontStyle: FontStyle.italic,
            fontSize: 25,
            fontFamily: 'WorkSansMedium',
            fontWeight: FontWeight.w800),),
        content: Padding(
          padding: EdgeInsets.only(left: 28.0),
          child: Icon(Icons.check_circle_outline_rounded,size: 45,weight: 25.0,),
        ),
      ),
      gravity: ToastGravity.CENTER,
      toastDuration: const Duration(seconds: 2),
    );
  }
}
