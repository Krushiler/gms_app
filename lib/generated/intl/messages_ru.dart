// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a ru locale. All the
// messages from the main program should be duplicated here with the same
// function name.

// Ignore issues from commonly used lints in this file.
// ignore_for_file:unnecessary_brace_in_string_interps, unnecessary_new
// ignore_for_file:prefer_single_quotes,comment_references, directives_ordering
// ignore_for_file:annotate_overrides,prefer_generic_function_type_aliases
// ignore_for_file:unused_import, file_names, avoid_escaping_inner_quotes
// ignore_for_file:unnecessary_string_interpolations, unnecessary_string_escapes

import 'package:intl/intl.dart';
import 'package:intl/message_lookup_by_library.dart';

final messages = new MessageLookup();

typedef String MessageIfAbsent(String messageStr, List<dynamic> args);

class MessageLookup extends MessageLookupByLibrary {
  String get localeName => 'ru';

  static String m0(version) => "GMS v${version}";

  static String m1(login) =>
      "Мы отправили ссылку для сброса пароля на ${login}";

  static String m2(days) => "${days} дн назад";

  static String m3(kilometers) => "${kilometers} км";

  static String m4(meters) => "${meters} м";

  static String m5(count) =>
      "${Intl.plural(count, zero: 'Нет друзей на карте', one: '${count} друг на карте', few: '${count} друга на карте', many: '${count} друзей на карте', other: '${count} друзей на карте')}";

  static String m6(hours) => "${hours} ч назад";

  static String m7(from, to) => "${from} – ${to}";

  static String m8(from) => "${from} – сейчас";

  static String m9(minutes) => "${minutes} мин назад";

  static String m10(query) => "Друзья по запросу «${query}» не найдены";

  static String m11(name) => "Напишите ${name}";

