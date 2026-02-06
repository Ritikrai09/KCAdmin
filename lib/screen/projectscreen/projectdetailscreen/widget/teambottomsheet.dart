import 'package:cnattendance/model/member.dart';
import 'package:cnattendance/widget/buttonborder.dart';
import 'package:cnattendance/widget/radialDecoration.dart';
import 'package:flutter/material.dart';
import 'package:flutter_translate/flutter_translate.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';

import '../../../../provider/themecontroller.dart';

class TeamBottomSheet extends StatelessWidget {
  List<Member> leaders;
  List<Member> members;

  TeamBottomSheet(this.leaders,this.members);

  @override
  Widget build(BuildContext context) {

    final theme = context.watch<ThemeController>().theme;
    final cardColor = context.watch<ThemeController>().cardColor;
    final textColor = context.watch<ThemeController>().textColor;

    return SafeArea(
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 15),
        decoration: RadialDecoration(),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      translate('project_detail_screen.team_leads'),
                      style: TextStyle(
                          color: textColor,
                          fontSize: 16,
                          fontWeight: FontWeight.bold),
                    ),
                    GestureDetector(
                        onTap: () {
                          Get.back();
                        },
                        child: Icon(
                          Icons.close,
                          color: textColor,
                        )),
                  ],
                ),
              ),
              ListView.builder(
                  shrinkWrap: true,
                  primary: false,
                  padding: EdgeInsets.symmetric(vertical: 5, horizontal: 15),
                  itemCount: leaders.length,
                  itemBuilder: (ctx, i) =>
                      Padding(padding: EdgeInsets.all(5), child: teamCard(leaders[i],cardColor,textColor))),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                  translate('project_detail_screen.team_members'),
                  style: TextStyle(
                      color: textColor,
                      fontSize: 16,
                      fontWeight: FontWeight.bold),
                ),
              ),
              ListView.builder(
                  shrinkWrap: true,
                  primary: false,
                  padding: EdgeInsets.symmetric(vertical: 5, horizontal: 15),
                  itemCount: members.length,
                  itemBuilder: (ctx, i) =>
                      Padding(padding: EdgeInsets.all(5), child: teamCard(members[i],cardColor,textColor))),
            ],
          ),
        ),
      ),
    );
  }

  Widget teamCard(Member member,Color cardColor,Color textColor) {
    return Card(
      shape: ButtonBorder(),
      elevation: 0,
      color: cardColor,
      child: Container(
        padding: EdgeInsets.all(10),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(25),
              child: Image.network(
                member.image,
                width: 50,
                height: 50,
                fit: BoxFit.cover,
              ),
            ),
            Expanded(
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Text(
                      member.name,
                      style: TextStyle(color: textColor, fontSize: 18),
                    ),
                    SizedBox(height: 5),
                    Text(member.post,
                        style: TextStyle(color: textColor.withValues(alpha: .70))),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
