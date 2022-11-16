import 'package:cyarty/views/widgets/custom_drawer.dart';
import 'package:cyarty/views/widgets/top_bar.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:iconsax/iconsax.dart';

class AboutUsPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    // TODO: implement build
    return Scaffold(
      backgroundColor: Color(0xffE8ECF0),
      drawer: Drawer(
          child: CustomDrawer(
              active: "About us") // Populate the Drawer in the next step.
          ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: SizedBox(
            width: size.width,
            child: Padding(
              padding: const EdgeInsets.all(14.0),
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [TopBar()]),
            ),
          ),
        ),
      ),
    );
  }
}
