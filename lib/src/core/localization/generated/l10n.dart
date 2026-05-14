// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'intl/messages_all.dart';

// **************************************************************************
// Generator: Flutter Intl IDE plugin
// Made by Localizely
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, lines_longer_than_80_chars
// ignore_for_file: join_return_with_assignment, prefer_final_in_for_each
// ignore_for_file: avoid_redundant_argument_values, avoid_escaping_inner_quotes

class GeneratedLocalization {
  GeneratedLocalization();

  static GeneratedLocalization? _current;

  static GeneratedLocalization get current {
    assert(
      _current != null,
      'No instance of GeneratedLocalization was loaded. Try to initialize the GeneratedLocalization delegate before accessing GeneratedLocalization.current.',
    );
    return _current!;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<GeneratedLocalization> load(Locale locale) {
    final name = (locale.countryCode?.isEmpty ?? false) ? locale.languageCode : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = GeneratedLocalization();
      GeneratedLocalization._current = instance;

      return instance;
    });
  }

  static GeneratedLocalization of(BuildContext context) {
    final instance = GeneratedLocalization.maybeOf(context);
    assert(
      instance != null,
      'No instance of GeneratedLocalization present in the widget tree. Did you add GeneratedLocalization.delegate in localizationsDelegates?',
    );
    return instance!;
  }

  static GeneratedLocalization? maybeOf(BuildContext context) {
    return Localizations.of<GeneratedLocalization>(context, GeneratedLocalization);
  }

  /// `Выберите язык`
  String get loginLanguageSheetTitle {
    return Intl.message('Выберите язык', name: 'loginLanguageSheetTitle', desc: '', args: []);
  }

  /// `Выбрать`
  String get loginLanguageSheetSelectButton {
    return Intl.message('Выбрать', name: 'loginLanguageSheetSelectButton', desc: '', args: []);
  }

  /// `Русский`
  String get loginLanguageRussian {
    return Intl.message('Русский', name: 'loginLanguageRussian', desc: '', args: []);
  }

  /// `O‘zbekcha`
  String get loginLanguageUzbek {
    return Intl.message('O‘zbekcha', name: 'loginLanguageUzbek', desc: '', args: []);
  }

  /// `English`
  String get loginLanguageEnglish {
    return Intl.message('English', name: 'loginLanguageEnglish', desc: '', args: []);
  }

  /// `Номер телефона не найден`
  String get loginPhoneNotFoundError {
    return Intl.message('Номер телефона не найден', name: 'loginPhoneNotFoundError', desc: '', args: []);
  }

  /// `Вход`
  String get loginRegistrationTitle {
    return Intl.message('Вход', name: 'loginRegistrationTitle', desc: '', args: []);
  }

  /// `Введите номер телефона, чтобы продолжить`
  String get loginRegistrationSubtitle {
    return Intl.message(
      'Введите номер телефона, чтобы продолжить',
      name: 'loginRegistrationSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `Номер телефона`
  String get loginPhoneLabel {
    return Intl.message('Номер телефона', name: 'loginPhoneLabel', desc: '', args: []);
  }

  /// `99 123 45 67`
  String get loginPhoneHint {
    return Intl.message('99 123 45 67', name: 'loginPhoneHint', desc: '', args: []);
  }

  /// `+998`
  String get loginPhonePrefix {
    return Intl.message('+998', name: 'loginPhonePrefix', desc: '', args: []);
  }

  /// `Продолжить`
  String get loginContinueButton {
    return Intl.message('Продолжить', name: 'loginContinueButton', desc: '', args: []);
  }

  /// `Продолжая, вы соглашаетесь с `
  String get loginAgreementPrefix {
    return Intl.message('Продолжая, вы соглашаетесь с ', name: 'loginAgreementPrefix', desc: '', args: []);
  }

  /// `Условиями использования`
  String get loginAgreementTerms {
    return Intl.message('Условиями использования', name: 'loginAgreementTerms', desc: '', args: []);
  }

  /// ` и `
  String get loginAgreementMiddle {
    return Intl.message(' и ', name: 'loginAgreementMiddle', desc: '', args: []);
  }

  /// `Политикой конфиденциальности`
  String get loginAgreementPrivacyPolicy {
    return Intl.message('Политикой конфиденциальности', name: 'loginAgreementPrivacyPolicy', desc: '', args: []);
  }

  /// `.`
  String get loginAgreementSuffix {
    return Intl.message('.', name: 'loginAgreementSuffix', desc: '', args: []);
  }

  /// `Что-то пошло не так. Попробуйте снова.`
  String get otpGenericError {
    return Intl.message('Что-то пошло не так. Попробуйте снова.', name: 'otpGenericError', desc: '', args: []);
  }

  /// `SMS-код отправлен повторно`
  String get otpSmsResent {
    return Intl.message('SMS-код отправлен повторно', name: 'otpSmsResent', desc: '', args: []);
  }

  /// `Подтверждение`
  String get otpTitle {
    return Intl.message('Подтверждение', name: 'otpTitle', desc: '', args: []);
  }

  /// `Введите код, отправленный на {phone}`
  String otpSubtitle(Object phone) {
    return Intl.message('Введите код, отправленный на $phone', name: 'otpSubtitle', desc: '', args: [phone]);
  }

  /// `Отправить снова`
  String get otpResendSms {
    return Intl.message('Отправить снова', name: 'otpResendSms', desc: '', args: []);
  }

  /// `Отправить снова через {time}`
  String otpResendSmsIn(Object time) {
    return Intl.message('Отправить снова через $time', name: 'otpResendSmsIn', desc: '', args: [time]);
  }

  /// `Подтвердить`
  String get otpConfirmButton {
    return Intl.message('Подтвердить', name: 'otpConfirmButton', desc: '', args: []);
  }

  /// `Главная`
  String get homeTitle {
    return Intl.message('Главная', name: 'homeTitle', desc: '', args: []);
  }

  /// `Мои классы`
  String get homeMyClassesSectionTitle {
    return Intl.message('Мои классы', name: 'homeMyClassesSectionTitle', desc: '', args: []);
  }

  /// `Уроки сегодня`
  String get homeTodayLessonsSectionTitle {
    return Intl.message('Уроки сегодня', name: 'homeTodayLessonsSectionTitle', desc: '', args: []);
  }

  /// `Все`
  String get homeAllButton {
    return Intl.message('Все', name: 'homeAllButton', desc: '', args: []);
  }

  /// `Ошибка загрузки`
  String get homeLoadError {
    return Intl.message('Ошибка загрузки', name: 'homeLoadError', desc: '', args: []);
  }

  /// `Повторить`
  String get homeRetryButton {
    return Intl.message('Повторить', name: 'homeRetryButton', desc: '', args: []);
  }

  /// `Уведомления`
  String get homeNotifications {
    return Intl.message('Уведомления', name: 'homeNotifications', desc: '', args: []);
  }

  /// `Все классы`
  String get homeAllClasses {
    return Intl.message('Все классы', name: 'homeAllClasses', desc: '', args: []);
  }

  /// `Все уроки`
  String get homeAllLessons {
    return Intl.message('Все уроки', name: 'homeAllLessons', desc: '', args: []);
  }

  /// `Завершен`
  String get homeLessonStatusCompleted {
    return Intl.message('Завершен', name: 'homeLessonStatusCompleted', desc: '', args: []);
  }

  /// `Сейчас`
  String get homeLessonStatusNow {
    return Intl.message('Сейчас', name: 'homeLessonStatusNow', desc: '', args: []);
  }

  /// `Скоро`
  String get homeLessonStatusUpcoming {
    return Intl.message('Скоро', name: 'homeLessonStatusUpcoming', desc: '', args: []);
  }

  /// `Загрузка`
  String get commonLoading {
    return Intl.message('Загрузка', name: 'commonLoading', desc: '', args: []);
  }

  /// `Ошибка`
  String get commonError {
    return Intl.message('Ошибка', name: 'commonError', desc: '', args: []);
  }

  /// `Ошибка загрузки`
  String get commonLoadError {
    return Intl.message('Ошибка загрузки', name: 'commonLoadError', desc: '', args: []);
  }

  /// `Повторить`
  String get commonRetry {
    return Intl.message('Повторить', name: 'commonRetry', desc: '', args: []);
  }

  /// `Страница не найдена: {error}`
  String commonPageNotFound(Object error) {
    return Intl.message('Страница не найдена: $error', name: 'commonPageNotFound', desc: '', args: [error]);
  }

  /// `Неверный запрос OTP`
  String get commonInvalidOtpRequest {
    return Intl.message('Неверный запрос OTP', name: 'commonInvalidOtpRequest', desc: '', args: []);
  }

  /// `{title} (скоро)`
  String comingSoonWithTitle(Object title) {
    return Intl.message('$title (скоро)', name: 'comingSoonWithTitle', desc: '', args: [title]);
  }

  /// `Главная`
  String get mainNavHome {
    return Intl.message('Главная', name: 'mainNavHome', desc: '', args: []);
  }

  /// `Журнал`
  String get mainNavJournal {
    return Intl.message('Журнал', name: 'mainNavJournal', desc: '', args: []);
  }

  /// `Чаты`
  String get mainNavChats {
    return Intl.message('Чаты', name: 'mainNavChats', desc: '', args: []);
  }

  /// `Профиль`
  String get mainNavProfile {
    return Intl.message('Профиль', name: 'mainNavProfile', desc: '', args: []);
  }

  /// `Журнал`
  String get journalTitle {
    return Intl.message('Журнал', name: 'journalTitle', desc: '', args: []);
  }

  /// `Чаты`
  String get chatTitle {
    return Intl.message('Чаты', name: 'chatTitle', desc: '', args: []);
  }

  /// `Пока нет переписок`
  String get chatListEmpty {
    return Intl.message('Пока нет переписок', name: 'chatListEmpty', desc: '', args: []);
  }

  /// `Напишите другу из его профиля.`
  String get chatListEmptyHint {
    return Intl.message('Напишите другу из его профиля.', name: 'chatListEmptyHint', desc: '', args: []);
  }

  /// `Введите сообщение…`
  String get chatInputHint {
    return Intl.message('Введите сообщение…', name: 'chatInputHint', desc: '', args: []);
  }

  /// `Отправить`
  String get chatSendTooltip {
    return Intl.message('Отправить', name: 'chatSendTooltip', desc: '', args: []);
  }

  /// `Вы можете общаться только с друзьями.`
  String get chatNotFriends {
    return Intl.message('Вы можете общаться только с друзьями.', name: 'chatNotFriends', desc: '', args: []);
  }

  /// `{count, plural, =1{1}other{{count}}}`
  String chatUnreadBadge(num count) {
    return Intl.plural(count, one: '1', other: '$count', name: 'chatUnreadBadge', desc: '', args: [count]);
  }

  /// `Загружаются предыдущие сообщения…`
  String get chatLoadingOlder {
    return Intl.message('Загружаются предыдущие сообщения…', name: 'chatLoadingOlder', desc: '', args: []);
  }

  /// `Сейчас`
  String get chatTimeJustNow {
    return Intl.message('Сейчас', name: 'chatTimeJustNow', desc: '', args: []);
  }

  /// `Вчера`
  String get chatTimeYesterday {
    return Intl.message('Вчера', name: 'chatTimeYesterday', desc: '', args: []);
  }

  /// `Написать`
  String get otherUserOpenChatTooltip {
    return Intl.message('Написать', name: 'otherUserOpenChatTooltip', desc: '', args: []);
  }

  /// `Чат`
  String get friendsOpenChatTooltip {
    return Intl.message('Чат', name: 'friendsOpenChatTooltip', desc: '', args: []);
  }

  /// `Профиль`
  String get profileTitle {
    return Intl.message('Профиль', name: 'profileTitle', desc: '', args: []);
  }

  /// `Настройки`
  String get profileMenuSettings {
    return Intl.message('Настройки', name: 'profileMenuSettings', desc: '', args: []);
  }

  /// `Правила использования`
  String get profileMenuTerms {
    return Intl.message('Правила использования', name: 'profileMenuTerms', desc: '', args: []);
  }

  /// `Поддержка`
  String get profileMenuSupport {
    return Intl.message('Поддержка', name: 'profileMenuSupport', desc: '', args: []);
  }

  /// `Написать через Telegram`
  String get profileSupportTelegram {
    return Intl.message('Написать через Telegram', name: 'profileSupportTelegram', desc: '', args: []);
  }

  /// `Выход`
  String get profileMenuLogout {
    return Intl.message('Выход', name: 'profileMenuLogout', desc: '', args: []);
  }

  /// `Вы точно хотите выйти с аккаунта?`
  String get profileLogoutConfirmTitle {
    return Intl.message('Вы точно хотите выйти с аккаунта?', name: 'profileLogoutConfirmTitle', desc: '', args: []);
  }

  /// `Личные данные`
  String get profilePersonalDataTitle {
    return Intl.message('Личные данные', name: 'profilePersonalDataTitle', desc: '', args: []);
  }

  /// `ID`
  String get profilePersonalDataIdLabel {
    return Intl.message('ID', name: 'profilePersonalDataIdLabel', desc: '', args: []);
  }

  /// `Дата рождения`
  String get profilePersonalDataDobLabel {
    return Intl.message('Дата рождения', name: 'profilePersonalDataDobLabel', desc: '', args: []);
  }

  /// `Пол`
  String get profilePersonalDataGenderLabel {
    return Intl.message('Пол', name: 'profilePersonalDataGenderLabel', desc: '', args: []);
  }

  /// `Телефон номер для связи`
  String get profilePersonalDataPhoneLabel {
    return Intl.message('Телефон номер для связи', name: 'profilePersonalDataPhoneLabel', desc: '', args: []);
  }

  /// `Адрес`
  String get profilePersonalDataAddressLabel {
    return Intl.message('Адрес', name: 'profilePersonalDataAddressLabel', desc: '', args: []);
  }

  /// `Серия и номер паспорта`
  String get profilePersonalDataPassportLabel {
    return Intl.message('Серия и номер паспорта', name: 'profilePersonalDataPassportLabel', desc: '', args: []);
  }

  /// `Аватар`
  String get profileAvatarSheetTitle {
    return Intl.message('Аватар', name: 'profileAvatarSheetTitle', desc: '', args: []);
  }

  /// `Загрузить из галереи`
  String get profileAvatarSheetGallery {
    return Intl.message('Загрузить из галереи', name: 'profileAvatarSheetGallery', desc: '', args: []);
  }

  /// `Сделать снимок`
  String get profileAvatarSheetCamera {
    return Intl.message('Сделать снимок', name: 'profileAvatarSheetCamera', desc: '', args: []);
  }

  /// `Установить фото`
  String get profileAvatarSheetSetPhoto {
    return Intl.message('Установить фото', name: 'profileAvatarSheetSetPhoto', desc: '', args: []);
  }

  /// `Удалить фото`
  String get profileAvatarSheetDeletePhoto {
    return Intl.message('Удалить фото', name: 'profileAvatarSheetDeletePhoto', desc: '', args: []);
  }

  /// `Язык`
  String get settingsLanguageTitle {
    return Intl.message('Язык', name: 'settingsLanguageTitle', desc: '', args: []);
  }

  /// `Нет`
  String get commonNo {
    return Intl.message('Нет', name: 'commonNo', desc: '', args: []);
  }

  /// `Да`
  String get commonYes {
    return Intl.message('Да', name: 'commonYes', desc: '', args: []);
  }

  /// `Отмена`
  String get commonCancel {
    return Intl.message('Отмена', name: 'commonCancel', desc: '', args: []);
  }

  /// `Закрыть`
  String get commonClose {
    return Intl.message('Закрыть', name: 'commonClose', desc: '', args: []);
  }

  /// `Ошибка`
  String get commonErrorGeneric {
    return Intl.message('Ошибка', name: 'commonErrorGeneric', desc: '', args: []);
  }

  /// `Что-то пошло не так`
  String get commonSomethingWrong {
    return Intl.message('Что-то пошло не так', name: 'commonSomethingWrong', desc: '', args: []);
  }

  /// `Дашборд`
  String get shellNavDashboard {
    return Intl.message('Дашборд', name: 'shellNavDashboard', desc: '', args: []);
  }

  /// `Календарь`
  String get shellNavCalendar {
    return Intl.message('Календарь', name: 'shellNavCalendar', desc: '', args: []);
  }

  /// `Вехи`
  String get shellNavMilestones {
    return Intl.message('Вехи', name: 'shellNavMilestones', desc: '', args: []);
  }

  /// `Чаты`
  String get shellNavChats {
    return Intl.message('Чаты', name: 'shellNavChats', desc: '', args: []);
  }

  /// `Профиль`
  String get shellNavProfile {
    return Intl.message('Профиль', name: 'shellNavProfile', desc: '', args: []);
  }

  /// `Соцсеть`
  String get profileSectionSocial {
    return Intl.message('Соцсеть', name: 'profileSectionSocial', desc: '', args: []);
  }

  /// `Аккаунт`
  String get profileSectionAccount {
    return Intl.message('Аккаунт', name: 'profileSectionAccount', desc: '', args: []);
  }

  /// `Оформление`
  String get profileSectionAppearance {
    return Intl.message('Оформление', name: 'profileSectionAppearance', desc: '', args: []);
  }

  /// `Друзья`
  String get profileFriendsTitle {
    return Intl.message('Друзья', name: 'profileFriendsTitle', desc: '', args: []);
  }

  /// `Подключайтесь к знакомым`
  String get profileFriendsSubtitleEmpty {
    return Intl.message('Подключайтесь к знакомым', name: 'profileFriendsSubtitleEmpty', desc: '', args: []);
  }

  /// `{count, plural, =1{1 связь}other{{count} связей}}`
  String profileFriendsConnections(num count) {
    return Intl.plural(
      count,
      one: '1 связь',
      other: '$count связей',
      name: 'profileFriendsConnections',
      desc: '',
      args: [count],
    );
  }

  /// `Редактировать профиль`
  String get profileNavEditTitle {
    return Intl.message('Редактировать профиль', name: 'profileNavEditTitle', desc: '', args: []);
  }

  /// `Имя, био и фото`
  String get profileNavEditSubtitle {
    return Intl.message('Имя, био и фото', name: 'profileNavEditSubtitle', desc: '', args: []);
  }

  /// `Конфиденциальность`
  String get profileNavPrivacyTitle {
    return Intl.message('Конфиденциальность', name: 'profileNavPrivacyTitle', desc: '', args: []);
  }

  /// `Кто видит вашу активность`
  String get profileNavPrivacySubtitle {
    return Intl.message('Кто видит вашу активность', name: 'profileNavPrivacySubtitle', desc: '', args: []);
  }

  /// `Тема`
  String get profileThemeLabel {
    return Intl.message('Тема', name: 'profileThemeLabel', desc: '', args: []);
  }

  /// `Системная`
  String get themeModeSystem {
    return Intl.message('Системная', name: 'themeModeSystem', desc: '', args: []);
  }

  /// `Светлая`
  String get themeModeLight {
    return Intl.message('Светлая', name: 'themeModeLight', desc: '', args: []);
  }

  /// `Тёмная`
  String get themeModeDark {
    return Intl.message('Тёмная', name: 'themeModeDark', desc: '', args: []);
  }

  /// `Тема и язык меняются сразу во всём приложении.`
  String get profileAppearanceHint {
    return Intl.message(
      'Тема и язык меняются сразу во всём приложении.',
      name: 'profileAppearanceHint',
      desc: '',
      args: [],
    );
  }

  /// `Как в настройках устройства`
  String get profileThemeModeSubtitleSystem {
    return Intl.message('Как в настройках устройства', name: 'profileThemeModeSubtitleSystem', desc: '', args: []);
  }

  /// `Светлый интерфейс в любое время`
  String get profileThemeModeSubtitleLight {
    return Intl.message('Светлый интерфейс в любое время', name: 'profileThemeModeSubtitleLight', desc: '', args: []);
  }

  /// `Тёмный интерфейс, удобно ночью`
  String get profileThemeModeSubtitleDark {
    return Intl.message('Тёмный интерфейс, удобно ночью', name: 'profileThemeModeSubtitleDark', desc: '', args: []);
  }

  /// `Язык`
  String get profileLanguageLabel {
    return Intl.message('Язык', name: 'profileLanguageLabel', desc: '', args: []);
  }

  /// `Потяните селектор вверх, чтобы расширить окно. Нажмите язык — он применится сразу.`
  String get profileLanguageSheetHint {
    return Intl.message(
      'Потяните селектор вверх, чтобы расширить окно. Нажмите язык — он применится сразу.',
      name: 'profileLanguageSheetHint',
      desc: '',
      args: [],
    );
  }

  /// `Интерфейс на английском`
  String get profileLanguageSubtitleEn {
    return Intl.message('Интерфейс на английском', name: 'profileLanguageSubtitleEn', desc: '', args: []);
  }

  /// `Интерфейс на русском`
  String get profileLanguageSubtitleRu {
    return Intl.message('Интерфейс на русском', name: 'profileLanguageSubtitleRu', desc: '', args: []);
  }

  /// `Интерфейс на узбекском`
  String get profileLanguageSubtitleUz {
    return Intl.message('Интерфейс на узбекском', name: 'profileLanguageSubtitleUz', desc: '', args: []);
  }

  /// `Язык обновлён`
  String get profileLanguageUpdated {
    return Intl.message('Язык обновлён', name: 'profileLanguageUpdated', desc: '', args: []);
  }

  /// `Сессия`
  String get profileSessionLabel {
    return Intl.message('Сессия', name: 'profileSessionLabel', desc: '', args: []);
  }

  /// `Не удалось загрузить профиль`
  String get profileLoadErrorTitle {
    return Intl.message('Не удалось загрузить профиль', name: 'profileLoadErrorTitle', desc: '', args: []);
  }

  /// `Потяните для обновления или повторите попытку.`
  String get profileLoadErrorSubtitle {
    return Intl.message(
      'Потяните для обновления или повторите попытку.',
      name: 'profileLoadErrorSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `Дата рождения`
  String get profileBirthDateLabel {
    return Intl.message('Дата рождения', name: 'profileBirthDateLabel', desc: '', args: []);
  }

  /// `Для расчётов статистики жизни`
  String get profileBirthDateSubtitle {
    return Intl.message('Для расчётов статистики жизни', name: 'profileBirthDateSubtitle', desc: '', args: []);
  }

  /// `Не указана`
  String get profileBirthDateNotSet {
    return Intl.message('Не указана', name: 'profileBirthDateNotSet', desc: '', args: []);
  }

  /// `{count, plural, =1{1 друг}other{{count} друзей}}`
  String profileFriendsCountBadge(num count) {
    return Intl.plural(
      count,
      one: '1 друг',
      other: '$count друзей',
      name: 'profileFriendsCountBadge',
      desc: '',
      args: [count],
    );
  }

  /// `Вехи`
  String get milestonesTimelineTitle {
    return Intl.message('Вехи', name: 'milestonesTimelineTitle', desc: '', args: []);
  }

  /// `Ваш путь по годам.`
  String get milestonesTimelineSubtitle {
    return Intl.message('Ваш путь по годам.', name: 'milestonesTimelineSubtitle', desc: '', args: []);
  }

  /// `Фиксируйте успехи и поворотные моменты — так складывается ваша история.`
  String get milestonesEmptyBodyHint {
    return Intl.message(
      'Фиксируйте успехи и поворотные моменты — так складывается ваша история.',
      name: 'milestonesEmptyBodyHint',
      desc: '',
      args: [],
    );
  }

  /// `Пока пусто`
  String get milestonesEmptyTitle {
    return Intl.message('Пока пусто', name: 'milestonesEmptyTitle', desc: '', args: []);
  }

  /// `Добавить`
  String get milestonesFabAdd {
    return Intl.message('Добавить', name: 'milestonesFabAdd', desc: '', args: []);
  }

  /// `Добавить веху`
  String get milestonesEmptyPrimary {
    return Intl.message('Добавить веху', name: 'milestonesEmptyPrimary', desc: '', args: []);
  }

  /// `{count, plural, =1{1 веха}other{{count} вех}}`
  String milestoneSummaryMilestonesPart(num count) {
    return Intl.plural(
      count,
      one: '1 веха',
      other: '$count вех',
      name: 'milestoneSummaryMilestonesPart',
      desc: '',
      args: [count],
    );
  }

  /// `{count, plural, =1{1 год}other{{count} лет}}`
  String milestoneSummaryYearsPart(num count) {
    return Intl.plural(
      count,
      one: '1 год',
      other: '$count лет',
      name: 'milestoneSummaryYearsPart',
      desc: '',
      args: [count],
    );
  }

  /// ` · `
  String get milestoneSummarySeparator {
    return Intl.message(' · ', name: 'milestoneSummarySeparator', desc: '', args: []);
  }

  /// `{count, plural, =1{1 момент}other{{count} моментов}}`
  String milestonesYearMomentsLine(num count) {
    return Intl.plural(
      count,
      one: '1 момент',
      other: '$count моментов',
      name: 'milestonesYearMomentsLine',
      desc: '',
      args: [count],
    );
  }

  /// `Удалить веху?`
  String get milestonesRemoveTitle {
    return Intl.message('Удалить веху?', name: 'milestonesRemoveTitle', desc: '', args: []);
  }

  /// `Это нельзя отменить. Веха «{title}» будет удалена навсегда.`
  String milestonesRemoveBody(Object title) {
    return Intl.message(
      'Это нельзя отменить. Веха «$title» будет удалена навсегда.',
      name: 'milestonesRemoveBody',
      desc: '',
      args: [title],
    );
  }

  /// `Удалить`
  String get milestonesRemoveConfirm {
    return Intl.message('Удалить', name: 'milestonesRemoveConfirm', desc: '', args: []);
  }

  /// `Не удалось загрузить вехи`
  String get milestonesLoadFailedTitle {
    return Intl.message('Не удалось загрузить вехи', name: 'milestonesLoadFailedTitle', desc: '', args: []);
  }

  /// `Друзья`
  String get friendsTitle {
    return Intl.message('Друзья', name: 'friendsTitle', desc: '', args: []);
  }

  /// `Найти людей`
  String get friendsFindPeopleTooltip {
    return Intl.message('Найти людей', name: 'friendsFindPeopleTooltip', desc: '', args: []);
  }

  /// `Запросы`
  String get friendsTabRequests {
    return Intl.message('Запросы', name: 'friendsTabRequests', desc: '', args: []);
  }

  /// `Запросы · {count}`
  String friendsTabRequestsWithCount(num count) {
    return Intl.message('Запросы · $count', name: 'friendsTabRequestsWithCount', desc: '', args: [count]);
  }

  /// `Ваши друзья ({count})`
  String friendsTabYourFriendsCount(num count) {
    return Intl.message('Ваши друзья ($count)', name: 'friendsTabYourFriendsCount', desc: '', args: [count]);
  }

  /// `Вы в курсе всех событий`
  String get friendsCaughtUpTitle {
    return Intl.message('Вы в курсе всех событий', name: 'friendsCaughtUpTitle', desc: '', args: []);
  }

  /// `Входящие запросы в друзья появятся здесь.`
  String get friendsCaughtUpBody {
    return Intl.message('Входящие запросы в друзья появятся здесь.', name: 'friendsCaughtUpBody', desc: '', args: []);
  }

  /// `Запрос в друзья`
  String get friendRequestStubTitle {
    return Intl.message('Запрос в друзья', name: 'friendRequestStubTitle', desc: '', args: []);
  }

  /// `Хочет подключиться`
  String get friendRequestWantsConnect {
    return Intl.message('Хочет подключиться', name: 'friendRequestWantsConnect', desc: '', args: []);
  }

  /// `Отклонить`
  String get friendsDecline {
    return Intl.message('Отклонить', name: 'friendsDecline', desc: '', args: []);
  }

  /// `Принять`
  String get friendsAccept {
    return Intl.message('Принять', name: 'friendsAccept', desc: '', args: []);
  }

  /// `Пока нет друзей`
  String get friendsNoFriendsYetTitle {
    return Intl.message('Пока нет друзей', name: 'friendsNoFriendsYetTitle', desc: '', args: []);
  }

  /// `Отправляйте запросы из профилей или находите людей ниже.`
  String get friendsNoFriendsBody {
    return Intl.message(
      'Отправляйте запросы из профилей или находите людей ниже.',
      name: 'friendsNoFriendsBody',
      desc: '',
      args: [],
    );
  }

  /// `Найти людей`
  String get friendsFindPeopleCta {
    return Intl.message('Найти людей', name: 'friendsFindPeopleCta', desc: '', args: []);
  }

  /// `Не удалось загрузить друзей`
  String get friendsCouldNotLoad {
    return Intl.message('Не удалось загрузить друзей', name: 'friendsCouldNotLoad', desc: '', args: []);
  }

  /// `Друзья с {date}`
  String friendsSinceLine(Object date) {
    return Intl.message('Друзья с $date', name: 'friendsSinceLine', desc: '', args: [date]);
  }

  /// `Жизнь в цифрах`
  String get dashboardLifeInNumbers {
    return Intl.message('Жизнь в цифрах', name: 'dashboardLifeInNumbers', desc: '', args: []);
  }

  /// `Ваша жизнь сейчас`
  String get dashboardYourLifeHeadline {
    return Intl.message('Ваша жизнь сейчас', name: 'dashboardYourLifeHeadline', desc: '', args: []);
  }

  /// `{date} · Откройте профиль касанием`
  String dashboardFriendsSinceLine(Object date) {
    return Intl.message('$date · Откройте профиль касанием', name: 'dashboardFriendsSinceLine', desc: '', args: [date]);
  }

  /// `Новая веха`
  String get addMilestoneTitle {
    return Intl.message('Новая веха', name: 'addMilestoneTitle', desc: '', args: []);
  }

  /// `Зафиксируйте важный момент — потом можно править во временной шкале.`
  String get addMilestoneLead {
    return Intl.message(
      'Зафиксируйте важный момент — потом можно править во временной шкале.',
      name: 'addMilestoneLead',
      desc: '',
      args: [],
    );
  }

  /// `Подробности`
  String get addMilestoneSectionDetails {
    return Intl.message('Подробности', name: 'addMilestoneSectionDetails', desc: '', args: []);
  }

  /// `Ясное название поможет позже вспомнить момент.`
  String get addMilestoneSectionDetailsHint {
    return Intl.message(
      'Ясное название поможет позже вспомнить момент.',
      name: 'addMilestoneSectionDetailsHint',
      desc: '',
      args: [],
    );
  }

  /// `Заголовок`
  String get addMilestoneTitleLabel {
    return Intl.message('Заголовок', name: 'addMilestoneTitleLabel', desc: '', args: []);
  }

  /// `напр. Защита диплома`
  String get addMilestoneTitleHint {
    return Intl.message('напр. Защита диплома', name: 'addMilestoneTitleHint', desc: '', args: []);
  }

  /// `Добавьте заголовок, чтобы сохранить веху`
  String get addMilestoneTitleError {
    return Intl.message('Добавьте заголовок, чтобы сохранить веху', name: 'addMilestoneTitleError', desc: '', args: []);
  }

  /// `Описание`
  String get addMilestoneDescLabel {
    return Intl.message('Описание', name: 'addMilestoneDescLabel', desc: '', args: []);
  }

  /// `Необязательно — что произошло, где, кто участвовал`
  String get addMilestoneDescHint {
    return Intl.message(
      'Необязательно — что произошло, где, кто участвовал',
      name: 'addMilestoneDescHint',
      desc: '',
      args: [],
    );
  }

  /// `Когда это было?`
  String get addMilestoneWhenTitle {
    return Intl.message('Когда это было?', name: 'addMilestoneWhenTitle', desc: '', args: []);
  }

  /// `Сегодня`
  String get addMilestoneToday {
    return Intl.message('Сегодня', name: 'addMilestoneToday', desc: '', args: []);
  }

  /// `Вчера`
  String get addMilestoneYesterday {
    return Intl.message('Вчера', name: 'addMilestoneYesterday', desc: '', args: []);
  }

  /// `Завтра`
  String get addMilestoneTomorrow {
    return Intl.message('Завтра', name: 'addMilestoneTomorrow', desc: '', args: []);
  }

  /// `Допустимы будущие даты (например, предстоящая веха).`
  String get addMilestonePickDateHint {
    return Intl.message(
      'Допустимы будущие даты (например, предстоящая веха).',
      name: 'addMilestonePickDateHint',
      desc: '',
      args: [],
    );
  }

  /// `Категория`
  String get addMilestoneSectionCategory {
    return Intl.message('Категория', name: 'addMilestoneSectionCategory', desc: '', args: []);
  }

  /// `Подберите по смыслу — только для группировки.`
  String get addMilestoneSectionCategoryHint {
    return Intl.message(
      'Подберите по смыслу — только для группировки.',
      name: 'addMilestoneSectionCategoryHint',
      desc: '',
      args: [],
    );
  }

  /// `Отмена`
  String get addMilestoneCancel {
    return Intl.message('Отмена', name: 'addMilestoneCancel', desc: '', args: []);
  }

  /// `Сохранить`
  String get addMilestoneSave {
    return Intl.message('Сохранить', name: 'addMilestoneSave', desc: '', args: []);
  }

  /// `Поиск по имени`
  String get searchScreenHint {
    return Intl.message('Поиск по имени', name: 'searchScreenHint', desc: '', args: []);
  }

  /// `Поиск`
  String get searchScreenTitleFallback {
    return Intl.message('Поиск', name: 'searchScreenTitleFallback', desc: '', args: []);
  }

  /// `Профиль`
  String get otherUserProfileTitle {
    return Intl.message('Профиль', name: 'otherUserProfileTitle', desc: '', args: []);
  }

  /// `Пользователь не найден`
  String get userNotFound {
    return Intl.message('Пользователь не найден', name: 'userNotFound', desc: '', args: []);
  }

  /// `Дашборд`
  String get friendDashboardTitle {
    return Intl.message('Дашборд', name: 'friendDashboardTitle', desc: '', args: []);
  }

  /// `Вехи`
  String get friendMilestonesTitle {
    return Intl.message('Вехи', name: 'friendMilestonesTitle', desc: '', args: []);
  }

  /// `У этого друга закрыты вехи.`
  String get friendMilestonesPrivate {
    return Intl.message('У этого друга закрыты вехи.', name: 'friendMilestonesPrivate', desc: '', args: []);
  }

  /// `Вехи друга по годам.`
  String get friendMilestonesSubtitle {
    return Intl.message('Вехи друга по годам.', name: 'friendMilestonesSubtitle', desc: '', args: []);
  }

  /// `Пока нет вех.`
  String get friendNoMilestonesYet {
    return Intl.message('Пока нет вех.', name: 'friendNoMilestonesYet', desc: '', args: []);
  }

  /// `Их жизнь сейчас`
  String get friendTheirLifeHero {
    return Intl.message('Их жизнь сейчас', name: 'friendTheirLifeHero', desc: '', args: []);
  }

  /// `Метрики жизни для этого профиля недоступны.`
  String get lifeMetricsUnavailable {
    return Intl.message(
      'Метрики жизни для этого профиля недоступны.',
      name: 'lifeMetricsUnavailable',
      desc: '',
      args: [],
    );
  }

  /// `Сохранить`
  String get editProfileSave {
    return Intl.message('Сохранить', name: 'editProfileSave', desc: '', args: []);
  }

  /// `Отображаемое имя`
  String get editProfileDisplayNameLabel {
    return Intl.message('Отображаемое имя', name: 'editProfileDisplayNameLabel', desc: '', args: []);
  }

  /// `Био`
  String get editProfileBioLabel {
    return Intl.message('Био', name: 'editProfileBioLabel', desc: '', args: []);
  }

  /// `Конфиденциальность`
  String get profilePrivacyTitle {
    return Intl.message('Конфиденциальность', name: 'profilePrivacyTitle', desc: '', args: []);
  }

  /// `Показывать друзьям статистику жизни`
  String get privacyToggleStatsFriends {
    return Intl.message('Показывать друзьям статистику жизни', name: 'privacyToggleStatsFriends', desc: '', args: []);
  }

  /// `Показывать друзьям привычки`
  String get privacyToggleHabitsFriends {
    return Intl.message('Показывать друзьям привычки', name: 'privacyToggleHabitsFriends', desc: '', args: []);
  }

  /// `Показывать друзьям вехи`
  String get privacyToggleMilestonesFriends {
    return Intl.message('Показывать друзьям вехи', name: 'privacyToggleMilestonesFriends', desc: '', args: []);
  }

  /// `От {name}`
  String friendRequestFrom(Object name) {
    return Intl.message('От $name', name: 'friendRequestFrom', desc: '', args: [name]);
  }

  /// `Образование`
  String get milestoneCategoryEducation {
    return Intl.message('Образование', name: 'milestoneCategoryEducation', desc: '', args: []);
  }

  /// `Карьера`
  String get milestoneCategoryCareer {
    return Intl.message('Карьера', name: 'milestoneCategoryCareer', desc: '', args: []);
  }

  /// `Отношения`
  String get milestoneCategoryRelationship {
    return Intl.message('Отношения', name: 'milestoneCategoryRelationship', desc: '', args: []);
  }

  /// `Путешествия`
  String get milestoneCategoryTravel {
    return Intl.message('Путешествия', name: 'milestoneCategoryTravel', desc: '', args: []);
  }

  /// `Здоровье`
  String get milestoneCategoryHealth {
    return Intl.message('Здоровье', name: 'milestoneCategoryHealth', desc: '', args: []);
  }

  /// `Личное`
  String get milestoneCategoryPersonal {
    return Intl.message('Личное', name: 'milestoneCategoryPersonal', desc: '', args: []);
  }

  /// `Другое`
  String get milestoneCategoryOther {
    return Intl.message('Другое', name: 'milestoneCategoryOther', desc: '', args: []);
  }

  /// `Нет данных`
  String get dashboardNoData {
    return Intl.message('Нет данных', name: 'dashboardNoData', desc: '', args: []);
  }

  /// `Дней прожито`
  String get dashboardStatDaysLived {
    return Intl.message('Дней прожито', name: 'dashboardStatDaysLived', desc: '', args: []);
  }

  /// `Недель прожито`
  String get dashboardStatWeeksLived {
    return Intl.message('Недель прожито', name: 'dashboardStatWeeksLived', desc: '', args: []);
  }

  /// `~ Лет во сне (8 ч/день)`
  String get dashboardStatSleepYearsApprox {
    return Intl.message('~ Лет во сне (8 ч/день)', name: 'dashboardStatSleepYearsApprox', desc: '', args: []);
  }

  /// `~ Сердцебиений`
  String get dashboardStatHeartbeatsApprox {
    return Intl.message('~ Сердцебиений', name: 'dashboardStatHeartbeatsApprox', desc: '', args: []);
  }

  /// `~ Вдохов`
  String get dashboardStatBreathsApprox {
    return Intl.message('~ Вдохов', name: 'dashboardStatBreathsApprox', desc: '', args: []);
  }

  /// `Прогресс жизни`
  String get dashboardStatLifeProgressPercent {
    return Intl.message('Прогресс жизни', name: 'dashboardStatLifeProgressPercent', desc: '', args: []);
  }

  /// `{percent}% от условной дуги 80 лет`
  String dashboardLifeProgressSubtitle(Object percent) {
    return Intl.message(
      '$percent% от условной дуги 80 лет',
      name: 'dashboardLifeProgressSubtitle',
      desc: '',
      args: [percent],
    );
  }

  /// `г`
  String get ageCounterYearsShort {
    return Intl.message('г', name: 'ageCounterYearsShort', desc: '', args: []);
  }

  /// `мес`
  String get ageCounterMonthsShort {
    return Intl.message('мес', name: 'ageCounterMonthsShort', desc: '', args: []);
  }

  /// `(календарь)`
  String get ageCounterCalendarNote {
    return Intl.message('(календарь)', name: 'ageCounterCalendarNote', desc: '', args: []);
  }

  /// `{years} г · {months} мес · с дня рождения`
  String ageCounterSinceBirthdayLine(Object years, Object months) {
    return Intl.message(
      '$years г · $months мес · с дня рождения',
      name: 'ageCounterSinceBirthdayLine',
      desc: '',
      args: [years, months],
    );
  }

  /// `Не указана дата рождения`
  String get lifeCalendarBirthDateMissing {
    return Intl.message('Не указана дата рождения', name: 'lifeCalendarBirthDateMissing', desc: '', args: []);
  }

  /// `Календарь жизни`
  String get lifeCalendarTitle {
    return Intl.message('Календарь жизни', name: 'lifeCalendarTitle', desc: '', args: []);
  }

  /// `Каждый квадрат — неделя вашей жизни. Листайте годы и нажимите на неделю, чтобы отметить настроение.`
  String get lifeCalendarIntro {
    return Intl.message(
      'Каждый квадрат — неделя вашей жизни. Листайте годы и нажимите на неделю, чтобы отметить настроение.',
      name: 'lifeCalendarIntro',
      desc: '',
      args: [],
    );
  }

  /// `Легенда настроений`
  String get lifeCalendarMoodLegend {
    return Intl.message('Легенда настроений', name: 'lifeCalendarMoodLegend', desc: '', args: []);
  }

  /// `Продуктивно`
  String get lifeCalendarMoodProductive {
    return Intl.message('Продуктивно', name: 'lifeCalendarMoodProductive', desc: '', args: []);
  }

  /// `Радость`
  String get lifeCalendarMoodHappy {
    return Intl.message('Радость', name: 'lifeCalendarMoodHappy', desc: '', args: []);
  }

  /// `Тяжело`
  String get lifeCalendarMoodHard {
    return Intl.message('Тяжело', name: 'lifeCalendarMoodHard', desc: '', args: []);
  }

  /// `Путешествие`
  String get lifeCalendarMoodTravel {
    return Intl.message('Путешествие', name: 'lifeCalendarMoodTravel', desc: '', args: []);
  }

  /// `Пусто`
  String get lifeCalendarMoodEmptyChip {
    return Intl.message('Пусто', name: 'lifeCalendarMoodEmptyChip', desc: '', args: []);
  }

  /// `Без метки`
  String get lifeCalendarMoodUntagged {
    return Intl.message('Без метки', name: 'lifeCalendarMoodUntagged', desc: '', args: []);
  }

  /// `Неделя {weekNumber} · {year}`
  String lifeCalendarWeekHeader(Object weekNumber, Object year) {
    return Intl.message(
      'Неделя $weekNumber · $year',
      name: 'lifeCalendarWeekHeader',
      desc: '',
      args: [weekNumber, year],
    );
  }

  /// `Как прошла эта неделя?`
  String get lifeCalendarWeekFeelPrompt {
    return Intl.message('Как прошла эта неделя?', name: 'lifeCalendarWeekFeelPrompt', desc: '', args: []);
  }

  /// `Сохранить неделю`
  String get lifeCalendarSaveWeek {
    return Intl.message('Сохранить неделю', name: 'lifeCalendarSaveWeek', desc: '', args: []);
  }

  /// `Заметка (необязательно)`
  String get lifeCalendarWeekNoteOptional {
    return Intl.message('Заметка (необязательно)', name: 'lifeCalendarWeekNoteOptional', desc: '', args: []);
  }

  /// `Добро пожаловать`
  String get authWelcomeTitle {
    return Intl.message('Добро пожаловать', name: 'authWelcomeTitle', desc: '', args: []);
  }

  /// `Войдите с помощью почты и пароля.`
  String get authSignInSubtitle {
    return Intl.message('Войдите с помощью почты и пароля.', name: 'authSignInSubtitle', desc: '', args: []);
  }

  /// `Email`
  String get authEmailLabel {
    return Intl.message('Email', name: 'authEmailLabel', desc: '', args: []);
  }

  /// `Пароль`
  String get authPasswordLabel {
    return Intl.message('Пароль', name: 'authPasswordLabel', desc: '', args: []);
  }

  /// `Войти`
  String get authSignInButton {
    return Intl.message('Войти', name: 'authSignInButton', desc: '', args: []);
  }

  /// `Создать аккаунт`
  String get authCreateAccountCta {
    return Intl.message('Создать аккаунт', name: 'authCreateAccountCta', desc: '', args: []);
  }

  /// `Создать аккаунт`
  String get authRegisterTitle {
    return Intl.message('Создать аккаунт', name: 'authRegisterTitle', desc: '', args: []);
  }

  /// `Email и пароль (минимум 6 символов).`
  String get authRegisterSubtitle {
    return Intl.message('Email и пароль (минимум 6 символов).', name: 'authRegisterSubtitle', desc: '', args: []);
  }

  /// `Зарегистрироваться`
  String get authRegisterButton {
    return Intl.message('Зарегистрироваться', name: 'authRegisterButton', desc: '', args: []);
  }

  /// `you@example.com`
  String get authEmailHint {
    return Intl.message('you@example.com', name: 'authEmailHint', desc: '', args: []);
  }

  /// `Ошибка входа`
  String get authLoginErrorFallback {
    return Intl.message('Ошибка входа', name: 'authLoginErrorFallback', desc: '', args: []);
  }

  /// `Ошибка регистрации`
  String get authRegisterErrorFallback {
    return Intl.message('Ошибка регистрации', name: 'authRegisterErrorFallback', desc: '', args: []);
  }

  /// `Life in Numbers`
  String get onboardingHeroStep0 {
    return Intl.message('Life in Numbers', name: 'onboardingHeroStep0', desc: '', args: []);
  }

  /// `Ваш профиль`
  String get onboardingHeroStep1 {
    return Intl.message('Ваш профиль', name: 'onboardingHeroStep1', desc: '', args: []);
  }

  /// `Когда вы родились? Мы покажем вашу жизнь наглядно.`
  String get onboardingSubtitleStep0 {
    return Intl.message(
      'Когда вы родились? Мы покажем вашу жизнь наглядно.',
      name: 'onboardingSubtitleStep0',
      desc: '',
      args: [],
    );
  }

  /// `Уникальный никнейм и как вас видят другие.`
  String get onboardingSubtitleStep1 {
    return Intl.message(
      'Уникальный никнейм и как вас видят другие.',
      name: 'onboardingSubtitleStep1',
      desc: '',
      args: [],
    );
  }

  /// `Далее`
  String get onboardingContinue {
    return Intl.message('Далее', name: 'onboardingContinue', desc: '', args: []);
  }

  /// `Имя пользователя`
  String get onboardingUsernameLabel {
    return Intl.message('Имя пользователя', name: 'onboardingUsernameLabel', desc: '', args: []);
  }

  /// `your_name`
  String get onboardingUsernameHint {
    return Intl.message('your_name', name: 'onboardingUsernameHint', desc: '', args: []);
  }

  /// `Отображаемое имя`
  String get onboardingDisplayNameLabel {
    return Intl.message('Отображаемое имя', name: 'onboardingDisplayNameLabel', desc: '', args: []);
  }

  /// `Алекс`
  String get onboardingDisplayNameHint {
    return Intl.message('Алекс', name: 'onboardingDisplayNameHint', desc: '', args: []);
  }

  /// `О себе (необязательно)`
  String get onboardingBioLabel {
    return Intl.message('О себе (необязательно)', name: 'onboardingBioLabel', desc: '', args: []);
  }

  /// `Несколько слов о вас`
  String get onboardingBioHint {
    return Intl.message('Несколько слов о вас', name: 'onboardingBioHint', desc: '', args: []);
  }

  /// `Назад`
  String get onboardingBack {
    return Intl.message('Назад', name: 'onboardingBack', desc: '', args: []);
  }

  /// `Начать`
  String get onboardingStart {
    return Intl.message('Начать', name: 'onboardingStart', desc: '', args: []);
  }

  /// `Минимум 3 символа в имени пользователя`
  String get onboardingErrorUsernameMinLength {
    return Intl.message(
      'Минимум 3 символа в имени пользователя',
      name: 'onboardingErrorUsernameMinLength',
      desc: '',
      args: [],
    );
  }

  /// `Только буквы, цифры и подчёркивание`
  String get onboardingErrorUsernameChars {
    return Intl.message(
      'Только буквы, цифры и подчёркивание',
      name: 'onboardingErrorUsernameChars',
      desc: '',
      args: [],
    );
  }

  /// `Укажите отображаемое имя`
  String get onboardingErrorDisplayNameEmpty {
    return Intl.message('Укажите отображаемое имя', name: 'onboardingErrorDisplayNameEmpty', desc: '', args: []);
  }

  /// `Вы не авторизованы`
  String get onboardingErrorNotSignedIn {
    return Intl.message('Вы не авторизованы', name: 'onboardingErrorNotSignedIn', desc: '', args: []);
  }

  /// `Это имя пользователя занято`
  String get onboardingErrorUsernameTaken {
    return Intl.message('Это имя пользователя занято', name: 'onboardingErrorUsernameTaken', desc: '', args: []);
  }

  /// `Добавить в друзья`
  String get otherUserAddFriend {
    return Intl.message('Добавить в друзья', name: 'otherUserAddFriend', desc: '', args: []);
  }

  /// `Запрос отправлен`
  String get otherUserFriendRequestSent {
    return Intl.message('Запрос отправлен', name: 'otherUserFriendRequestSent', desc: '', args: []);
  }

  /// `Участник`
  String get otherUserMemberFallback {
    return Intl.message('Участник', name: 'otherUserMemberFallback', desc: '', args: []);
  }
}

class AppLocalizationDelegate extends LocalizationsDelegate<GeneratedLocalization> {
  const AppLocalizationDelegate();

  List<Locale> get supportedLocales {
    return const <Locale>[
      Locale.fromSubtags(languageCode: 'ru'),
      Locale.fromSubtags(languageCode: 'en'),
      Locale.fromSubtags(languageCode: 'uz'),
    ];
  }

  @override
  bool isSupported(Locale locale) => _isSupported(locale);
  @override
  Future<GeneratedLocalization> load(Locale locale) => GeneratedLocalization.load(locale);
  @override
  bool shouldReload(AppLocalizationDelegate old) => false;

  bool _isSupported(Locale locale) {
    for (var supportedLocale in supportedLocales) {
      if (supportedLocale.languageCode == locale.languageCode) {
        return true;
      }
    }
    return false;
  }
}
