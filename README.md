# Smart Task Buddy

This is my Flutter project for the "Build your first and then your own Flutter App" assignment.

**By:** Erfan Moradi

## What it does

A simple to-do app where you can:
- add, edit and delete tasks
- mark tasks as done
- set a priority (low / medium / high) for each task
- add an optional location to a task (e.g. "Supermarket")
- switch the app language between German and Persian
- your tasks are saved on the device, so they are still there when you reopen the app

## Why I made it this way

I wanted something a bit more useful than a basic to-do list, so I added
the location field and the language switch since I use both German and
Persian in everyday life.

## Project files

```
lib/
  main.dart          -> app entry point + home screen (task list)
  task.dart           -> Task model + save/load with shared_preferences
  add_task_page.dart  -> page for adding/editing a task
```

I kept it to just 3 files since the app itself is not that big.

## Packages used

- `shared_preferences` - to save the tasks locally
- (everything else is just plain Flutter / Material widgets)

## How to run it

```bash
flutter pub get
flutter run -d macos    # to run on Mac
flutter run -d chrome   # to run in the browser
```

## Notes

Mobile (iOS/Android) deployment is still a work in progress - had some
issues with code signing on my machine, so for now the app is
demoed on macOS and Web.
