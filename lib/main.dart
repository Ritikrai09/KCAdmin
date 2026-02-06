import 'dart:developer';
import 'dart:io';

import 'package:awesome_notifications/awesome_notifications.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cnattendance/data/source/datastore/preferences.dart';
import 'package:cnattendance/model/auth.dart';
import 'package:cnattendance/provider/attendancereportprovider.dart';
import 'package:cnattendance/provider/dashboardprovider.dart';
import 'package:cnattendance/provider/leaveprovider.dart';
import 'package:cnattendance/provider/morescreenprovider.dart';
import 'package:cnattendance/provider/payslipdetailprovider.dart';
import 'package:cnattendance/provider/payslipprovider.dart';
import 'package:cnattendance/provider/prefprovider.dart';
import 'package:cnattendance/provider/profileprovider.dart';
import 'package:cnattendance/provider/ssfprovider.dart';
import 'package:cnattendance/provider/themecontroller.dart';
import 'package:cnattendance/screen/auth/login_screen.dart';
import 'package:cnattendance/screen/dashboard/dashboard_screen.dart';
import 'package:cnattendance/screen/general/generalscreen.dart';
import 'package:cnattendance/screen/profile/chatscreen.dart';
import 'package:cnattendance/screen/profile/editprofilescreen.dart';
import 'package:cnattendance/screen/profile/groupchatscreen.dart';
import 'package:cnattendance/screen/profile/payslipdetailscreen.dart';
import 'package:cnattendance/screen/profile/profilescreen.dart';
import 'package:cnattendance/screen/profile/meetingdetailscreen.dart';
import 'package:cnattendance/screen/splashscreen.dart';
import 'package:cnattendance/utils/navigationservice.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_displaymode/flutter_displaymode.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_mentions/flutter_mentions.dart';
import 'package:flutter_ringtone_player/flutter_ringtone_player.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:cnattendance/utils/app_color.dart';
import 'package:overlay_support/overlay_support.dart';
import 'package:provider/provider.dart';
import 'firebase_options.dart';
import 'package:in_app_notification/in_app_notification.dart';
import 'package:flutter_translate/flutter_translate.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  var delegate = await LocalizationDelegate.create(
      fallbackLocale: 'en_US',
      basePath: 'assets/i18n/',
      supportedLocales: [
        'en_US',
        'ar',
        'es',
        'ne',
        'fa',
        'in',
        'pt',
        'ru',
        'de',
        'tr',
        'fr'
      ]);

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await GetStorage.init();

  FirebaseMessaging.onBackgroundMessage(_messageHandler);
  FirebaseFirestore.instance.settings = Settings(persistenceEnabled: false);
  FirebaseFirestore.instance.clearPersistence();

  NotificationSettings settings =
      await FirebaseMessaging.instance.requestPermission(
    alert: true,
    announcement: false,
    badge: true,
    carPlay: false,
    criticalAlert: false,
    provisional: false,
    sound: true,
  );

  if (settings.authorizationStatus == AuthorizationStatus.authorized) {
    log('User granted permission');
  } else if (settings.authorizationStatus == AuthorizationStatus.provisional) {
    log('User granted provisional permission');
  } else {
    log('User declined or has not accepted permission');
  }

  if (Platform.isAndroid) {
    await FlutterDisplayMode.setHighRefreshRate();
  }

  if (Platform.isIOS) {
    final apns = await FirebaseMessaging.instance.getAPNSToken();
    log(apns.toString());
  }

  AwesomeNotifications().initialize(
      // set the icon to null if you want to use the default app icon
      'resource://drawable/app_icon',
      [
        NotificationChannel(
            channelGroupKey: 'digital_hr_group',
            channelKey: 'digital_hr_channel',
            channelName: 'Digital Hr notifications',
            channelDescription: 'Digital HR Alert',
            defaultColor: AppColor.primary,
            ledColor: Colors.white)
      ],
      // Channel groups are only visual and are not required
      channelGroups: [
        NotificationChannelGroup(
            channelGroupKey: 'digital_hr_group', channelGroupName: 'HR group')
      ],
      debug: true);

  AwesomeNotifications().isNotificationAllowed().then((isAllowed) {
    if (!isAllowed) {
      // This is just a basic example. For real apps, you must show some
      // friendly dialog box before call the request method.
      // This is very important to not harm the user experience
      //AwesomeNotifications().requestPermissionToSendNotifications();
    }
  });

  FirebaseMessaging.onMessage.listen((event) {
    FlutterRingtonePlayer().play(
      fromAsset: "assets/sound/beep.mp3",
    );
    try {
      InAppNotification.show(
        onTap: () {
          Get.to(GeneralScreen(), arguments: {
            "title": event.notification!.title!,
            "message": event.notification!.body!,
            "date": ""
          });
        },
        child: Card(
          margin: const EdgeInsets.all(15),
          child: ListTile(
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
            iconColor: AppColor.primaryDark,
            textColor: AppColor.primaryDark,
            minVerticalPadding: 10,
            minLeadingWidth: 0,
            tileColor: Colors.white,
            title: Row(
              children: [
                Container(child: Icon(Icons.notifications)),
                SizedBox(
                  width: 10,
                ),
                Expanded(
                  child: Text(
                    event.notification!.title!,
                  ),
                ),
              ],
            ),
            subtitle: Padding(
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              child: Text(
                event.notification!.body!,
                textAlign: TextAlign.justify,
                style: TextStyle(color: Colors.grey),
              ),
            ),
          ),
        ),
        context: NavigationService.navigatorKey.currentState!.context,
      );
    } catch (e) {
      print(e);
    }
  });

  FirebaseMessaging.onMessageOpenedApp.listen((message) {
    if (message.data.containsKey("type")) {
      print(message.data.toString());
      if (message.data["type"] == "chat") {
        Get.to(ChatScreen(), arguments: {
          "name": message.data["sender_name"],
          "avatar": message.data["sender_image"],
          "username": message.data["sender_username"],
        });
        return;
      }

      if (message.data["type"] == "group_chat") {
        Get.to(GroupChatScreen(), arguments: {
          "projectName": "",
          "projectId": message.data["project_id"],
          "projectSlug": message.data["conversation_id"],
          "leader": [],
          "member": [],
        });
        return;
      }
      Get.to(GeneralScreen(), arguments: {
        "title": message.data["title"],
        "message": message.data["message"],
        "date": ""
      });
    }
  });

  ByteData data =
      await PlatformAssetBundle().load('assets/ca/lets-encrypt-r3.pem');
  SecurityContext.defaultContext
      .setTrustedCertificatesBytes(data.buffer.asUint8List());

  runApp(LocalizedApp(delegate, MyApp()));
  configLoading();
}

