import 'package:cnattendance/provider/profileprovider.dart';
import 'package:cnattendance/widget/profile/basicdetail.dart';
import 'package:cnattendance/widget/profile/bankdetail.dart';
import 'package:cnattendance/widget/profile/companydetail.dart';
import 'package:cnattendance/widget/radialDecoration.dart';
import 'package:flutter/material.dart';
import 'package:flutter_translate/flutter_translate.dart';
import 'package:provider/provider.dart';
import 'package:cnattendance/widget/profile/heading.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../../provider/themecontroller.dart';

class EmployeeIdScreen extends StatefulWidget {
  static const routeName = '/EmployeeIdScreen';
  String html;

  EmployeeIdScreen(this.html);

  @override
  State<StatefulWidget> createState() => EmployeeIdScreenState();
}

class EmployeeIdScreenState extends State<EmployeeIdScreen> {
  var controller = WebViewController();

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback(
      (timeStamp) {
        controller = WebViewController()
          ..setJavaScriptMode(JavaScriptMode.unrestricted)
          ..setNavigationDelegate(
            NavigationDelegate(
              onPageFinished: (String url) async {
                setState(() {});
              },
            ),
          )
          ..loadRequest(Uri.parse(widget.html));
      },
    );
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: RadialDecoration(),
      child: Scaffold(
        backgroundColor: Colors.black,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          title: Text("Employee ID",style: TextStyle(color: Colors.white),),
          iconTheme: IconThemeData(color: Colors.white),
        ),
        resizeToAvoidBottomInset: true,
        body: SafeArea(child: WebViewWidget(controller: controller)),
      ),
    );
  }
}
