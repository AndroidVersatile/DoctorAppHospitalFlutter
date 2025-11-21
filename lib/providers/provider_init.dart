import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';

import 'dashProvider.dart';
import 'loginProvider.dart';

class MultiProviderInitialise extends StatelessWidget {
  const MultiProviderInitialise({Key? key, required this.child})
      : super(key: key);
  final Widget child;
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ListenableProvider(
          create: (context) => LoginProvider(),
        ),
        ListenableProvider(
          create: (context) => DashboardProvider(),
        ),
      ],
      child: child,
    );
  }
}