  static String m12(id) => "Пользователь ${id}";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "accept": MessageLookupByLibrary.simpleMessage("Принять"),
    "account": MessageLookupByLibrary.simpleMessage("Аккаунт"),
    "addFriend": MessageLookupByLibrary.simpleMessage("Добавить друга"),
    "addFriendHint": MessageLookupByLibrary.simpleMessage(
      "Введите логин, чтобы отправить запрос в друзья.",
    ),
    "appOutdatedBody": MessageLookupByLibrary.simpleMessage(
      "Доступна новая версия GMS. Скачайте последнюю версию, чтобы продолжить пользоваться приложением.",
    ),
    "appOutdatedTitle": MessageLookupByLibrary.simpleMessage(
      "Требуется обновление",
    ),
    "appTitle": MessageLookupByLibrary.simpleMessage("GMS"),
    "appVersion": m0,
    "authCheckInbox": MessageLookupByLibrary.simpleMessage("Проверьте почту"),
    "authCreateAccount": MessageLookupByLibrary.simpleMessage(
      "Создать аккаунт",
    ),
    "authCreateAccountButton": MessageLookupByLibrary.simpleMessage(
      "Создать аккаунт",
    ),
    "authEmailOrPhone": MessageLookupByLibrary.simpleMessage(
      "Email или телефон",
    ),
    "authForgotPassword": MessageLookupByLibrary.simpleMessage(
      "Забыли пароль?",
    ),
    "authFullName": MessageLookupByLibrary.simpleMessage("Полное имя"),
    "authPassword": MessageLookupByLibrary.simpleMessage("Пароль"),
    "authResetLinkSent": m1,
    "authResetPassword": MessageLookupByLibrary.simpleMessage("Сброс пароля"),
    "authSendResetLink": MessageLookupByLibrary.simpleMessage(
      "Отправить ссылку",
    ),
    "authSignIn": MessageLookupByLibrary.simpleMessage("Войти"),
    "authSubtitleForgot": MessageLookupByLibrary.simpleMessage(
      "Мы отправим ссылку для сброса",
    ),
    "authSubtitleLogin": MessageLookupByLibrary.simpleMessage(
      "Будьте рядом с теми, кого любите",
    ),
    "authSubtitleSignup": MessageLookupByLibrary.simpleMessage(
      "Делитесь геолокацией с друзьями",
    ),
    "authWelcomeBack": MessageLookupByLibrary.simpleMessage("С возвращением"),
    "avatarUpdated": MessageLookupByLibrary.simpleMessage("Аватар обновлён"),
    "away": MessageLookupByLibrary.simpleMessage("от вас"),
    "back": MessageLookupByLibrary.simpleMessage("Назад"),
    "batteryOptimizationBody": MessageLookupByLibrary.simpleMessage(
      "Оптимизация батареи может останавливать фоновое обновление геолокации. Отключите её для этого приложения, чтобы друзья продолжали вас видеть.",
    ),
    "batteryOptimizationTitle": MessageLookupByLibrary.simpleMessage(
      "Отключите оптимизацию батареи",
    ),
    "blockedUsers": MessageLookupByLibrary.simpleMessage("Заблокированные"),
    "camera": MessageLookupByLibrary.simpleMessage("Камера"),
    "canSeeYourLocation": MessageLookupByLibrary.simpleMessage(
      "Видит вашу геолокацию",
    ),
    "cancel": MessageLookupByLibrary.simpleMessage("Отмена"),
    "changeUsername": MessageLookupByLibrary.simpleMessage("Изменить имя"),
    "changeUsernameHint": MessageLookupByLibrary.simpleMessage(
      "Это имя друзья видят на карте.",
    ),
    "close": MessageLookupByLibrary.simpleMessage("Закрыть"),
    "comingSoon": MessageLookupByLibrary.simpleMessage("Скоро"),
    "darkMode": MessageLookupByLibrary.simpleMessage("Тёмная тема"),
    "daysAgo": m2,
    "decline": MessageLookupByLibrary.simpleMessage("Отклонить"),
    "defaultMapStyle": MessageLookupByLibrary.simpleMessage(
      "Стиль карты по умолчанию",
    ),
    "distanceKilometers": m3,
    "distanceMeters": m4,
    "downloadApp": MessageLookupByLibrary.simpleMessage("Скачать приложение"),
    "downloadUpdate": MessageLookupByLibrary.simpleMessage(
      "Скачать обновление",
    ),
    "duration1h": MessageLookupByLibrary.simpleMessage("1ч"),
    "duration2h": MessageLookupByLibrary.simpleMessage("2ч"),
    "duration30m": MessageLookupByLibrary.simpleMessage("30м"),
    "duration8h": MessageLookupByLibrary.simpleMessage("8ч"),
    "editProfile": MessageLookupByLibrary.simpleMessage(
      "Редактировать профиль",
    ),
    "email": MessageLookupByLibrary.simpleMessage("Email"),
    "emailPlaceholder": MessageLookupByLibrary.simpleMessage("you@example.com"),
    "everyone": MessageLookupByLibrary.simpleMessage("Всеми"),
    "everyoneDesc": MessageLookupByLibrary.simpleMessage(
      "Все друзья и публично",
    ),
    "friendLogin": MessageLookupByLibrary.simpleMessage("Логин друга"),
    "friendRequestAccepted": MessageLookupByLibrary.simpleMessage(
      "Запрос в друзья принят",
    ),
    "friendRequestCancelled": MessageLookupByLibrary.simpleMessage(
      "Запрос в друзья отменён",
    ),
    "friendRequestDeclined": MessageLookupByLibrary.simpleMessage(
      "Запрос в друзья отклонён",
    ),
    "friendRequestSent": MessageLookupByLibrary.simpleMessage(
      "Запрос в друзья отправлен",
    ),
    "friendRequests": MessageLookupByLibrary.simpleMessage("Запросы в друзья"),
    "friends": MessageLookupByLibrary.simpleMessage("Друзья"),
    "friendsCanSeeYourLocation": MessageLookupByLibrary.simpleMessage(
      "Друзья видят вашу геолокацию",
    ),
    "friendsOnMap": m5,
    "friendsOnly": MessageLookupByLibrary.simpleMessage("Только друзья"),
    "friendsOnlyDesc": MessageLookupByLibrary.simpleMessage(
      "Только ваши друзья",
    ),
    "gallery": MessageLookupByLibrary.simpleMessage("Галерея"),
    "ghostMode": MessageLookupByLibrary.simpleMessage("Режим призрака"),
    "ghostModeOn": MessageLookupByLibrary.simpleMessage("Вы невидимы для всех"),
    "helpAndSupport": MessageLookupByLibrary.simpleMessage(
      "Помощь и поддержка",
    ),
    "hoursAgo": m6,
    "incoming": MessageLookupByLibrary.simpleMessage("Входящие"),
    "justNow": MessageLookupByLibrary.simpleMessage("Только что"),
    "latitude": MessageLookupByLibrary.simpleMessage("Широта"),
    "loading": MessageLookupByLibrary.simpleMessage("Загрузка…"),
    "locationHiddenFromThem": MessageLookupByLibrary.simpleMessage(
      "Геолокация скрыта от них",
    ),
    "locationHistory": MessageLookupByLibrary.simpleMessage(
      "История геолокации",
    ),
    "locationHistoryApply": MessageLookupByLibrary.simpleMessage("Применить"),
    "locationHistoryClearTo": MessageLookupByLibrary.simpleMessage(
      "Сбросить (сейчас)",
    ),
    "locationHistoryFrom": MessageLookupByLibrary.simpleMessage("С"),
    "locationHistoryInvalidRange": MessageLookupByLibrary.simpleMessage(
      "Начало должно быть раньше конца",
    ),
    "locationHistoryLastHour": MessageLookupByLibrary.simpleMessage(
      "Последний час",
    ),
    "locationHistoryRangeLabel": m7,
    "locationHistoryRangeTitle": MessageLookupByLibrary.simpleMessage("Период"),
    "locationHistoryTo": MessageLookupByLibrary.simpleMessage("По"),
    "locationHistoryToNow": MessageLookupByLibrary.simpleMessage("Сейчас"),
    "locationHistoryUntilNow": m8,
    "locationNeededBody": MessageLookupByLibrary.simpleMessage(
      "Разрешите доступ к геолокации, чтобы друзья могли найти вас, а вы — видеть их на карте.",
    ),
    "locationNeededTitle": MessageLookupByLibrary.simpleMessage(
      "Нужна геолокация",
    ),
    "locationShared": MessageLookupByLibrary.simpleMessage(
      "Геолокация открыта",
    ),
    "locationShares": MessageLookupByLibrary.simpleMessage(
      "Общий доступ к геолокации",
    ),
    "locationSharingOff": MessageLookupByLibrary.simpleMessage(
      "Геолокация скрыта",
    ),
    "locationSharingStopped": MessageLookupByLibrary.simpleMessage(
      "Доступ к геолокации закрыт",
    ),
    "logOut": MessageLookupByLibrary.simpleMessage("Выйти"),
    "longitude": MessageLookupByLibrary.simpleMessage("Долгота"),
    "mapStyleSatellite": MessageLookupByLibrary.simpleMessage("Спутник"),
    "mapStyleStandard": MessageLookupByLibrary.simpleMessage("Стандарт"),
    "message": MessageLookupByLibrary.simpleMessage("Сообщение"),
    "messages": MessageLookupByLibrary.simpleMessage("Сообщения"),
    "minutesAgo": m9,
    "myProfile": MessageLookupByLibrary.simpleMessage("Мой профиль"),
    "navFriends": MessageLookupByLibrary.simpleMessage("Друзья"),
    "navMap": MessageLookupByLibrary.simpleMessage("Карта"),
    "navProfile": MessageLookupByLibrary.simpleMessage("Профиль"),
    "navigate": MessageLookupByLibrary.simpleMessage("Маршрут"),
    "noFriendsFound": m10,
    "noFriendsYet": MessageLookupByLibrary.simpleMessage("Пока нет друзей"),
    "noIncomingRequests": MessageLookupByLibrary.simpleMessage(
      "Нет входящих запросов",
    ),
    "noLocationHistory": MessageLookupByLibrary.simpleMessage(
      "Истории геолокации пока нет",
    ),
    "noOutgoingRequests": MessageLookupByLibrary.simpleMessage(
      "Нет исходящих запросов",
    ),
    "notNow": MessageLookupByLibrary.simpleMessage("Не сейчас"),
    "notifications": MessageLookupByLibrary.simpleMessage("Уведомления"),
    "openSettings": MessageLookupByLibrary.simpleMessage("Открыть настройки"),
    "openSettingsLower": MessageLookupByLibrary.simpleMessage(
      "Открыть настройки",
    ),
    "openStreetMapContributors": MessageLookupByLibrary.simpleMessage(
      "Участники OpenStreetMap",
    ),
    "outgoing": MessageLookupByLibrary.simpleMessage("Исходящие"),
    "phoneNumber": MessageLookupByLibrary.simpleMessage("Номер телефона"),
    "phonePlaceholder": MessageLookupByLibrary.simpleMessage("+7 (999) 000"),
    "preciseLocation": MessageLookupByLibrary.simpleMessage(
      "Точная геолокация",
    ),
    "privacy": MessageLookupByLibrary.simpleMessage("Конфиденциальность"),
    "privacySettings": MessageLookupByLibrary.simpleMessage(
      "Настройки конфиденциальности",
    ),
    "retry": MessageLookupByLibrary.simpleMessage("Повторить"),
    "save": MessageLookupByLibrary.simpleMessage("Сохранить"),
    "sayHelloTo": m11,
    "searchFriends": MessageLookupByLibrary.simpleMessage("Поиск друзей..."),
    "selectedFriends": MessageLookupByLibrary.simpleMessage("Выбранные друзья"),
    "selectedFriendsDesc": MessageLookupByLibrary.simpleMessage(
      "Выберите, кто может вас видеть",
    ),
    "sendFeedback": MessageLookupByLibrary.simpleMessage("Отправить отзыв"),
    "sendRequest": MessageLookupByLibrary.simpleMessage("Отправить запрос"),
    "settings": MessageLookupByLibrary.simpleMessage("Настройки"),
    "shareLocationWith": MessageLookupByLibrary.simpleMessage(
      "Делиться геолокацией с",
    ),
    "sharingLiveLocation": MessageLookupByLibrary.simpleMessage(
      "Трансляция геолокации",
    ),
    "sharingLiveLocationStatus": MessageLookupByLibrary.simpleMessage(
      "Трансляция геолокации",
    ),
    "stopSharingAfter": MessageLookupByLibrary.simpleMessage(
      "Остановить через",
    ),
    "support": MessageLookupByLibrary.simpleMessage("Поддержка"),
    "temporarySharing": MessageLookupByLibrary.simpleMessage(
      "Временный доступ",
    ),
    "userFallback": m12,
    "username": MessageLookupByLibrary.simpleMessage("Имя пользователя"),
    "usernameUpdated": MessageLookupByLibrary.simpleMessage("Имя обновлено"),
    "yourLocationIsHidden": MessageLookupByLibrary.simpleMessage(
      "Ваша геолокация скрыта",
    ),
  };
}