Future<void> _messageHandler(RemoteMessage message) async {
  FlutterRingtonePlayer().play(
    fromAsset: "assets/sound/beep.mp3",
  );
  print(message.data.toString());
}

void configLoading() {
  EasyLoading.instance
    ..indicatorType = EasyLoadingIndicatorType.cubeGrid
    ..loadingStyle = EasyLoadingStyle.dark
    ..indicatorSize = 50.0
    ..radius = 0.0
    ..progressColor = AppColor.primary
    ..backgroundColor = Colors.white
    ..indicatorColor = AppColor.primary
    ..textColor = Colors.black
    ..maskType = EasyLoadingMaskType.none
    ..userInteractions = false
    ..dismissOnTap = false;
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    var localizationDelegate = LocalizedApp.of(context).delegate;
    final storage = GetStorage();

    return OverlaySupport.global(
      child: MultiProvider(
        providers: [
          ChangeNotifierProvider(
            create: (ctx) => Auth(),
          ),
          ChangeNotifierProvider(
            create: (ctx) => Preferences(),
          ),
          ChangeNotifierProvider(
            create: (ctx) => LeaveProvider(),
          ),
          ChangeNotifierProvider(
            create: (ctx) => PrefProvider(),
          ),
          ChangeNotifierProvider(
            create: (ctx) => ProfileProvider(),
          ),
          ChangeNotifierProvider(
            create: (ctx) => AttendanceReportProvider(),
          ),
          ChangeNotifierProvider(
            create: (ctx) => DashboardProvider(),
          ),
          ChangeNotifierProvider(
            create: (ctx) => MoreScreenProvider(),
          ),
          ChangeNotifierProvider(
            create: (ctx) => PaySlipProvider(),
          ),
          ChangeNotifierProvider(
            create: (ctx) => ThemeController(),
          ),
          ChangeNotifierProvider(
            create: (ctx) => PaySlipDetailProvider(),
          ),
          ChangeNotifierProvider(
            create: (ctx) => SSFProvider(),
          ),
        ],
        child: Portal(
          child: InAppNotification(
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () {
                FocusScope.of(context).unfocus();
              },
              child: LocalizationProvider(
                state: LocalizationProvider.of(context).state,
                child: GetMaterialApp(
                  navigatorKey: NavigationService.navigatorKey,
                  debugShowCheckedModeBanner: false,
                  localizationsDelegates: [
                    GlobalMaterialLocalizations.delegate,
                    GlobalWidgetsLocalizations.delegate,
                    GlobalCupertinoLocalizations.delegate,
                    localizationDelegate
                  ],
                  supportedLocales: localizationDelegate.supportedLocales,
                  locale: Locale(storage.read("language") ?? "en"),
                  theme: ThemeData(
                    canvasColor: const Color.fromRGBO(255, 255, 255, 1),
                    fontFamily: 'GoogleSans',
                    primarySwatch: AppColor.primarySwatch,
                    colorScheme: ColorScheme.fromSeed(
                      seedColor: AppColor.primary,
                      primary: AppColor.primary,
                      brightness: (storage.read("APPTHEME") ?? "0") == "1"
                          ? Brightness.light
                          : Brightness.dark,
                    ),
                    pageTransitionsTheme: PageTransitionsTheme(
                      builders: {
                        TargetPlatform.android: FadeUpwardsPageTransitionsBuilder(),
                      },
                    ),
                    brightness: (storage.read("APPTHEME") ?? "0") == "1"
                        ? Brightness.light
                        : Brightness.dark,
                    elevatedButtonTheme: ElevatedButtonThemeData(
                        style: ElevatedButton.styleFrom(
                            backgroundColor: AppColor.primary,
                            textStyle: TextStyle(
                                color: Colors.white,
                                fontSize: 15,
                                fontFamily: "GoogleSans"))),
                    useMaterial3: true,
                    appBarTheme: const AppBarTheme(
                        systemOverlayStyle: SystemUiOverlayStyle(
                          statusBarColor: Colors.black12,
                          statusBarIconBrightness: Brightness.dark,
                        )),
                  ),
                  darkTheme: ThemeData(
                    appBarTheme: const AppBarTheme(
                        systemOverlayStyle: SystemUiOverlayStyle(
                            statusBarColor: Colors.white10,
                            statusBarIconBrightness: Brightness.light)),
                    fontFamily: "GoogleSans",
                    useMaterial3: true,
                    pageTransitionsTheme: PageTransitionsTheme(
                      builders: {
                        TargetPlatform.android: FadeUpwardsPageTransitionsBuilder(),
                      },
                    ),
                  ),
                  initialRoute: '/',
                  routes: {
                    '/': (_) => SplashScreen(),
                    LoginScreen.routeName: (_) => LoginScreen(),
                    DashboardScreen.routeName: (_) => DashboardScreen(),
                    ProfileScreen.routeName: (_) => ProfileScreen(),
                    EditProfileScreen.routeName: (_) => EditProfileScreen(),
                    MeetingDetailScreen.routeName: (_) => MeetingDetailScreen(),
                    PaySlipDetailScreen.routeName: (_) => PaySlipDetailScreen(),
                  },
                  builder: EasyLoading.init(),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
