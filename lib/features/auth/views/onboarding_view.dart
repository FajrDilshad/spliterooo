import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../app_routes.dart';

class OnboardingView extends StatelessWidget {
  OnboardingView({Key? key}) : super(key: key);
  final PageController _pc = PageController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        controller: _pc,
        children: List.generate(4, (i) => _page(context, i)),
      ),
      bottomSheet: Container(
        height: 70,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            TextButton(onPressed: () => Get.offNamed(Routes.login), child: const Text('Skip')),
            Row(children: [
              TextButton(onPressed: () => _pc.previousPage(duration: const Duration(milliseconds: 300), curve: Curves.ease), child: const Text('Back')),
              TextButton(onPressed: () {
                if (_pc.page != null && _pc.page! < 3) {
                  _pc.nextPage(duration: const Duration(milliseconds: 300), curve: Curves.ease);
                } else {
                  Get.offNamed(Routes.login);
                }
              }, child: const Text('Next')),
            ]),
          ],
        ),
      ),
    );
  }

  Widget _page(BuildContext c, int i) => Container(
    color: Colors.white,
    child: Center(child: Column(mainAxisSize: MainAxisSize.min, children: [
      Icon(Icons.account_balance_wallet, size: 96, color: const Color(0xFF6A1B9A)),
      const SizedBox(height: 16),
      Text('Manage expenses with friends', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
      const SizedBox(height: 8),
      Text('Onboarding page ${i+1}', style: TextStyle(color: Colors.grey[700])),
    ])),
  );
}
