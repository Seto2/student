# Жолооны сургалт - Student Demo App

Flutter ашиглан бүтээсэн жолооны сургуулийн сурагчийн mobile app UI demo.

## Онцлог

- Material 3 дизайн
- Монгол хэлтэй presentation-ready UI
- Mock data болон local model ашигласан
- Reusable widget-тэй цэвэр бүтэц
- Splash, onboarding, login, dashboard, хичээл, хуваарь, явц, ирц, шалгалт, мэдэгдэл, профайл, тохиргоо screen-үүдтэй
- Bottom navigation болон named route navigation-тэй

## Төслийн бүтэц

```text
lib/
  core/constants/    # өнгө, spacing, string constants
  data/mock/         # mock JSON-like data source
  models/            # domain model-ууд
  features/          # screen болон feature бүрийн UI
  widgets/           # reusable card, badge, tile, button
  theme/             # Material 3 theme
  routes/            # app routing
```

## Архитектурын товч тайлбар

Энэ demo нь хэт төвөггүй, цэвэр давхаргатай Flutter бүтэц ашигласан. `models/` нь өгөгдлийн хэлбэрүүдийг тодорхойлж, `data/mock/` нь backend байхгүй үед харагдах demo мэдээллийг өгнө. `features/` дотор screen бүр тусдаа байрлаж, нийтлэг UI элементүүд `widgets/` дотор төвлөрсөн. Theme болон route-уудыг салгаснаар дараа нь API, state management, backend integration нэмэхэд кодын бүтэц эвдрэхгүй.

## Ашигласан package

- `flutter`
- `cupertino_icons`

Нэмэлт package бараг ашиглаагүй. Demo UI-г аль болох Flutter-ийн өөрийн боломж дээр тулгуурлуулж хөнгөн байлгасан.

## Ажиллуулах

1. Flutter SDK суусан байх
2. Төслийн folder руу орно
3. Хамаарлуудаа татна
4. App-аа ажиллуулна

```bash
flutter pub get
flutter run
```

## Navigation flow

```text
Splash -> Onboarding -> Login -> Home
```

Home-оос quick action болон bottom navigation ашиглан бусад screen-үүд рүү орно.

## Demo агуулга

- Сурагч: Б. Номин-Эрдэнэ
- Курс: B ангилал - Хотын жолоодлого
- Багш: Д. Тэмүүжин
- Онолын хичээл, практик хуваарь, ирц, шалгалтын бэлэн байдал зэрэг нь бүгд mock data дээр ажиллана

## Тэмдэглэл

Энэ нь backend холболтгүй stakeholder demo prototype тул login, settings, mock exam зэрэг хэсгүүд UI-only байдлаар ажиллана.
