# Flutter TodoApp (Repository + GetIt + Hive)

Hive CE, GetIt bağımlılık enjeksiyonu ve sade Repository deseni kullanılarak geliştirilmiş Flutter Todo uygulaması. Harici bir state yönetimi (BLoC, Provider vb.) 
paketi kullanılmadan, temel katmanlı mimari yapısını göstermek amacıyla oluşturulmuştur.

## Özellikler
- Görev ekleme, listeleme, görüntüleme, güncelleme ve silme (CRUD)
- **Hive CE** ile yerel veritabanı depolama
- **GetIt** ile bağımlılık enjeksiyonu (Dependency Injection)
- **LocalStorage** soyutlaması ve ince **Repository** katmanı
- Standartlaştırılmış temel hata yönetimi (`Failure` / `CacheFailure`)

## Demo
![Flutter TodoApp Demo](github_gif_final.gif)

## Kullanılan Teknolojiler ve Paketler
- [Flutter](https://flutter.dev/)
- [hive_ce / hive_ce_flutter](https://pub.dev/packages/hive_ce_flutter)
- [get_it](https://pub.dev/packages/get_it)

## Proje Klasör Yapısı
```text
lib/
├── main.dart
├── core/
│   ├── di/
│   │   └── service_locator.dart        # GetIt kayıtları
│   ├── error/
│   │   └── failures.dart               # Hata sınıfları (Failure, CacheFailure)
│   ├── helpers/
│   │   └── sized_calculate.dart
│   └── utils/
│       ├── app_string.dart
│       └── themedata_ui.dart
├── data/
│   ├── local/
│   │   └── local_storage.dart          # LocalStorage soyutlaması ve HiveLocalStorage
│   ├── model/
│   │   ├── todo_model.dart
│   │   └── todo_model.g.dart
│   └── repository/
│       └── todo_repository.dart        # LocalStorage sarmalayıcısı (Repository)
└── presentation/
    └── screen/
        ├── home/
        │   ├── home_page.dart
        │   └── widgets/
        └── single/
            └── task_items_single.dart
