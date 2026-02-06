import 'package:cnattendance/screen/assetscreen/assetscontroller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_translate/flutter_translate.dart';
import 'package:get/get.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:provider/provider.dart';

import '../../provider/themecontroller.dart';
import '../../widget/buttonborder.dart';
import '../../widget/profile/asset_bottom_sheet.dart';
import '../../widget/radialDecoration.dart';

class AssetScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final model = Get.put(AssetController());

    final cardColor = context.watch<ThemeController>().cardColor;
    final textColor = context.watch<ThemeController>().textColor;

    return Container(
      decoration: RadialDecoration(),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          elevation: 0,
          backgroundColor: Colors.transparent,
          title: Text(translate('common.assets'),style: TextStyle(color: textColor),),
          iconTheme: IconThemeData(color: textColor),
        ),
        body: Obx(
          () => Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15.0),
            child: RefreshIndicator(
              onRefresh: () async {
                await model.getAssets();
              },
              child: ListView.builder(
                itemCount: model.assets.length,
                itemBuilder: (context, index) {
                  final asset = model.assets[index];
                  return GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () {
                      showModalBottomSheet(
                          elevation: 0,
                          context: context,
                          isScrollControlled: true,
                          shape: const RoundedRectangleBorder(
                              borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(20),
                                  topRight: Radius.circular(20))),
                          builder: (context) {
                            return AssetBottomSheet(asset);
                          });
                    },
                    child: Card(
                      shape: ButtonBorder(),
                      color: asset.returnedDate == null
                          ? AppColor.primary.withValues(alpha: .5)
                          : cardColor,
                      elevation: 0,
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    asset.assignedDate,
                                    style: TextStyle(
                                        color: textColor.withValues(alpha: .70),
                                        fontSize: 12,
                                        fontWeight: FontWeight.normal),
                                  ),
                                  Text(
                                    asset.asset,
                                    style: TextStyle(
                                        color: textColor,
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold),
                                  ),
                                ],
                              ),
                            ),
                            TextButton(
                                style: TextButton.styleFrom(
                                  backgroundColor: asset.notes != null
                                      ? AppColor.primary
                                          .withValues(alpha: .3)
                                      : AppColor.primary,
                                  padding: EdgeInsets.zero,
                                  visualDensity: VisualDensity.compact,
                                  shape: ButtonBorder(),
                                ),
                                onPressed: () {
                                  showModalBottomSheet(
                                      elevation: 0,
                                      context: context,
                                      isScrollControlled: true,
                                      shape: const RoundedRectangleBorder(
                                          borderRadius: BorderRadius.only(
                                              topLeft: Radius.circular(20),
                                              topRight: Radius.circular(20))),
                                      builder: (context) {
                                        return AssetBottomSheet(asset);
                                      });
                                },
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 15.0),
                                  child: Text(
                                    asset.notes == null ? 'Return' : "Returned",
                                    style: TextStyle(color: textColor),
                                  ),
                                ))
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}
