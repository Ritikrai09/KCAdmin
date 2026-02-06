import 'dart:convert';
import 'dart:io';

import 'package:cnattendance/data/source/datastore/preferences.dart';
import 'package:cnattendance/provider/morescreenprovider.dart';
import 'package:cnattendance/utils/constant.dart';
import 'package:cnattendance/widget/customalertdialog.dart';
import 'package:cnattendance/widget/customnfcdialog.dart';
import 'package:cnattendance/widget/issueresignationsheet.dart';
import 'package:cnattendance/widget/log_out_bottom_sheet.dart';
import 'package:cnattendance/widget/showlanguage.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_translate/flutter_translate.dart';
import 'package:flutter_web_browser/flutter_web_browser.dart';
import 'package:nfc_manager/nfc_manager.dart';
import 'package:nfc_manager/nfc_manager_ios.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:provider/provider.dart';

import '../../provider/themecontroller.dart';

class Services extends StatefulWidget {
  final String name;
  final IconData icon;
  final Widget route;
  final int control;

  Services(this.name, this.icon, this.route, {this.control = 0});

  @override
  State<StatefulWidget> createState() => ServicesState();
}

class ServicesState extends State<Services> {
  void onAddNfc(String identifier) async {
    try {
      setState(() {
        EasyLoading.show(
            status: translate('loader.requesting'),
            maskType: EasyLoadingMaskType.black);
      });

      final response =
          await context.read<MoreScreenProvider>().addNfcApi("nfc", identifier);
      if (!mounted) {
        return;
      }

      setState(() {
        EasyLoading.dismiss(animation: true);
        if (Platform.isAndroid) {
          Navigator.pop(context);
        }
        showDialog(
          context: context,
          builder: (context) {
            return Dialog(
              child: CustomAlertDialog("Nfc Added Successfully"),
            );
          },
        );
      });
    } catch (e) {
      setState(() {
        EasyLoading.dismiss(animation: true);
        if (Platform.isAndroid) {
          Navigator.pop(context);
        }

        showDialog(
          context: context,
          builder: (context) {
            return Dialog(
              child: CustomAlertDialog(e.toString()),
            );
          },
        );
      });
    }
  }

  @override
  Widget build(BuildContext context, [bool mounted = true]) {
    void showNfcScanner() {
      NfcManager.instance.stopSession();
      if (Platform.isAndroid) {
        showDialog(
          barrierDismissible: false,
          context: context,
          builder: (context) {
            return Dialog(
              child: CustomNfcDialog(NFCMODE.add),
            );
          },
        );
      }

      if (Platform.isIOS) {
        NfcManager.instance.startSession(
          pollingOptions: {
            NfcPollingOption.iso14443,
          },
          onDiscovered: (NfcTag tag) async {
            final felica = FeliCaIos.from(tag);
            final mifare = MiFareIos.from(tag);
            final iso15693 = Iso15693Ios.from(tag);
            final iso7816 = Iso7816Ios.from(tag);
            final ndef = NdefIos.from(tag);

            String uid = "";

            if (felica != null) {
              final uidHex = felica.currentIDm
                  .map((e) => e.toRadixString(16).padLeft(2, '0'))
                  .join(':');
              uid = uidHex;
            } else if (mifare != null) {
              final uidHex = mifare.identifier
                  .map((e) => e.toRadixString(16).padLeft(2, '0'))
                  .join(':');
              uid = uidHex;
            } else if (iso15693 != null) {
              final uidHex = iso15693.identifier
                  .map((e) => e.toRadixString(16).padLeft(2, '0'))
                  .join(':');
              uid = uidHex;
            } else if (iso7816 != null) {
              final uidHex = iso7816.identifier
                  .map((e) => e.toRadixString(16).padLeft(2, '0'))
                  .join(':');
              uid = uidHex;
            } else if (ndef != null) {
              if (ndef.cachedNdefMessage != null) {
                for (var record in ndef.cachedNdefMessage!.records) {
                  final uidHex = record.payload
                      .map((e) => e.toRadixString(16).padLeft(2, '0'))
                      .join(':');
                  uid = uidHex;
                }
              }
            } else {
              print("Unknown iOS NFC tag type");
            }

            onAddNfc(uid);
            NfcManager.instance.stopSession();
          },
        );
      }
    }
    final textColor = context.watch<ThemeController>().textColor;
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 0),
      child: Column(
        children: [
          ListTile(
            dense: true,
            minLeadingWidth: 5,
            leading: Icon(
              widget.icon,
              color: textColor,
            ),
            title: Text(
              widget.name,
              style: TextStyle(color: textColor, fontSize: 15),
            ),
            onTap: () async {
              if (widget.control == 1) {
                Preferences pref = Preferences();
                openBrowserTab(await pref.getAppUrl());
              } else if (widget.control == 2) {
                showModalBottomSheet(
                    context: context,
                    useRootNavigator: true,
                    builder: (context) {
                      return LogOutBottomSheet();
                    });
              } else if (widget.control == 3) {
                bool isAvailable = await NfcManager.instance.isAvailable();
                if (!isAvailable) {
                  showToast(
                      "NFC is not found. Please enable or try from another device.");
                  return;
                }
                showNfcScanner();
              } else if (widget.control == 4) {
                showModalBottomSheet(
                    context: context,
                    useRootNavigator: true,
                    builder: (context) {
                      return ShowLanguage();
                    });
              } else if (widget.control == 5) {
                showModalBottomSheet(
                    elevation: 0,
                    context: context,
                    useRootNavigator: true,
                    isScrollControlled: true,
                    shape: const RoundedRectangleBorder(
                        borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(20),
                            topRight: Radius.circular(20))),
                    builder: (context) {
                      return Padding(
                        padding: MediaQuery.of(context).viewInsets,
                        child: IssueResignationSheet(),
                      );
                    });
              } else {
                pushScreen(context,
                    screen: widget.route,
                    withNavBar: false,
                    pageTransitionAnimation: PageTransitionAnimation.fade);
              }
            },
            selected: true,
          ),
          Divider(
            height: 1,
            color: textColor.withValues(alpha: .24),
            indent: 15,
            endIndent: 15,
          ),
        ],
      ),
    );
  }

  openBrowserTab(String url) async {
    await FlutterWebBrowser.openWebPage(
      url: url + "privacy",
      customTabsOptions: const CustomTabsOptions(
        colorScheme: CustomTabsColorScheme.dark,
        shareState: CustomTabsShareState.on,
        instantAppsEnabled: true,
        showTitle: true,
        urlBarHidingEnabled: true,
      ),
      safariVCOptions: const SafariViewControllerOptions(
        barCollapsingEnabled: true,
        preferredBarTintColor: Colors.black,
        preferredControlTintColor: Colors.grey,
        dismissButtonStyle: SafariViewControllerDismissButtonStyle.close,
        modalPresentationCapturesStatusBarAppearance: true,
      ),
    );
  }
}
