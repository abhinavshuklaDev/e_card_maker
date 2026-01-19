import 'dart:convert';
import 'package:e_card_maker/user/login_ui/style/theme.dart';
import 'package:e_card_maker/user/login_ui/ui/validate.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';
import '../utils/bubble_indication_painter.dart';
import 'package:http/http.dart' as http;
import '../../Profile/Pages/config.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  LoginPageState createState() => LoginPageState();
}

class LoginPageState extends State<LoginPage>
    with SingleTickerProviderStateMixin {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  final GlobalKey<FormState> _formKey1 = GlobalKey<FormState>();
  final GlobalKey<FormState> _formKey2 = GlobalKey<FormState>();
  final GlobalKey<FormState> _formKey3 = GlobalKey<FormState>();

  final FocusNode myFocusNodeEmailLogin = FocusNode();
  final FocusNode myFocusNodePasswordLogin = FocusNode();
  final FocusNode myFocusNodePassword = FocusNode();
  final FocusNode myFocusNodeEmail = FocusNode();
  final FocusNode myFocusNodeName = FocusNode();
  final FocusNode myFocusNodeContact = FocusNode();
  final FocusNode myFocusNodeInterest = FocusNode();
  final FocusNode myFocusNodeNewPasswordForgotPassword = FocusNode();

  TextEditingController loginEmailController = TextEditingController(text: 'abhinav.shukla@volansys.com');
  TextEditingController loginPasswordController = TextEditingController(text: '12345678');
  TextEditingController signupEmailController = TextEditingController(text: 'abhinav.shukla@volansys.com');
  TextEditingController signupNameController = TextEditingController(text: "Abhinav Shukla");
  TextEditingController signupPasswordController = TextEditingController(text: '123456789');
  TextEditingController signupConfirmPasswordController =
      TextEditingController(text: '123456789');
  TextEditingController signupContactController = TextEditingController(text: '6351349815');
  TextEditingController forgotPasswordNewPasswordController =
      TextEditingController();
  TextEditingController forgotPasswordEmailController = TextEditingController();

  late PageController _pageController;
  Color left = Colors.black;
  Color right = Colors.white;


  bool _showPasswordlogin = true;
  bool _showPasswordsignup = true;


  Future<void> login() async {
    if (_formKey2.currentState!.validate()) {

      Map<String,String> loginData = {
        "email" : loginEmailController.text,
        "password" : loginPasswordController.text
      };
      http.Response response = await http.post(Uri.parse(loginUrl),
          headers: {"Content-Type": "application/json"},
          body: jsonEncode(loginData)
      );
      var jsonResponse = jsonDecode(response.body);
      if(response.statusCode == 200 || response.statusCode == 201) {
        SharedPreferences prefs = await SharedPreferences.getInstance();
        var token = jsonResponse['token'];
        print(token);
        prefs.setString('jwt', token);
        Navigator.pushNamedAndRemoveUntil(
            context, "DashboardScreen", (_) => false);
      }else{
        print('Something Went Wrong');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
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
            child: Column(
              mainAxisSize: MainAxisSize.max,
              children: <Widget>[
                const Padding(padding: EdgeInsets.only(top: 95.0)),
                Padding(
                  padding: const EdgeInsets.only(top: 25.0),
                  child: _buildMenuBar(context),
                ),
                Expanded(
                  flex: 2,
                  child: PageView(
                    controller: _pageController,
                    onPageChanged: (i) {
                      if (i == 0) {
                        setState(() {
                          right = Colors.white;
                          left = Colors.black;
                        });
                      } else if (i == 1) {
                        setState(() {
                          right = Colors.black;
                          left = Colors.white;
                        });
                      }
                    },
                    children: <Widget>[
                      ConstrainedBox(
                        constraints: const BoxConstraints.expand(),
                        child: _buildSignIn(context),
                      ),
                      ConstrainedBox(
                        constraints: const BoxConstraints.expand(),
                        child: _buildSignUp(context),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    myFocusNodePassword.dispose();
    myFocusNodeEmail.dispose();
    myFocusNodeName.dispose();
    _pageController.dispose();
    super.dispose();
  }

  Future<void> registerUsers() async {
    if (_formKey1.currentState!.validate()) {
      Map<String, String> userData = {
        "name": signupNameController.text,
        "email": signupEmailController.text,
        "password": signupPasswordController.text,
        "contect": signupContactController.text,
      };

      http.Response response = await http.post(Uri.parse(registration),
          headers: {"Content-Type": "application/json"},
          body: jsonEncode(userData)
      );
      print("Response status: ${response.statusCode}");
      SharedPreferences prefs = await SharedPreferences.getInstance();
      var jsonResponse = jsonDecode(response.body);
      var token = jsonResponse['token'];
      print(token);
      prefs.setString('jwt', token);

      if(response.statusCode == 200 || response.statusCode == 201){
        Navigator.pushNamedAndRemoveUntil(context, 'DashboardScreen', (_) => false);
      }
    } else {
      var a = debugPrint('nothing');
      return a;
    }
  }

  @override
  void initState() {
    super.initState();
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);

    _pageController = PageController();
  }

  void showInSnackBar(String value) {
    FocusScope.of(context).requestFocus(FocusNode());
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(
        value,
        textAlign: TextAlign.center,
        style: const TextStyle(
            color: Colors.white,
            fontSize: 16.0,
            fontFamily: "WorkSansSemiBold"),
      ),
      backgroundColor: Colors.blue,
      duration: const Duration(seconds: 3),
    ));
  }

  Widget _buildMenuBar(BuildContext context) {
    return Container(
      width: 300.0,
      height: 50.0,
      decoration: const BoxDecoration(
        color: Color(0x552B2B2B),
        borderRadius: BorderRadius.all(Radius.circular(25.0)),
      ),
      child: CustomPaint(
        painter: TabIndicationPainter(pageController: _pageController),
        child: Padding(
          padding: const EdgeInsets.all(5.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: <Widget>[
              Expanded(
                child: ElevatedButton(
                  style: ButtonStyle(
                      shadowColor:
                          MaterialStateProperty.all(Colors.transparent),
                      backgroundColor:
                          MaterialStateProperty.all(Colors.transparent),
                      overlayColor:
                          MaterialStateProperty.all(Colors.transparent)),
                  onPressed: _onSignInButtonPress,
                  child: const Text(
                    "Existing",
                    style: TextStyle(
                        color: Colors.black,
                        fontSize: 16.0,
                        fontWeight: FontWeight.w500,
                        fontFamily: "WorkSansSemiBold"),
                  ),
                ),
              ),
              Container(height: 33.0, width: 1.0, color: Colors.white),
              Expanded(
                child: ElevatedButton(
                  style: ButtonStyle(
                      shadowColor:
                          const MaterialStatePropertyAll(Colors.transparent),
                      backgroundColor:
                          MaterialStateProperty.all(Colors.transparent),
                      overlayColor:
                          MaterialStateProperty.all(Colors.transparent)),
                  onPressed: _onSignUpButtonPress,
                  child: const Text(
                    "New",
                    style: TextStyle(
                        color: Colors.black,
                        fontSize: 16.0,
                        fontWeight: FontWeight.w500,
                        fontFamily: "WorkSansSemiBold"),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSignIn(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(top: 23.0),
      child: Column(
        children: <Widget>[
          Stack(
            clipBehavior: Clip.none,
            alignment: Alignment.topCenter,
            children: <Widget>[
              Card(
                elevation: 2.0,
                color: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8.0),
                ),
                child: SizedBox(
                  width: 300.0,
                  child: Form(
                    key: _formKey2,
                    child: Column(
                      children: <Widget>[
                        Padding(
                          padding: const EdgeInsets.only(
                              top: 20.0, bottom: 20.0, left: 25.0, right: 25.0),
                          child: TextFormField(
                            validator: (value) {
                              return Validator.validateEmail(value ?? "");
                            },
                            focusNode: myFocusNodeEmailLogin,
                            controller: loginEmailController,
                            keyboardType: TextInputType.emailAddress,
                            style: const TextStyle(
                                fontFamily: "WorkSansSemiBold",
                                fontSize: 16.0,
                                color: Colors.black),
                            decoration: const InputDecoration(
                              icon: Icon(
                                FontAwesomeIcons.envelope,
                                color: Colors.black,
                                size: 22.0,
                              ),
                              hintText: "Email Address",
                              hintStyle: TextStyle(
                                  fontFamily: "WorkSansSemiBold",
                                  fontSize: 17.0),
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(
                              bottom: 20.0, left: 25.0, right: 25.0),
                          child: TextFormField(
                            validator: (value) {
                              return Validator.validatePassword(value ?? "");
                            },
                            focusNode: myFocusNodePasswordLogin,
                            controller: loginPasswordController,
                            obscureText: _showPasswordlogin,
                            style: const TextStyle(
                                fontFamily: "WorkSansSemiBold",
                                fontSize: 16.0,
                                color: Colors.black),
                            decoration: InputDecoration(
                              icon: const Icon(
                                FontAwesomeIcons.lock,
                                size: 22.0,
                                color: Colors.black,
                              ),
                              hintText: "Password",
                              hintStyle: const TextStyle(
                                  fontFamily: "WorkSansSemiBold",
                                  fontSize: 17.0),
                              suffixIcon: GestureDetector(
                                onTap: () {
                                  setState(() {
                                    _showPasswordlogin = !_showPasswordlogin;
                                  });
                                },
                                child: Icon(
                                  _showPasswordlogin
                                      ? Icons.visibility
                                      : Icons.visibility_off,
                                  size: 15.0,
                                  color: Colors.black,
                                ),
                              ),
                            ),
                          ),
                        ),
                        Container(
                          decoration: const BoxDecoration(
                            borderRadius:
                                BorderRadius.all(Radius.circular(5.0)),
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
                              onPressed: login,
                              child: const Padding(
                                padding: EdgeInsets.symmetric(
                                    vertical: 10.0, horizontal: 42.0),
                                child: Text(
                                  "LOGIN",
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 25.0,
                                      fontFamily: "WorkSansBold"),
                                ),
                              )
                              // showInSnackBar("Login button pressed")),
                              ),
                        )
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.only(top: 10.0),
            child: ElevatedButton(
                onPressed: () {
                  showDialog(
                      context: context,
                      builder: (BuildContext context) {
                        return AlertDialog(
                            title: const Text('Reset Password'),
                            actions: [
                              Form(
                                key: _formKey3,
                                child: Column(
                                  children: [
                                    TextFormField(
                                      validator: (value) {
                                        if (value == null || value.isEmpty) {
                                          return 'Enter Email';
                                        }
                                        return null;
                                      },
                                      focusNode: myFocusNodeEmail,
                                      controller: forgotPasswordEmailController,
                                      keyboardType: TextInputType.emailAddress,
                                      style: const TextStyle(
                                          fontFamily: "WorkSansSemiBold",
                                          fontSize: 16.0,
                                          color: Colors.black),
                                      decoration: const InputDecoration(
                                        icon: Icon(
                                          FontAwesomeIcons.envelope,
                                          color: Colors.black,
                                          size: 22.0,
                                        ),
                                        hintText: "Email Address",
                                        hintStyle: TextStyle(
                                            fontFamily: "WorkSansSemiBold",
                                            fontSize: 17.0),
                                      ),
                                    ),
                                    const SizedBox(
                                      height: 15,
                                    ),
                                    Center(
                                      child: ElevatedButton(
                                          onPressed: () async{
                                            if (_formKey3.currentState!
                                                .validate()) {
                                              Map<String,String> forgotData = {
                                                'email':forgotPasswordEmailController.text
                                              };
                                              http.Response response = await http.post(Uri.parse(forgotUrl),
                                                  headers: {"Content-Type": "application/json"},
                                                  body: jsonEncode(forgotData)
                                              );
                                              print(response.statusCode);
                                                  if(response.statusCode == 200 || response.statusCode ==201){
                                                    showDialog(context: context, builder: (builder) {
                                                      return AlertDialog(
                                                        title: Text(
                                                          'Email Address Sent',
                                                          style: TextStyle(
                                                              fontStyle: FontStyle
                                                                  .italic,
                                                              fontSize: 25,
                                                              fontFamily: 'WorkSansMedium',
                                                              fontWeight: FontWeight
                                                                  .w800),),
                                                        content: Padding(
                                                          padding: EdgeInsets
                                                              .only(top: 20,
                                                              left: 88.0),
                                                          child: ElevatedButton(
                                                              style: ButtonStyle(
                                                                padding: MaterialStatePropertyAll(EdgeInsets.only(left: 30,right: 30))
                                                              ),
                                                              onPressed: () =>
                                                                  Navigator.of(
                                                                      context).pop(),
                                                              child: Text(
                                                                  'OK')),
                                                        ),
                                                      );
                                                    });


                                                  }
                                            }
                                          },
                                          child: const Text(
                                            "Reset Password",
                                            style: TextStyle(
                                                decoration:
                                                    TextDecoration.underline,
                                                color: Colors.white,
                                                fontSize: 16.0,
                                                fontFamily: "WorkSansMedium"),
                                          )),
                                    ),
                                  ],
                                ),
                              ),
                            ]);
                      });
                },
                child: const Text(
                  "Forgot Password?",
                  style: TextStyle(
                      decoration: TextDecoration.underline,
                      color: Colors.white,
                      fontSize: 16.0,
                      fontFamily: "WorkSansMedium"),
                )),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 10.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                        colors: [
                          Colors.white10,
                          Colors.white,
                        ],
                        begin: FractionalOffset(0.0, 0.0),
                        end: FractionalOffset(1.0, 1.0),
                        stops: [0.0, 1.0],
                        tileMode: TileMode.clamp),
                  ),
                  width: 100.0,
                  height: 1.0,
                ),
                const Padding(
                  padding: EdgeInsets.only(left: 15.0, right: 15.0),
                  child: Text(
                    "Or",
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 16.0,
                        fontFamily: "WorkSansMedium"),
                  ),
                ),
                Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                        colors: [
                          Colors.white,
                          Colors.white10,
                        ],
                        begin: FractionalOffset(0.0, 0.0),
                        end: FractionalOffset(1.0, 1.0),
                        stops: [0.0, 1.0],
                        tileMode: TileMode.clamp),
                  ),
                  width: 100.0,
                  height: 1.0,
                ),
              ],
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Padding(
                padding: const EdgeInsets.only(top: 10.0, right: 40.0),
                child: GestureDetector(
                  onTap: () =>
                      launchUrl(Uri.parse('https://www.facebook.com/yourpage')),
                  child: Container(
                    padding: const EdgeInsets.all(15.0),
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white,
                    ),
                    child: const Icon(
                      FontAwesomeIcons.facebookF,
                      color: Color(0xFF0084ff),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 10.0),
                child: GestureDetector(
                  onTap: () =>
                      launchUrl(Uri.parse('https://www.google.com/yourpage')),
                  child: Container(
                    padding: const EdgeInsets.all(15.0),
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white,
                    ),
                    child: const Icon(
                      FontAwesomeIcons.google,
                      color: Color(0xFF0084ff),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSignUp(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(top: 23.0),
      child: Column(
        children: <Widget>[
          Stack(
            clipBehavior: Clip.none,
            alignment: Alignment.topCenter,
            children: <Widget>[
              SizedBox(
                width: 300,
                child: Form(
                  autovalidateMode: AutovalidateMode.always,
                  key: _formKey1,
                  child: Card(
                    elevation: 2.0,
                    color: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                    child: Column(
                      children: <Widget>[
                        Padding(
                          padding:
                              const EdgeInsets.only(left: 25.0, right: 25.0),
                          child: TextFormField(
                            validator: (value) =>
                                Validator.validateName(value ?? ""),
                            focusNode: myFocusNodeName,
                            controller: signupNameController,
                            keyboardType: TextInputType.text,
                            textCapitalization: TextCapitalization.words,
                            style: const TextStyle(
                                fontFamily: "WorkSansSemiBold",
                                fontSize: 16.0,
                                color: Colors.black),
                            decoration: const InputDecoration(
                              icon: Icon(
                                FontAwesomeIcons.user,
                                color: Colors.black,
                              ),
                              hintText: "Name",
                              hintStyle: TextStyle(
                                  fontFamily: "WorkSansSemiBold",
                                  fontSize: 16.0),
                            ),
                          ),
                        ),
                        Padding(
                          padding:
                              const EdgeInsets.only(left: 25.0, right: 25.0),
                          child: TextFormField(
                            validator: (value) =>
                                Validator.validateEmail(value ?? ""),
                            focusNode: myFocusNodeEmail,
                            controller: signupEmailController,
                            keyboardType: TextInputType.emailAddress,
                            style: const TextStyle(
                                fontFamily: "WorkSansSemiBold",
                                fontSize: 16.0,
                                color: Colors.black),
                            decoration: const InputDecoration(
                              icon: Icon(
                                FontAwesomeIcons.envelope,
                                color: Colors.black,
                              ),
                              hintText: "Email Address",
                              hintStyle: TextStyle(
                                  fontFamily: "WorkSansSemiBold",
                                  fontSize: 16.0),
                            ),
                          ),
                        ),
                        Padding(
                          padding:
                              const EdgeInsets.only(left: 25.0, right: 25.0),
                          child: TextFormField(
                            validator: (value) =>
                                Validator.validatePhoneNumber(value ?? ""),
                            focusNode: myFocusNodeContact,
                            controller: signupContactController,
                            keyboardType: TextInputType.number,
                            style: const TextStyle(
                                fontFamily: "WorkSansSemiBold",
                                fontSize: 16.0,
                                color: Colors.black),
                            decoration: const InputDecoration(
                              icon: Icon(
                                FontAwesomeIcons.addressBook,
                                color: Colors.black,
                              ),
                              hintText: "Contact",
                              hintStyle: TextStyle(
                                  fontFamily: "WorkSansSemiBold",
                                  fontSize: 16.0),
                            ),
                          ),
                        ),
                        Padding(
                          padding:
                              const EdgeInsets.only(left: 25.0, right: 25.0),
                          child: TextFormField(
                            validator: (value) =>
                                Validator.validatePassword(value ?? ""),
                            focusNode: myFocusNodePassword,
                            controller: signupPasswordController,
                            obscureText: _showPasswordsignup,
                            style: const TextStyle(
                                fontFamily: "WorkSansSemiBold",
                                fontSize: 16.0,
                                color: Colors.black),
                            decoration: InputDecoration(
                              icon: const Icon(
                                FontAwesomeIcons.lock,
                                color: Colors.black,
                              ),
                              hintText: "Password",
                              hintStyle: const TextStyle(
                                  fontFamily: "WorkSansSemiBold",
                                  fontSize: 16.0),
                              suffixIcon: GestureDetector(
                                onTap: () {
                                  setState(() {
                                    _showPasswordsignup = !_showPasswordsignup;
                                  });
                                },
                                child: Icon(
                                  _showPasswordsignup
                                      ? Icons.visibility
                                      : Icons.visibility_off,
                                  size: 15.0,
                                  color: Colors.black,
                                ),
                              ),
                            ),
                          ),
                        ),
                        Padding(
                          padding:
                              const EdgeInsets.only(left: 25.0, right: 25.0),
                          child: TextFormField(
                            validator: (value) {
                              if (value == null ||
                                  value.isEmpty ||
                                  signupConfirmPasswordController.text !=
                                      signupPasswordController.text) {
                                return 'Enter Same Password';
                              }
                              return null;
                            },
                            controller: signupConfirmPasswordController,
                            obscureText: _showPasswordsignup,
                            style: const TextStyle(
                                fontFamily: "WorkSansSemiBold",
                                fontSize: 16.0,
                                color: Colors.black),
                            decoration: InputDecoration(
                              icon: const Icon(
                                FontAwesomeIcons.lock,
                                color: Colors.black,
                              ),
                              hintText: "Confirm Password",
                              hintStyle: const TextStyle(
                                  fontFamily: "WorkSansSemiBold",
                                  fontSize: 16.0),
                              suffixIcon: GestureDetector(
                                onTap: () {
                                  setState(() {
                                    _showPasswordsignup = !_showPasswordsignup;
                                  });
                                },
                                child: Icon(
                                  _showPasswordsignup
                                      ? Icons.visibility
                                      : Icons.visibility_off,
                                  size: 15.0,
                                  color: Colors.black,
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(
                          height: 15,
                        ),
                        Container(
                          decoration: const BoxDecoration(
                            borderRadius:
                                BorderRadius.all(Radius.circular(5.0)),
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
                            onPressed: registerUsers,
                            child: const Padding(
                              padding: EdgeInsets.symmetric(
                                  vertical: 10.0, horizontal: 42.0),
                              child: Text(
                                "SIGN UP",
                                style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 25.0,
                                    fontFamily: "WorkSansBold"),
                              ),
                            ),
                          ),
                        )
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _onSignInButtonPress() {
    _pageController.animateToPage(0,
        duration: const Duration(milliseconds: 500), curve: Curves.decelerate);
  }

  void _onSignUpButtonPress() {
    _pageController.animateToPage(1,
        duration: const Duration(milliseconds: 500), curve: Curves.decelerate);
  }
}
