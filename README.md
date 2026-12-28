# Flutter Hooks Demo

A small Flutter app that shows how [Flutter Hooks](https://pub.dev/packages/flutter_hooks) work together with [Riverpod](https://riverpod.dev), [Dio](https://pub.dev/packages/dio) and [Retrofit](https://pub.dev/packages/retrofit). It loads posts from [JSONPlaceholder](https://jsonplaceholder.typicode.com) and filters them as you type.

## What it shows

| Topic | Where to look |
| --- | --- |
| `useTextEditingController`, `useValueListenable`, `useMemoized` | `lib/presentation/posts/posts_page.dart` |
| Loading, error and data states with `AsyncNotifier` | `lib/presentation/posts/posts_view_model.dart` |
| A Retrofit API built on Dio | `lib/data/api/post_api.dart` |
| Turning network errors into messages for the user | `lib/data/repositories/remote_post_repository.dart` |

### Why use hooks?

Without hooks, a search field needs a `StatefulWidget` with `initState`, `dispose` and a listener. With hooks, the same work takes two lines, and the controller is disposed for you:

```dart
final searchController = useTextEditingController();
final query = useValueListenable(searchController).text.trim().toLowerCase();
```

Use hooks for state that belongs to one widget, such as controllers. Use Riverpod for state that belongs to the app, such as the posts.

## Getting started

You need Flutter 3.47 or later.

```bash
git clone https://github.com/tz-thantzin/flutter_hook_demo.git
cd flutter_hook_demo
flutter pub get
flutter run
```

## Project structure

```text
lib
├── main.dart          Starts the app
├── app.dart           Root widget and theme
├── core               Dio setup and error types
├── data               Retrofit API, responses and repository implementation
├── domain             Entities and repository interface
└── presentation       Page, widgets and view model
```

After you change the API or a model, generate the code again:

```bash
dart run build_runner build
```

## Tests

```bash
flutter analyze
flutter test
```

The tests replace the network with fake responses, so they run offline.

## Support

If this project helps you, you can [buy me a coffee](https://buymeacoffee.com/devthantziq) to support my work.
