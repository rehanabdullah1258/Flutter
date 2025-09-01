import 'package:azkar/Domain/Cubit/azkar_cubit.dart';
import 'package:azkar/Util/SharedPrefrences/casheHelper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../Constant/string.dart';

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    AzkarCubit cubit = BlocProvider.of<AzkarCubit>(context);

    return BlocConsumer<AzkarCubit, AzkarState>(
      listener: (context, state) {
         () {
        };
      },
      builder: (context, state) {
        return Scaffold(
            key: scaffoldKey,
            appBar: AppBar(title: Text(appBarTitle[currentIndex]),),
            body: pageScreens[currentIndex],
            bottomNavigationBar: Container(
              margin: const EdgeInsets.only(bottom: 5, left: 5, right: 5),
              decoration: BoxDecoration(
                color: yellow,
                border: Border.all(
                    color: yellow,
                    width: 3
                ),
                borderRadius: const BorderRadius.all(Radius.circular(5)),),
              child: ClipRRect(
                borderRadius: const BorderRadius.all(Radius.circular(5)),
                child: BottomNavigationBar(
                  backgroundColor: BottomNavigationBarTheme.of(context).backgroundColor,
                  items:
                  //================================
                  const [
                    BottomNavigationBarItem(
                      icon:
                        Icon(Icons.home,
                        color: Colors.white,
                        size: 30,
                      ),
                      label: 'الرئيسيه',
                    ),
                    BottomNavigationBarItem(
                      icon:
                      Icon(Icons.radar,
                        color: Colors.white,
                        size: 30,
                      ),
                      label: 'المسبحه',
                    ),
                    BottomNavigationBarItem(
                      icon: Icon(
                        Icons.clean_hands_outlined,
                        color: Colors.white,
                        size: 30,
                      ),
                      label: 'حلقة الذكر',
                    ),
                  ],
                  //================================
                  selectedItemColor: const Color(0XFFEEE0C9),

                  showSelectedLabels: true,
                  type: BottomNavigationBarType.fixed,
                  selectedLabelStyle: const TextStyle(
                      fontWeight: FontWeight.bold
                  ),
                  onTap: (value) => cubit.onTap(value),
                  currentIndex: currentIndex,
                  //================================
                ),
              ),
            ),

        );
      },
    );
  }
}