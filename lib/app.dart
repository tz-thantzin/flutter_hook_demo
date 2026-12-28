import 'package:flutter_hook_demo/presentation/posts/posts_page.dart';
import 'package:material_ui/material_ui.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Hooks Demo',
      theme: ThemeData(colorSchemeSeed: Colors.blue),
      home: const PostsPage(),
    );
  }
}
