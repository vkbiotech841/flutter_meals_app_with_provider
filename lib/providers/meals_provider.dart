import 'package:flutter_meals_app/data/dummy_data.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final mealsProvider = Provider((ref) {
  return dummyMeals;
});

// Provider data is being consumed by statelesswidget or statefulwidget.
// IN this case we need to change the extend classes for both of them.
// statelesswidget => ConsumerWidget
// statefulWidget => ConsumerStatefulWidget
// State => ConsumerState
// in the ConsumerState class 'ref' property will be accessable inside the build method.
// but incase of ConsumerWidget, in the build method we need to pass a parameter named as widgetRef.
// To get data once from the provider => ref.read()
// To listen data for any change from the provide =>  ref.watch()
// So whenever the provide data changes build method is executed.
// In order to work with provider. we need to wrap App() inside the runApp() of main.dart with the ProviderScope. This makes sure that provider is available throught out the application.
