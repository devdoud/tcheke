import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:tcheke/features/shop/screens/home/home.dart';
import 'package:tcheke/utils/constants/colors.dart';

class NavigationMenu extends StatelessWidget {
  const NavigationMenu({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(NavigationController());

    return Scaffold(
      bottomNavigationBar: Obx(
        () => NavigationBar(
          height: 60,
          elevation: 20,
          selectedIndex: controller.selectedIndex.value,
          indicatorColor: controller.selectedIndex == 2 ? Colors.transparent : CColors.primary,
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          surfaceTintColor: Colors.transparent,
          onDestinationSelected: (index) => controller.selectedIndex.value = index,
          labelTextStyle: WidgetStateProperty.all(TextStyle(fontSize: 10, fontWeight: FontWeight.w500, fontFamily: 'Montserrat')),
          animationDuration: Duration(milliseconds: 300),
          
          destinations: [
            NavigationDestination(icon: Icon(Iconsax.home, size: 18, color: controller.selectedIndex.value == 0 ? CColors.light : CColors.dark,), label: 'Accueil'),
            NavigationDestination(icon: Icon(Iconsax.heart, size: 18, color: controller.selectedIndex.value == 1 ? CColors.light : CColors.dark,), label: 'Favoris'),
            NavigationDestination(
              icon: Transform.translate(
                offset: const Offset(0, -8),
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: controller.selectedIndex.value == 2 ? Colors.transparent : CColors.light,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 6,
                        offset: Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Icon(
                    Iconsax.add,
                    size: 20,
                    color: controller.selectedIndex.value == 2 ? CColors.light : CColors.dark,
                  ),
                ),
              ),
              selectedIcon: Transform.translate(
                offset: const Offset(0, -10),
                child: Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: CColors.primary,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black26,
                        blurRadius: 8,
                        offset: Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Icon(
                    Iconsax.add,
                    size: 22,
                    color: CColors.light,
                  ),
                ),
              ),
              label: 'vendeur',
            ),
            NavigationDestination(icon: Icon(Iconsax.message, size: 18, color: controller.selectedIndex.value == 3 ? CColors.light : CColors.dark,), label: 'Messages'),
            NavigationDestination(icon: Icon(Iconsax.user, size: 18, color: controller.selectedIndex.value == 4 ? CColors.light : CColors.dark,), label: 'Profil'),
          ],
        ),
      ),
      body: Obx(() => controller.screens[controller.selectedIndex.value]),
    );
  }
}


class NavigationController extends GetxController {
 final Rx<int> selectedIndex = 0.obs;

 final screens = [
   HomeScreen(),
   Container(color: Colors.amber,),
   Container(color: Colors.green,),
   Container(color: Colors.red,),
   Container(color: Colors.purple,),
  ];

  // void updateIndex(int index) {
  //   selectedIndex.value = index;
  // }
}

