import "package:cyarty/common_lib.dart";
import 'package:cyarty/src/authentication/login_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final l10n = context.l10n;
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox.square(dimension: 30),
            Text(
              l10n.welcomeTo,
              style: const TextStyle(fontSize: 44, color: Colors.white),
            ),
            const SizedBox.square(dimension: 30),
            Row(
              children: [
                Expanded(
                  child: Assets.images.logo.image(),
                ),
                const SizedBox.square(dimension: 20),
                Expanded(
                  child: Column(
                    children: [
                      Image.asset("assets/images/cyarty.png"),
                      const SizedBox.square(dimension: 15),
                      Image.asset("assets/images/cyarty2.png"),
                    ],
                  ),
                ),
              ],
            ),
            const Spacer(),
            SizedBox(
              width: size.width,
              height: size.height * 0.055,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                ),
                onPressed: () {
                  Navigator.of(context).pushRouteAndRemoveUntil(
                    const LoginPage(),
                  );
                },
                child: Text(
                  context.l10n.getStarted,
                  style: const TextStyle(
                    fontSize: 18,
                    color: Colors.black,
                    fontWeight: FontWeight.normal,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
