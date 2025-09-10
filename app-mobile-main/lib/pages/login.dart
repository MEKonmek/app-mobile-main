import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:my_first_app/config/config.dart';
import 'package:my_first_app/models/request/customers_login_post_req.dart';
import 'package:my_first_app/models/response/customersLoginPostRes.dart';
import 'package:my_first_app/pages/register.dart';
import 'package:http/http.dart' as http;
import 'package:my_first_app/pages/showtrip.dart';

class LoginPracticePage extends StatefulWidget {
  const LoginPracticePage({super.key});

  @override
  State<LoginPracticePage> createState() => _LoginPracticePageState();
}

class _LoginPracticePageState extends State<LoginPracticePage> {
  String text = '';
  int count = 0;
  String phoneNo = '', txt = '';
  var phoneCtl = TextEditingController();
  var passCtl = TextEditingController();
  String url = '';

  @override
  void initState() {
    super.initState();
    Configuration.getConfig().then((value) {
      url = value['apiEndpoint'];
    });
  }

  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            GestureDetector(
              onDoubleTap: () {
                log('Image double tap');
              },
              child: Image.asset('assets/images/logo.png'),
            ),
            Padding(
              padding: const EdgeInsets.all(30.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'หมายเลขโทรศัพท์',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color.fromARGB(255, 119, 24, 141),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 8.0, bottom: 16.0),
                    child: TextField(
                      controller: phoneCtl,
                      decoration: const InputDecoration(
                        border: OutlineInputBorder(borderSide: BorderSide(width: 1)),
                      ),
                    ),
                  ),
                  const Text(
                    'รหัสผ่าน',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color.fromARGB(255, 131, 26, 141),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 8.0, bottom: 16.0),
                    child: TextField(
                      controller: passCtl,
                      obscureText: true,
                      decoration: const InputDecoration(
                        border: OutlineInputBorder(borderSide: BorderSide(width: 1)),
                      ),
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      TextButton(
                        onPressed: register,
                        child: const Text('ลงทะเบียนใหม่'),
                      ),
                      FilledButton(
                        onPressed: login,
                        child: const Text('เข้าสู่ระบบ'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 80.0),
              child: Text(
                txt,
                style: TextStyle(color: Color.fromARGB(255, 223, 7, 7)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void login() async {
    // var data = {
    //   "phone": "0817399999",
    //   "password": "1111"
    // };

    CustomersLoginPostRequest model = CustomersLoginPostRequest(phone: phoneCtl.text, password: passCtl.text);

    http
        .post(
      Uri.parse("$url/customers/login"),
      headers: {
        "Content-Type": "application/json; charset=utf-8"
      },
      body: customersLoginPostRequestToJson(model),
    )
        .then((value) {
      CustomersLoginPostResponse customerLoginPostResponse = customersLoginPostResponseFromJson(value.body);

      log(customerLoginPostResponse.customer.fullname);
      log(value.body);

      Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ShowtripPracticePage(idx: customerLoginPostResponse.customer.idx),
          ));
    }).catchError((error) {
      log('Error $error');
    });
  }

  void register() {
    Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => const RegisterPracticePage(),
        ));
  }
}
