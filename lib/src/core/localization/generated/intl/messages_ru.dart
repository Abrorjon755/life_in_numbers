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

  static String m0(years, months) => "${years} г · ${months} мес · с дня рождения";

  static String m1(count) => "${Intl.plural(count, one: '1', other: '${count}')}";

  static String m2(title) => "${title} (скоро)";

  static String m3(error) => "Страница не найдена: ${error}";

  static String m4(date) => "${date} · Откройте профиль касанием";

  static String m5(percent) => "${percent}% от условной дуги 80 лет";

  static String m6(name) => "От ${name}";

  static String m7(date) => "Друзья с ${date}";

  static String m8(count) => "Запросы · ${count}";

  static String m9(count) => "Ваши друзья (${count})";

  static String m10(weekNumber, year) => "Неделя ${weekNumber} · ${year}";

  static String m11(count) => "${Intl.plural(count, one: '1 веха', other: '${count} вех')}";

  static String m12(count) => "${Intl.plural(count, one: '1 год', other: '${count} лет')}";

  static String m13(title) => "Это нельзя отменить. Веха «${title}» будет удалена навсегда.";

  static String m14(count) => "${Intl.plural(count, one: '1 момент', other: '${count} моментов')}";

  static String m15(time) => "Отправить снова через ${time}";

  static String m16(phone) => "Введите код, отправленный на ${phone}";

  static String m17(count) => "${Intl.plural(count, one: '1 связь', other: '${count} связей')}";

  static String m18(count) => "${Intl.plural(count, one: '1 друг', other: '${count} друзей')}";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "addMilestoneCancel": MessageLookupByLibrary.simpleMessage("Отмена"),
    "addMilestoneDescHint": MessageLookupByLibrary.simpleMessage("Необязательно — что произошло, где, кто участвовал"),
    "addMilestoneDescLabel": MessageLookupByLibrary.simpleMessage("Описание"),
    "addMilestoneLead": MessageLookupByLibrary.simpleMessage(
      "Зафиксируйте важный момент — потом можно править во временной шкале.",
    ),
    "addMilestonePickDateHint": MessageLookupByLibrary.simpleMessage(
      "Допустимы будущие даты (например, предстоящая веха).",
    ),
    "addMilestoneSave": MessageLookupByLibrary.simpleMessage("Сохранить"),
    "addMilestoneSectionCategory": MessageLookupByLibrary.simpleMessage("Категория"),
    "addMilestoneSectionCategoryHint": MessageLookupByLibrary.simpleMessage(
      "Подберите по смыслу — только для группировки.",
    ),
    "addMilestoneSectionDetails": MessageLookupByLibrary.simpleMessage("Подробности"),
    "addMilestoneSectionDetailsHint": MessageLookupByLibrary.simpleMessage(
      "Ясное название поможет позже вспомнить момент.",
    ),
    "addMilestoneTitle": MessageLookupByLibrary.simpleMessage("Новая веха"),
    "addMilestoneTitleError": MessageLookupByLibrary.simpleMessage("Добавьте заголовок, чтобы сохранить веху"),
    "addMilestoneTitleHint": MessageLookupByLibrary.simpleMessage("напр. Защита диплома"),
    "addMilestoneTitleLabel": MessageLookupByLibrary.simpleMessage("Заголовок"),
    "addMilestoneToday": MessageLookupByLibrary.simpleMessage("Сегодня"),
    "addMilestoneTomorrow": MessageLookupByLibrary.simpleMessage("Завтра"),
    "addMilestoneWhenTitle": MessageLookupByLibrary.simpleMessage("Когда это было?"),
    "addMilestoneYesterday": MessageLookupByLibrary.simpleMessage("Вчера"),
    "ageCounterCalendarNote": MessageLookupByLibrary.simpleMessage("(календарь)"),
    "ageCounterMonthsShort": MessageLookupByLibrary.simpleMessage("мес"),
    "ageCounterSinceBirthdayLine": m0,
    "ageCounterYearsShort": MessageLookupByLibrary.simpleMessage("г"),
    "authCreateAccountCta": MessageLookupByLibrary.simpleMessage("Создать аккаунт"),
    "authEmailHint": MessageLookupByLibrary.simpleMessage("you@example.com"),
    "authEmailLabel": MessageLookupByLibrary.simpleMessage("Email"),
    "authLoginErrorFallback": MessageLookupByLibrary.simpleMessage("Ошибка входа"),
    "authPasswordLabel": MessageLookupByLibrary.simpleMessage("Пароль"),
    "authRegisterButton": MessageLookupByLibrary.simpleMessage("Зарегистрироваться"),
    "authRegisterErrorFallback": MessageLookupByLibrary.simpleMessage("Ошибка регистрации"),
    "authRegisterSubtitle": MessageLookupByLibrary.simpleMessage("Email и пароль (минимум 6 символов)."),
    "authRegisterTitle": MessageLookupByLibrary.simpleMessage("Создать аккаунт"),
    "authSignInButton": MessageLookupByLibrary.simpleMessage("Войти"),
    "authSignInSubtitle": MessageLookupByLibrary.simpleMessage("Войдите с помощью почты и пароля."),
    "authWelcomeTitle": MessageLookupByLibrary.simpleMessage("Добро пожаловать"),
    "chatInputHint": MessageLookupByLibrary.simpleMessage("Введите сообщение…"),
    "chatListEmpty": MessageLookupByLibrary.simpleMessage("Пока нет переписок"),
    "chatListEmptyHint": MessageLookupByLibrary.simpleMessage("Напишите другу из его профиля."),
    "chatLoadingOlder": MessageLookupByLibrary.simpleMessage("Загружаются предыдущие сообщения…"),
    "chatNotFriends": MessageLookupByLibrary.simpleMessage("Вы можете общаться только с друзьями."),
    "chatSendTooltip": MessageLookupByLibrary.simpleMessage("Отправить"),
    "chatTimeJustNow": MessageLookupByLibrary.simpleMessage("Сейчас"),
    "chatTimeYesterday": MessageLookupByLibrary.simpleMessage("Вчера"),
    "chatTitle": MessageLookupByLibrary.simpleMessage("Чаты"),
    "chatUnreadBadge": m1,
    "comingSoonWithTitle": m2,
    "commonCancel": MessageLookupByLibrary.simpleMessage("Отмена"),
    "commonClose": MessageLookupByLibrary.simpleMessage("Закрыть"),
    "commonError": MessageLookupByLibrary.simpleMessage("Ошибка"),
    "commonErrorGeneric": MessageLookupByLibrary.simpleMessage("Ошибка"),
    "commonInvalidOtpRequest": MessageLookupByLibrary.simpleMessage("Неверный запрос OTP"),
    "commonLoadError": MessageLookupByLibrary.simpleMessage("Ошибка загрузки"),
    "commonLoading": MessageLookupByLibrary.simpleMessage("Загрузка"),
    "commonNo": MessageLookupByLibrary.simpleMessage("Нет"),
    "commonPageNotFound": m3,
    "commonRetry": MessageLookupByLibrary.simpleMessage("Повторить"),
    "commonSomethingWrong": MessageLookupByLibrary.simpleMessage("Что-то пошло не так"),
    "commonYes": MessageLookupByLibrary.simpleMessage("Да"),
    "dashboardFriendsSinceLine": m4,
    "dashboardLifeInNumbers": MessageLookupByLibrary.simpleMessage("Жизнь в цифрах"),
    "dashboardLifeProgressSubtitle": m5,
    "dashboardNoData": MessageLookupByLibrary.simpleMessage("Нет данных"),
    "dashboardStatBreathsApprox": MessageLookupByLibrary.simpleMessage("~ Вдохов"),
    "dashboardStatDaysLived": MessageLookupByLibrary.simpleMessage("Дней прожито"),
    "dashboardStatHeartbeatsApprox": MessageLookupByLibrary.simpleMessage("~ Сердцебиений"),
    "dashboardStatLifeProgressPercent": MessageLookupByLibrary.simpleMessage("Прогресс жизни"),
    "dashboardStatSleepYearsApprox": MessageLookupByLibrary.simpleMessage("~ Лет во сне (8 ч/день)"),
    "dashboardStatWeeksLived": MessageLookupByLibrary.simpleMessage("Недель прожито"),
    "dashboardYourLifeHeadline": MessageLookupByLibrary.simpleMessage("Ваша жизнь сейчас"),
    "editProfileBioLabel": MessageLookupByLibrary.simpleMessage("Био"),
    "editProfileDisplayNameLabel": MessageLookupByLibrary.simpleMessage("Отображаемое имя"),
    "editProfileSave": MessageLookupByLibrary.simpleMessage("Сохранить"),
    "friendDashboardTitle": MessageLookupByLibrary.simpleMessage("Дашборд"),
    "friendMilestonesPrivate": MessageLookupByLibrary.simpleMessage("У этого друга закрыты вехи."),
    "friendMilestonesSubtitle": MessageLookupByLibrary.simpleMessage("Вехи друга по годам."),
    "friendMilestonesTitle": MessageLookupByLibrary.simpleMessage("Вехи"),
    "friendNoMilestonesYet": MessageLookupByLibrary.simpleMessage("Пока нет вех."),
    "friendRequestFrom": m6,
    "friendRequestStubTitle": MessageLookupByLibrary.simpleMessage("Запрос в друзья"),
    "friendRequestWantsConnect": MessageLookupByLibrary.simpleMessage("Хочет подключиться"),
    "friendTheirLifeHero": MessageLookupByLibrary.simpleMessage("Их жизнь сейчас"),
    "friendsAccept": MessageLookupByLibrary.simpleMessage("Принять"),
    "friendsCaughtUpBody": MessageLookupByLibrary.simpleMessage("Входящие запросы в друзья появятся здесь."),
    "friendsCaughtUpTitle": MessageLookupByLibrary.simpleMessage("Вы в курсе всех событий"),
    "friendsCouldNotLoad": MessageLookupByLibrary.simpleMessage("Не удалось загрузить друзей"),
    "friendsDecline": MessageLookupByLibrary.simpleMessage("Отклонить"),
    "friendsFindPeopleCta": MessageLookupByLibrary.simpleMessage("Найти людей"),
    "friendsFindPeopleTooltip": MessageLookupByLibrary.simpleMessage("Найти людей"),
    "friendsNoFriendsBody": MessageLookupByLibrary.simpleMessage(
      "Отправляйте запросы из профилей или находите людей ниже.",
    ),
    "friendsNoFriendsYetTitle": MessageLookupByLibrary.simpleMessage("Пока нет друзей"),
    "friendsOpenChatTooltip": MessageLookupByLibrary.simpleMessage("Чат"),
    "friendsSinceLine": m7,
    "friendsTabRequests": MessageLookupByLibrary.simpleMessage("Запросы"),
    "friendsTabRequestsWithCount": m8,
    "friendsTabYourFriendsCount": m9,
    "friendsTitle": MessageLookupByLibrary.simpleMessage("Друзья"),
    "homeAllButton": MessageLookupByLibrary.simpleMessage("Все"),
    "homeAllClasses": MessageLookupByLibrary.simpleMessage("Все классы"),
    "homeAllLessons": MessageLookupByLibrary.simpleMessage("Все уроки"),
    "homeLessonStatusCompleted": MessageLookupByLibrary.simpleMessage("Завершен"),
    "homeLessonStatusNow": MessageLookupByLibrary.simpleMessage("Сейчас"),
    "homeLessonStatusUpcoming": MessageLookupByLibrary.simpleMessage("Скоро"),
    "homeLoadError": MessageLookupByLibrary.simpleMessage("Ошибка загрузки"),
    "homeMyClassesSectionTitle": MessageLookupByLibrary.simpleMessage("Мои классы"),
    "homeNotifications": MessageLookupByLibrary.simpleMessage("Уведомления"),
    "homeRetryButton": MessageLookupByLibrary.simpleMessage("Повторить"),
    "homeTitle": MessageLookupByLibrary.simpleMessage("Главная"),
    "homeTodayLessonsSectionTitle": MessageLookupByLibrary.simpleMessage("Уроки сегодня"),
    "journalTitle": MessageLookupByLibrary.simpleMessage("Журнал"),
    "lifeCalendarBirthDateMissing": MessageLookupByLibrary.simpleMessage("Не указана дата рождения"),
    "lifeCalendarIntro": MessageLookupByLibrary.simpleMessage(
      "Каждый квадрат — неделя вашей жизни. Листайте годы и нажимите на неделю, чтобы отметить настроение.",
    ),
    "lifeCalendarMoodEmptyChip": MessageLookupByLibrary.simpleMessage("Пусто"),
    "lifeCalendarMoodHappy": MessageLookupByLibrary.simpleMessage("Радость"),
    "lifeCalendarMoodHard": MessageLookupByLibrary.simpleMessage("Тяжело"),
    "lifeCalendarMoodLegend": MessageLookupByLibrary.simpleMessage("Легенда настроений"),
    "lifeCalendarMoodProductive": MessageLookupByLibrary.simpleMessage("Продуктивно"),
    "lifeCalendarMoodTravel": MessageLookupByLibrary.simpleMessage("Путешествие"),
    "lifeCalendarMoodUntagged": MessageLookupByLibrary.simpleMessage("Без метки"),
    "lifeCalendarSaveWeek": MessageLookupByLibrary.simpleMessage("Сохранить неделю"),
    "lifeCalendarTitle": MessageLookupByLibrary.simpleMessage("Календарь жизни"),
    "lifeCalendarWeekFeelPrompt": MessageLookupByLibrary.simpleMessage("Как прошла эта неделя?"),
    "lifeCalendarWeekHeader": m10,
    "lifeCalendarWeekNoteOptional": MessageLookupByLibrary.simpleMessage("Заметка (необязательно)"),
    "lifeMetricsUnavailable": MessageLookupByLibrary.simpleMessage("Метрики жизни для этого профиля недоступны."),
    "loginAgreementMiddle": MessageLookupByLibrary.simpleMessage(" и "),
    "loginAgreementPrefix": MessageLookupByLibrary.simpleMessage("Продолжая, вы соглашаетесь с "),
    "loginAgreementPrivacyPolicy": MessageLookupByLibrary.simpleMessage("Политикой конфиденциальности"),
    "loginAgreementSuffix": MessageLookupByLibrary.simpleMessage("."),
    "loginAgreementTerms": MessageLookupByLibrary.simpleMessage("Условиями использования"),
    "loginContinueButton": MessageLookupByLibrary.simpleMessage("Продолжить"),
    "loginLanguageEnglish": MessageLookupByLibrary.simpleMessage("English"),
    "loginLanguageRussian": MessageLookupByLibrary.simpleMessage("Русский"),
    "loginLanguageSheetSelectButton": MessageLookupByLibrary.simpleMessage("Выбрать"),
    "loginLanguageSheetTitle": MessageLookupByLibrary.simpleMessage("Выберите язык"),
    "loginLanguageUzbek": MessageLookupByLibrary.simpleMessage("O‘zbekcha"),
    "loginPhoneHint": MessageLookupByLibrary.simpleMessage("99 123 45 67"),
    "loginPhoneLabel": MessageLookupByLibrary.simpleMessage("Номер телефона"),
    "loginPhoneNotFoundError": MessageLookupByLibrary.simpleMessage("Номер телефона не найден"),
    "loginPhonePrefix": MessageLookupByLibrary.simpleMessage("+998"),
    "loginRegistrationSubtitle": MessageLookupByLibrary.simpleMessage("Введите номер телефона, чтобы продолжить"),
    "loginRegistrationTitle": MessageLookupByLibrary.simpleMessage("Вход"),
    "mainNavChats": MessageLookupByLibrary.simpleMessage("Чаты"),
    "mainNavHome": MessageLookupByLibrary.simpleMessage("Главная"),
    "mainNavJournal": MessageLookupByLibrary.simpleMessage("Журнал"),
    "mainNavProfile": MessageLookupByLibrary.simpleMessage("Профиль"),
    "milestoneCategoryCareer": MessageLookupByLibrary.simpleMessage("Карьера"),
    "milestoneCategoryEducation": MessageLookupByLibrary.simpleMessage("Образование"),
    "milestoneCategoryHealth": MessageLookupByLibrary.simpleMessage("Здоровье"),
    "milestoneCategoryOther": MessageLookupByLibrary.simpleMessage("Другое"),
    "milestoneCategoryPersonal": MessageLookupByLibrary.simpleMessage("Личное"),
    "milestoneCategoryRelationship": MessageLookupByLibrary.simpleMessage("Отношения"),
    "milestoneCategoryTravel": MessageLookupByLibrary.simpleMessage("Путешествия"),
    "milestoneSummaryMilestonesPart": m11,
    "milestoneSummarySeparator": MessageLookupByLibrary.simpleMessage(" · "),
    "milestoneSummaryYearsPart": m12,
    "milestonesEmptyBodyHint": MessageLookupByLibrary.simpleMessage(
      "Фиксируйте успехи и поворотные моменты — так складывается ваша история.",
    ),
    "milestonesEmptyPrimary": MessageLookupByLibrary.simpleMessage("Добавить веху"),
    "milestonesEmptyTitle": MessageLookupByLibrary.simpleMessage("Пока пусто"),
    "milestonesFabAdd": MessageLookupByLibrary.simpleMessage("Добавить"),
    "milestonesLoadFailedTitle": MessageLookupByLibrary.simpleMessage("Не удалось загрузить вехи"),
    "milestonesRemoveBody": m13,
    "milestonesRemoveConfirm": MessageLookupByLibrary.simpleMessage("Удалить"),
    "milestonesRemoveTitle": MessageLookupByLibrary.simpleMessage("Удалить веху?"),
    "milestonesTimelineSubtitle": MessageLookupByLibrary.simpleMessage("Ваш путь по годам."),
    "milestonesTimelineTitle": MessageLookupByLibrary.simpleMessage("Вехи"),
    "milestonesYearMomentsLine": m14,
    "onboardingBack": MessageLookupByLibrary.simpleMessage("Назад"),
    "onboardingBioHint": MessageLookupByLibrary.simpleMessage("Несколько слов о вас"),
    "onboardingBioLabel": MessageLookupByLibrary.simpleMessage("О себе (необязательно)"),
    "onboardingContinue": MessageLookupByLibrary.simpleMessage("Далее"),
    "onboardingDisplayNameHint": MessageLookupByLibrary.simpleMessage("Алекс"),
    "onboardingDisplayNameLabel": MessageLookupByLibrary.simpleMessage("Отображаемое имя"),
    "onboardingErrorDisplayNameEmpty": MessageLookupByLibrary.simpleMessage("Укажите отображаемое имя"),
    "onboardingErrorNotSignedIn": MessageLookupByLibrary.simpleMessage("Вы не авторизованы"),
    "onboardingErrorUsernameChars": MessageLookupByLibrary.simpleMessage("Только буквы, цифры и подчёркивание"),
    "onboardingErrorUsernameMinLength": MessageLookupByLibrary.simpleMessage("Минимум 3 символа в имени пользователя"),
    "onboardingErrorUsernameTaken": MessageLookupByLibrary.simpleMessage("Это имя пользователя занято"),
    "onboardingHeroStep0": MessageLookupByLibrary.simpleMessage("Life in Numbers"),
    "onboardingHeroStep1": MessageLookupByLibrary.simpleMessage("Ваш профиль"),
    "onboardingStart": MessageLookupByLibrary.simpleMessage("Начать"),
    "onboardingSubtitleStep0": MessageLookupByLibrary.simpleMessage(
      "Когда вы родились? Мы покажем вашу жизнь наглядно.",
    ),
    "onboardingSubtitleStep1": MessageLookupByLibrary.simpleMessage("Уникальный никнейм и как вас видят другие."),
    "onboardingUsernameHint": MessageLookupByLibrary.simpleMessage("your_name"),
    "onboardingUsernameLabel": MessageLookupByLibrary.simpleMessage("Имя пользователя"),
    "otherUserAddFriend": MessageLookupByLibrary.simpleMessage("Добавить в друзья"),
    "otherUserFriendRequestSent": MessageLookupByLibrary.simpleMessage("Запрос отправлен"),
    "otherUserMemberFallback": MessageLookupByLibrary.simpleMessage("Участник"),
    "otherUserOpenChatTooltip": MessageLookupByLibrary.simpleMessage("Написать"),
    "otherUserProfileTitle": MessageLookupByLibrary.simpleMessage("Профиль"),
    "otpConfirmButton": MessageLookupByLibrary.simpleMessage("Подтвердить"),
    "otpGenericError": MessageLookupByLibrary.simpleMessage("Что-то пошло не так. Попробуйте снова."),
    "otpResendSms": MessageLookupByLibrary.simpleMessage("Отправить снова"),
    "otpResendSmsIn": m15,
    "otpSmsResent": MessageLookupByLibrary.simpleMessage("SMS-код отправлен повторно"),
    "otpSubtitle": m16,
    "otpTitle": MessageLookupByLibrary.simpleMessage("Подтверждение"),
    "privacyToggleHabitsFriends": MessageLookupByLibrary.simpleMessage("Показывать друзьям привычки"),
    "privacyToggleMilestonesFriends": MessageLookupByLibrary.simpleMessage("Показывать друзьям вехи"),
    "privacyToggleStatsFriends": MessageLookupByLibrary.simpleMessage("Показывать друзьям статистику жизни"),
    "profileAppearanceHint": MessageLookupByLibrary.simpleMessage("Тема и язык меняются сразу во всём приложении."),
    "profileAvatarSheetCamera": MessageLookupByLibrary.simpleMessage("Сделать снимок"),
    "profileAvatarSheetDeletePhoto": MessageLookupByLibrary.simpleMessage("Удалить фото"),
    "profileAvatarSheetGallery": MessageLookupByLibrary.simpleMessage("Загрузить из галереи"),
    "profileAvatarSheetSetPhoto": MessageLookupByLibrary.simpleMessage("Установить фото"),
    "profileAvatarSheetTitle": MessageLookupByLibrary.simpleMessage("Аватар"),
    "profileBirthDateLabel": MessageLookupByLibrary.simpleMessage("Дата рождения"),
    "profileBirthDateNotSet": MessageLookupByLibrary.simpleMessage("Не указана"),
    "profileBirthDateSubtitle": MessageLookupByLibrary.simpleMessage("Для расчётов статистики жизни"),
    "profileFriendsConnections": m17,
    "profileFriendsCountBadge": m18,
    "profileFriendsSubtitleEmpty": MessageLookupByLibrary.simpleMessage("Подключайтесь к знакомым"),
    "profileFriendsTitle": MessageLookupByLibrary.simpleMessage("Друзья"),
    "profileLanguageLabel": MessageLookupByLibrary.simpleMessage("Язык"),
    "profileLanguageSheetHint": MessageLookupByLibrary.simpleMessage(
      "Потяните селектор вверх, чтобы расширить окно. Нажмите язык — он применится сразу.",
    ),
    "profileLanguageSubtitleEn": MessageLookupByLibrary.simpleMessage("Интерфейс на английском"),
    "profileLanguageSubtitleRu": MessageLookupByLibrary.simpleMessage("Интерфейс на русском"),
    "profileLanguageSubtitleUz": MessageLookupByLibrary.simpleMessage("Интерфейс на узбекском"),
    "profileLanguageUpdated": MessageLookupByLibrary.simpleMessage("Язык обновлён"),
    "profileLoadErrorSubtitle": MessageLookupByLibrary.simpleMessage("Потяните для обновления или повторите попытку."),
    "profileLoadErrorTitle": MessageLookupByLibrary.simpleMessage("Не удалось загрузить профиль"),
    "profileLogoutConfirmTitle": MessageLookupByLibrary.simpleMessage("Вы точно хотите выйти с аккаунта?"),
    "profileMenuLogout": MessageLookupByLibrary.simpleMessage("Выход"),
    "profileMenuSettings": MessageLookupByLibrary.simpleMessage("Настройки"),
    "profileMenuSupport": MessageLookupByLibrary.simpleMessage("Поддержка"),
    "profileMenuTerms": MessageLookupByLibrary.simpleMessage("Правила использования"),
    "profileNavEditSubtitle": MessageLookupByLibrary.simpleMessage("Имя, био и фото"),
    "profileNavEditTitle": MessageLookupByLibrary.simpleMessage("Редактировать профиль"),
    "profileNavPrivacySubtitle": MessageLookupByLibrary.simpleMessage("Кто видит вашу активность"),
    "profileNavPrivacyTitle": MessageLookupByLibrary.simpleMessage("Конфиденциальность"),
    "profilePersonalDataAddressLabel": MessageLookupByLibrary.simpleMessage("Адрес"),
    "profilePersonalDataDobLabel": MessageLookupByLibrary.simpleMessage("Дата рождения"),
    "profilePersonalDataGenderLabel": MessageLookupByLibrary.simpleMessage("Пол"),
    "profilePersonalDataIdLabel": MessageLookupByLibrary.simpleMessage("ID"),
    "profilePersonalDataPassportLabel": MessageLookupByLibrary.simpleMessage("Серия и номер паспорта"),
    "profilePersonalDataPhoneLabel": MessageLookupByLibrary.simpleMessage("Телефон номер для связи"),
    "profilePersonalDataTitle": MessageLookupByLibrary.simpleMessage("Личные данные"),
    "profilePrivacyTitle": MessageLookupByLibrary.simpleMessage("Конфиденциальность"),
    "profileSectionAccount": MessageLookupByLibrary.simpleMessage("Аккаунт"),
    "profileSectionAppearance": MessageLookupByLibrary.simpleMessage("Оформление"),
    "profileSectionSocial": MessageLookupByLibrary.simpleMessage("Соцсеть"),
    "profileSessionLabel": MessageLookupByLibrary.simpleMessage("Сессия"),
    "profileSupportTelegram": MessageLookupByLibrary.simpleMessage("Написать через Telegram"),
    "profileThemeLabel": MessageLookupByLibrary.simpleMessage("Тема"),
    "profileThemeModeSubtitleDark": MessageLookupByLibrary.simpleMessage("Тёмный интерфейс, удобно ночью"),
    "profileThemeModeSubtitleLight": MessageLookupByLibrary.simpleMessage("Светлый интерфейс в любое время"),
    "profileThemeModeSubtitleSystem": MessageLookupByLibrary.simpleMessage("Как в настройках устройства"),
    "profileTitle": MessageLookupByLibrary.simpleMessage("Профиль"),
    "searchScreenHint": MessageLookupByLibrary.simpleMessage("Поиск по имени"),
    "searchScreenTitleFallback": MessageLookupByLibrary.simpleMessage("Поиск"),
    "settingsLanguageTitle": MessageLookupByLibrary.simpleMessage("Язык"),
    "shellNavCalendar": MessageLookupByLibrary.simpleMessage("Календарь"),
    "shellNavChats": MessageLookupByLibrary.simpleMessage("Чаты"),
    "shellNavDashboard": MessageLookupByLibrary.simpleMessage("Дашборд"),
    "shellNavMilestones": MessageLookupByLibrary.simpleMessage("Вехи"),
    "shellNavProfile": MessageLookupByLibrary.simpleMessage("Профиль"),
    "themeModeDark": MessageLookupByLibrary.simpleMessage("Тёмная"),
    "themeModeLight": MessageLookupByLibrary.simpleMessage("Светлая"),
    "themeModeSystem": MessageLookupByLibrary.simpleMessage("Системная"),
    "userNotFound": MessageLookupByLibrary.simpleMessage("Пользователь не найден"),
  };
}
