import 'package:cnattendance/model/attachment.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../provider/themecontroller.dart';

class FilesListBottom extends StatelessWidget {
  List<Attachment> attachments;

  FilesListBottom(this.attachments);
  @override
  Widget build(BuildContext context) {
    final attachList = <Attachment>[];
    for(var attach in attachments){
      if(attach.type == "file"){
        attachList.add(attach);
      }
    }


    final cardColor = context.watch<ThemeController>().cardColor;
    final textColor = context.watch<ThemeController>().textColor;

    return Container(
        padding: EdgeInsets.all(5),
        child: ListView.builder(
          itemCount: attachList.length,
          primary: false,
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          itemBuilder: (context, index) {
            Attachment item = attachList[index];
            return Card(
                elevation: 0,
                color: cardColor,
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          item.url,
                          style: TextStyle(color: textColor),
                        ),
                      ),
                      Icon(
                        Icons.download,
                        color: textColor,
                      )
                    ],
                  ),
                ));
          },
        ));
  }
}
