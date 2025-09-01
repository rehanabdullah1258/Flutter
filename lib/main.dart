import 'package:azkar/Domain/Cubit/azkar_cubit.dart';
import 'package:azkar/Presentation/Shared/Bloc_Observer/BlocObserver.dart';
import 'package:azkar/Presentation/screens/HomePage.dart';
import 'package:azkar/Util/SharedPrefrences/casheHelper.dart';
import 'package:azkar/Util/Theme/theme_data/theme_data_dark.dart';
import 'package:azkar/Util/Theme/theme_data/theme_data_light.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

Future<void> main() async {
  Bloc.observer = MyBlocObserver();
  //تضمن تنفيذcacheInitialization قبل run
  WidgetsFlutterBinding.ensureInitialized();
  //يعرف ال shard prefrence
  await CacheData.cacheInitialization();
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
 // bool TF = true;
//tray
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      // theme:TF?getThemeDataLight():getThemeDataDark(),
     // theme: getThemeDataLight(),
      theme: CacheData.getData(key: 'Mode')??false?getThemeDataLight():getThemeDataDark(),
      home: BlocProvider(
        create: (BuildContext context) => AzkarCubit(),
        child: Directionality(
            textDirection: TextDirection.rtl,
            child: Scaffold(
              appBar: AppBar(
                leading: Container(
                  child:Transform.scale(
                    scale: 1,
                    child:  Switch(
                      //ياخذ القيمه المخزنه في shard عن طريق المفتاح و إذا كان عاده اول مره يفتح التطييق بيكون فولس
                      value: CacheData.getData(key: 'Mode')??false,
                      onChanged: (value) {
                        setState(() {
                          //احفظ قيمة المتغير و أعطي مفتاح و بعدين اطبع القيمه
                          CacheData.setData(key: 'Mode', value: value
                          ).then((value) {
                            print(value);
                            print(CacheData.getData(key: 'Mode'));
                          });
                        });
                      }
                      ,
                    ),
                  ),
                  height: 15,
                 // color: Colors.brown,
                ),
                toolbarHeight: 15,
              ),
              body: HomePage(),
            )),

        //  home: HomePage(),
//      //   theme:TF?getThemeDataLight():getThemeDataDark(),
      ),
    );
  }
}

/** *
Future<void> main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await CacheData.cacheInitialization();
  runApp( MyApp());
}
 */
//
// Future<void> main() async{
//   Bloc.observer=MyBlocObserver();
//   WidgetsFlutterBinding.ensureInitialized();
//   await CacheData.cacheInitialization();
//   runApp(
//       MaterialApp(
//         debugShowCheckedModeBanner: false,
//         //
//         theme: getThemeDataDark(),
//         home: BlocProvider(
//           create: (BuildContext context)=>AzkarCubit(),
//           child: const Directionality(
//               textDirection: TextDirection.rtl,
//               child: HomePage()),
//         ),
//
//       ));
// }
//
// class MyApp extends StatefulWidget {
//   MyApp({super.key});
//   @override
//   State<MyApp> createState() => _MyAppState();
// }
//
// class _MyAppState extends State<MyApp> {
//   //bool TF=true;
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//         debugShowCheckedModeBanner: false,
//         /** */
//         theme: CacheData.getData(key: 'Mode')??false?getThemeDataLight():getThemeDataDark(),
//      //   theme:TF?getThemeDataLight():getThemeDataDark(),
//
//         home:  Scaffold(
//           appBar: AppBar(
//             leading: Icon(Icons.add),
//             title: Text('Theme Data',style: TextStyle(
//             ),),
//
//           ),
//           body: SizedBox(
//             width: double.infinity,
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//
//                 /** */
//
//                 Transform.scale(
//                   scale: 3,
//                   child:  Switch(
//                     value: CacheData.getData(key: 'Mode')??false,
//                     onChanged: (value) {
//                       setState(() {
//                         CacheData.setData(key: 'Mode', value: value
//                         ).then((value) {
//                           print(value);
//                           print(CacheData.getData(key: 'Mode'));
//                         });
//                       });
//                     }
//                     ,
//                   ),
//                 ),
//                 /** */
//                 Text('Text Theme',style: getThemeDataLight().textTheme.displayLarge,)
//                 /** */
//
//               ],
//             ),
//           ) ,
//           body:  Text('Theme Data',style: TextStyle(
//               color: Theme.of(context).primaryColor
//           ),),
// bottomNavigationBar:BottomNavigationBar(
//   items: const [
//           //     BottomNavigationBarItem(
//           //         icon: Icon(Icons.add),
//           //         label: ''
//           //     ),
//           //     BottomNavigationBarItem(
//           //         icon: Icon(Icons.add),
//           //         label: ''
//           //     ),
//           //     BottomNavigationBarItem(
//           //         icon: Icon(Icons.add),
//           //         label: ''
//           //     ),
//           //   ],
//           //
//           // ) ,
//         )
//     );
//   }
// }
// ///merge function:
// // merges the already applied theme with the new TextStyle.
// ///apply() :
// // That creates a copy of text style replacing or altering the specified properties in it.
// /// copyWith() :
// //It creates a copy of text style but with the given fields replaced with the new values.
