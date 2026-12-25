# Student Intelligence Engine

Flutter prototypes for exploring student opportunities, startups and research. The repository contains three iterations.

| Folder | Contents |
| --- | --- |
| [student_intelligence_engine](student_intelligence_engine/) | Flutter app with onboarding and sample data |
| [sie](sie/) | Alternative Flutter dashboard and discovery screens |
| [sie_frontend](sie_frontend/) | Frontend starter with Dart sources |

## Run a preview

Install Flutter with web support. Run the following from this repository.

```sh
cd student_intelligence_engine
flutter pub get
flutter run -d chrome
```

Use the same commands from `sie` to preview that version. Both previews contain mock data. The frontend starter needs a generated platform runner before it can launch on its own.
