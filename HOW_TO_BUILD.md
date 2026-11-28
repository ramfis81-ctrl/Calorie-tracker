# Calorie Tracker — Руководство по сборке через GitHub Actions

## Идея

Вы загружаете проект в GitHub (бесплатно), GitHub автоматически
собирает APK на своих серверах (x86_64), и вы скачиваете готовый файл.

Весь процесс занимает 10–15 минут, от вас требуется только:

- аккаунт на GitHub (бесплатно)
- браузер на любом устройстве

## Шаг 1. Создайте репозиторий на GitHub

1. Зайдите на https://github.com и войдите (или зарегистрируйтесь)
2. Нажмите зелёную кнопку **New** (или "+" → New repository)
3. Назовите репозиторий, например: `calorie-tracker`
4. Оставьте всё остальное по умолчанию, нажмите **Create repository**
5. Откроется страница с командами — оставьте вкладку открытой

## Шаг 2. Загрузите проект в репозиторий

### Вариант 2А — через веб-интерфейс GitHub (самый простой)

1. На странице нового репозитория нажмите **uploading an existing file**
2. Перетащите ВСЮ папку `calorie_app` (все файлы и подпапки)
3. Внизу нажмите **Commit changes**

### Вариант 2Б — через командную строку (если есть git на ПК)

```bash
cd calorie_app
git init
git add .
git commit -m "Initial commit"
git branch -M main
git remote add origin https://github.com/ВАШ_ЛОГИН/calorie-tracker.git
git push -u origin main
```

## Шаг 3. Сборка запускается автоматически

1. Сразу после загрузки файлов перейдите на вкладку **Actions** (вверху репозитория)
2. Вы увидите запущенную задачу **Build APK** с жёлтым кружком
3. Подождите 8–12 минут, пока кружок станет зелёным ✅
4. Нажмите на **Build APK** → внизу страницы будет артефакт **app-release**
5. Скачайте ZIP-файл с APK

## Шаг 4. Установите на телефон

1. Распакуйте скачанный ZIP — внутри файл `app-release.apk`
2. Перенесите APK на телефон (через Telegram, USB-кабель, облако)
3. На телефоне откройте файл → разрешите установку из неизвестных источников
4. Готово! Приложение установлено 🎉

---

## Альтернатива: сборка вручную на ПК

Если у вас уже установлен Flutter SDK на компьютере:

```bash
cd calorie_app
flutter pub get
flutter build apk --release
# APK: build/app/outputs/flutter-apk/app-release.apk
```

---

## Что делать, если сборка упала?

1. Откройте вкладку **Actions**
2. Нажмите на упавшую задачу
3. Раскройте шаг **Build APK** — там будет текст ошибки
4. Отправьте этот текст мне — я исправлю

---

## Известные ошибки сборки

### `"Calorie-tracker" is not a valid Dart package name`

```
"Calorie-tracker" is not a valid Dart package name.
Try "calorie_tracker" instead.
```

**Причина.** В workflow есть шаг `flutter create .`. Команда `actions/checkout`
кладёт код в папку с именем репозитория — `Calorie-tracker`. `flutter create .`
без флага `--project-name` берёт имя будущего пакета из имени этой папки, а Dart
разрешает в именах пакетов только строчные латинские буквы, цифры и `_`.
Дефис и заглавные буквы запрещены.

**Решение.** Имя пакета задаётся явно:

```yaml
- name: Ensure asset folders and Android boilerplate
  run: |
    mkdir -p assets/images assets/data
    flutter create --platforms=android --project-name calorie_app .
```

Переименовывать репозиторий не нужно — достаточно флага `--project-name`.

### `Failed to find asset directory: assets/images`

Пустые папки не попадают в git, а `pubspec.yaml` объявляет `assets/images/`
и `assets/data/`. Внутри каждой лежит `.gitkeep`, который держит папку в
репозитории, плюс шаг `mkdir -p` в workflow как страховка.

### `package="..." found in AndroidManifest.xml`

В Android Gradle Plugin 8.x атрибут `package` в манифесте удалён — вместо него
используется `namespace` в `android/app/build.gradle`. Атрибут убран из всех
трёх манифестов (`main`, `debug`, `profile`).

### `android.enableAapt2=false`

Эта опция несовместима с AGP 8.x — AAPT2 там обязателен. Строка удалена из
`android/gradle.properties`.
