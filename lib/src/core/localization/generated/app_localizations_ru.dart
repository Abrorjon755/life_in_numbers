// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get loginLanguageSheetTitle => 'Выберите язык';

  @override
  String get loginLanguageSheetSelectButton => 'Выбрать';

  @override
  String get loginLanguageRussian => 'Русский';

  @override
  String get loginLanguageUzbek => 'O‘zbekcha';

  @override
  String get loginLanguageEnglish => 'English';

  @override
  String get loginPhoneNotFoundError => 'Номер телефона не найден';

  @override
  String get loginRegistrationTitle => 'Вход';

  @override
  String get loginRegistrationSubtitle => 'Введите номер телефона, чтобы продолжить';

  @override
  String get loginPhoneLabel => 'Номер телефона';

  @override
  String get loginPhoneHint => '99 123 45 67';

  @override
  String get loginPhonePrefix => '+998';

  @override
  String get loginContinueButton => 'Продолжить';

  @override
  String get loginAgreementPrefix => 'Продолжая, вы соглашаетесь с ';

  @override
  String get loginAgreementTerms => 'Условиями использования';

  @override
  String get loginAgreementMiddle => ' и ';

  @override
  String get loginAgreementPrivacyPolicy => 'Политикой конфиденциальности';

  @override
  String get loginAgreementSuffix => '.';

  @override
  String get otpGenericError => 'Что-то пошло не так. Попробуйте снова.';

  @override
  String get otpSmsResent => 'SMS-код отправлен повторно';

  @override
  String get otpTitle => 'Подтверждение';

  @override
  String otpSubtitle(Object phone) {
    return 'Введите код, отправленный на $phone';
  }

  @override
  String get otpResendSms => 'Отправить снова';

  @override
  String otpResendSmsIn(Object time) {
    return 'Отправить снова через $time';
  }

  @override
  String get otpConfirmButton => 'Подтвердить';

  @override
  String get homeTitle => 'Главная';

  @override
  String get homeMyClassesSectionTitle => 'Мои классы';

  @override
  String get homeTodayLessonsSectionTitle => 'Уроки сегодня';

  @override
  String get homeAllButton => 'Все';

  @override
  String get homeLoadError => 'Ошибка загрузки';

  @override
  String get homeRetryButton => 'Повторить';

  @override
  String get homeNotifications => 'Уведомления';

  @override
  String get homeAllClasses => 'Все классы';

  @override
  String get homeAllLessons => 'Все уроки';

  @override
  String get homeLessonStatusCompleted => 'Завершен';

  @override
  String get homeLessonStatusNow => 'Сейчас';

  @override
  String get homeLessonStatusUpcoming => 'Скоро';

  @override
  String get commonLoading => 'Загрузка';

  @override
  String get commonError => 'Ошибка';

  @override
  String get commonLoadError => 'Ошибка загрузки';

  @override
  String get commonRetry => 'Повторить';

  @override
  String commonPageNotFound(Object error) {
    return 'Страница не найдена: $error';
  }

  @override
  String get commonInvalidOtpRequest => 'Неверный запрос OTP';

  @override
  String comingSoonWithTitle(Object title) {
    return '$title (скоро)';
  }

  @override
  String get mainNavHome => 'Главная';

  @override
  String get mainNavJournal => 'Журнал';

  @override
  String get mainNavChats => 'Чаты';

  @override
  String get mainNavProfile => 'Профиль';

  @override
  String get journalTitle => 'Журнал';

  @override
  String get chatTitle => 'Чаты';

  @override
  String get chatListEmpty => 'Пока нет переписок';

  @override
  String get chatListEmptyHint => 'Напишите другу из его профиля.';

  @override
  String get chatInputHint => 'Введите сообщение…';

  @override
  String get chatSendTooltip => 'Отправить';

  @override
  String get chatNotFriends => 'Вы можете общаться только с друзьями.';

  @override
  String chatUnreadBadge(num count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count', one: '1');
    return '$_temp0';
  }

  @override
  String get chatLoadingOlder => 'Загружаются предыдущие сообщения…';

  @override
  String get chatTimeJustNow => 'Сейчас';

  @override
  String get chatTimeYesterday => 'Вчера';

  @override
  String get otherUserOpenChatTooltip => 'Написать';

  @override
  String get friendsOpenChatTooltip => 'Чат';

  @override
  String get profileTitle => 'Профиль';

  @override
  String get profileMenuSettings => 'Настройки';

  @override
  String get profileMenuTerms => 'Правила использования';

  @override
  String get profileMenuSupport => 'Поддержка';

  @override
  String get profileSupportTelegram => 'Написать через Telegram';

  @override
  String get profileMenuLogout => 'Выход';

  @override
  String get profileLogoutConfirmTitle => 'Вы точно хотите выйти с аккаунта?';

  @override
  String get profilePersonalDataTitle => 'Личные данные';

  @override
  String get profilePersonalDataIdLabel => 'ID';

  @override
  String get profilePersonalDataDobLabel => 'Дата рождения';

  @override
  String get profilePersonalDataGenderLabel => 'Пол';

  @override
  String get profilePersonalDataPhoneLabel => 'Телефон номер для связи';

  @override
  String get profilePersonalDataAddressLabel => 'Адрес';

  @override
  String get profilePersonalDataPassportLabel => 'Серия и номер паспорта';

  @override
  String get profileAvatarSheetTitle => 'Аватар';

  @override
  String get profileAvatarSheetGallery => 'Загрузить из галереи';

  @override
  String get profileAvatarSheetCamera => 'Сделать снимок';

  @override
  String get profileAvatarSheetSetPhoto => 'Установить фото';

  @override
  String get profileAvatarSheetDeletePhoto => 'Удалить фото';

  @override
  String get settingsLanguageTitle => 'Язык';

  @override
  String get commonNo => 'Нет';

  @override
  String get commonYes => 'Да';

  @override
  String get commonCancel => 'Отмена';

  @override
  String get commonClose => 'Закрыть';

  @override
  String get commonErrorGeneric => 'Ошибка';

  @override
  String get commonSomethingWrong => 'Что-то пошло не так';

  @override
  String get shellNavDashboard => 'Дашборд';

  @override
  String get shellNavCalendar => 'Календарь';

  @override
  String get shellNavMilestones => 'Вехи';

  @override
  String get shellNavChats => 'Чаты';

  @override
  String get shellNavProfile => 'Профиль';

  @override
  String get profileSectionSocial => 'Соцсеть';

  @override
  String get profileSectionAccount => 'Аккаунт';

  @override
  String get profileSectionAppearance => 'Оформление';

  @override
  String get profileFriendsTitle => 'Друзья';

  @override
  String get profileFriendsSubtitleEmpty => 'Подключайтесь к знакомым';

  @override
  String profileFriendsConnections(num count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count связей', one: '1 связь');
    return '$_temp0';
  }

  @override
  String get profileNavEditTitle => 'Редактировать профиль';

  @override
  String get profileNavEditSubtitle => 'Имя, био и фото';

  @override
  String get profileNavPrivacyTitle => 'Конфиденциальность';

  @override
  String get profileNavPrivacySubtitle => 'Кто видит вашу активность';

  @override
  String get profileThemeLabel => 'Тема';

  @override
  String get themeModeSystem => 'Системная';

  @override
  String get themeModeLight => 'Светлая';

  @override
  String get themeModeDark => 'Тёмная';

  @override
  String get profileAppearanceHint => 'Тема и язык меняются сразу во всём приложении.';

  @override
  String get profileThemeModeSubtitleSystem => 'Как в настройках устройства';

  @override
  String get profileThemeModeSubtitleLight => 'Светлый интерфейс в любое время';

  @override
  String get profileThemeModeSubtitleDark => 'Тёмный интерфейс, удобно ночью';

  @override
  String get profileLanguageLabel => 'Язык';

  @override
  String get profileLanguageSheetHint =>
      'Потяните селектор вверх, чтобы расширить окно. Нажмите язык — он применится сразу.';

  @override
  String get profileLanguageSubtitleEn => 'Интерфейс на английском';

  @override
  String get profileLanguageSubtitleRu => 'Интерфейс на русском';

  @override
  String get profileLanguageSubtitleUz => 'Интерфейс на узбекском';

  @override
  String get profileLanguageUpdated => 'Язык обновлён';

  @override
  String get profileSessionLabel => 'Сессия';

  @override
  String get profileLoadErrorTitle => 'Не удалось загрузить профиль';

  @override
  String get profileLoadErrorSubtitle => 'Потяните для обновления или повторите попытку.';

  @override
  String get profileBirthDateLabel => 'Дата рождения';

  @override
  String get profileBirthDateSubtitle => 'Для расчётов статистики жизни';

  @override
  String get profileBirthDateNotSet => 'Не указана';

  @override
  String profileFriendsCountBadge(num count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count друзей', one: '1 друг');
    return '$_temp0';
  }

  @override
  String get milestonesTimelineTitle => 'Вехи';

  @override
  String get milestonesTimelineSubtitle => 'Ваш путь по годам.';

  @override
  String get milestonesEmptyBodyHint => 'Фиксируйте успехи и поворотные моменты — так складывается ваша история.';

  @override
  String get milestonesEmptyTitle => 'Пока пусто';

  @override
  String get milestonesFabAdd => 'Добавить';

  @override
  String get milestonesEmptyPrimary => 'Добавить веху';

  @override
  String milestoneSummaryMilestonesPart(num count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count вех', one: '1 веха');
    return '$_temp0';
  }

  @override
  String milestoneSummaryYearsPart(num count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count лет', one: '1 год');
    return '$_temp0';
  }

  @override
  String get milestoneSummarySeparator => ' · ';

  @override
  String milestonesYearMomentsLine(num count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count моментов', one: '1 момент');
    return '$_temp0';
  }

  @override
  String get milestonesRemoveTitle => 'Удалить веху?';

  @override
  String milestonesRemoveBody(Object title) {
    return 'Это нельзя отменить. Веха «$title» будет удалена навсегда.';
  }

  @override
  String get milestonesRemoveConfirm => 'Удалить';

  @override
  String get milestonesLoadFailedTitle => 'Не удалось загрузить вехи';

  @override
  String get friendsTitle => 'Друзья';

  @override
  String get friendsFindPeopleTooltip => 'Найти людей';

  @override
  String get friendsTabRequests => 'Запросы';

  @override
  String friendsTabRequestsWithCount(num count) {
    return 'Запросы · $count';
  }

  @override
  String friendsTabYourFriendsCount(num count) {
    return 'Ваши друзья ($count)';
  }

  @override
  String get friendsCaughtUpTitle => 'Вы в курсе всех событий';

  @override
  String get friendsCaughtUpBody => 'Входящие запросы в друзья появятся здесь.';

  @override
  String get friendRequestStubTitle => 'Запрос в друзья';

  @override
  String get friendRequestWantsConnect => 'Хочет подключиться';

  @override
  String get friendsDecline => 'Отклонить';

  @override
  String get friendsAccept => 'Принять';

  @override
  String get friendsNoFriendsYetTitle => 'Пока нет друзей';

  @override
  String get friendsNoFriendsBody => 'Отправляйте запросы из профилей или находите людей ниже.';

  @override
  String get friendsFindPeopleCta => 'Найти людей';

  @override
  String get friendsCouldNotLoad => 'Не удалось загрузить друзей';

  @override
  String friendsSinceLine(Object date) {
    return 'Друзья с $date';
  }

  @override
  String get dashboardLifeInNumbers => 'Жизнь в цифрах';

  @override
  String get dashboardYourLifeHeadline => 'Ваша жизнь сейчас';

  @override
  String dashboardFriendsSinceLine(Object date) {
    return '$date · Откройте профиль касанием';
  }

  @override
  String get addMilestoneTitle => 'Новая веха';

  @override
  String get addMilestoneLead => 'Зафиксируйте важный момент — потом можно править во временной шкале.';

  @override
  String get addMilestoneSectionDetails => 'Подробности';

  @override
  String get addMilestoneSectionDetailsHint => 'Ясное название поможет позже вспомнить момент.';

  @override
  String get addMilestoneTitleLabel => 'Заголовок';

  @override
  String get addMilestoneTitleHint => 'напр. Защита диплома';

  @override
  String get addMilestoneTitleError => 'Добавьте заголовок, чтобы сохранить веху';

  @override
  String get addMilestoneDescLabel => 'Описание';

  @override
  String get addMilestoneDescHint => 'Необязательно — что произошло, где, кто участвовал';

  @override
  String get addMilestoneWhenTitle => 'Когда это было?';

  @override
  String get addMilestoneToday => 'Сегодня';

  @override
  String get addMilestoneYesterday => 'Вчера';

  @override
  String get addMilestoneTomorrow => 'Завтра';

  @override
  String get addMilestonePickDateHint => 'Допустимы будущие даты (например, предстоящая веха).';

  @override
  String get addMilestoneSectionCategory => 'Категория';

  @override
  String get addMilestoneSectionCategoryHint => 'Подберите по смыслу — только для группировки.';

  @override
  String get addMilestoneCancel => 'Отмена';

  @override
  String get addMilestoneSave => 'Сохранить';

  @override
  String get searchScreenHint => 'Поиск по имени';

  @override
  String get searchScreenTitleFallback => 'Поиск';

  @override
  String get otherUserProfileTitle => 'Профиль';

  @override
  String get userNotFound => 'Пользователь не найден';

  @override
  String get friendDashboardTitle => 'Дашборд';

  @override
  String get friendMilestonesTitle => 'Вехи';

  @override
  String get friendMilestonesPrivate => 'У этого друга закрыты вехи.';

  @override
  String get friendMilestonesSubtitle => 'Вехи друга по годам.';

  @override
  String get friendNoMilestonesYet => 'Пока нет вех.';

  @override
  String get friendTheirLifeHero => 'Их жизнь сейчас';

  @override
  String get lifeMetricsUnavailable => 'Метрики жизни для этого профиля недоступны.';

  @override
  String get editProfileSave => 'Сохранить';

  @override
  String get editProfileDisplayNameLabel => 'Отображаемое имя';

  @override
  String get editProfileBioLabel => 'Био';

  @override
  String get profilePrivacyTitle => 'Конфиденциальность';

  @override
  String get privacyToggleStatsFriends => 'Показывать друзьям статистику жизни';

  @override
  String get privacyToggleHabitsFriends => 'Показывать друзьям привычки';

  @override
  String get privacyToggleMilestonesFriends => 'Показывать друзьям вехи';

  @override
  String friendRequestFrom(Object name) {
    return 'От $name';
  }

  @override
  String get milestoneCategoryEducation => 'Образование';

  @override
  String get milestoneCategoryCareer => 'Карьера';

  @override
  String get milestoneCategoryRelationship => 'Отношения';

  @override
  String get milestoneCategoryTravel => 'Путешествия';

  @override
  String get milestoneCategoryHealth => 'Здоровье';

  @override
  String get milestoneCategoryPersonal => 'Личное';

  @override
  String get milestoneCategoryOther => 'Другое';

  @override
  String get dashboardNoData => 'Нет данных';

  @override
  String get dashboardStatDaysLived => 'Дней прожито';

  @override
  String get dashboardStatWeeksLived => 'Недель прожито';

  @override
  String get dashboardStatSleepYearsApprox => '~ Лет во сне (8 ч/день)';

  @override
  String get dashboardStatHeartbeatsApprox => '~ Сердцебиений';

  @override
  String get dashboardStatBreathsApprox => '~ Вдохов';

  @override
  String get dashboardStatLifeProgressPercent => 'Прогресс жизни';

  @override
  String dashboardLifeProgressSubtitle(Object percent) {
    return '$percent% от условной дуги 80 лет';
  }

  @override
  String get ageCounterYearsShort => 'г';

  @override
  String get ageCounterMonthsShort => 'мес';

  @override
  String get ageCounterCalendarNote => '(календарь)';

  @override
  String ageCounterSinceBirthdayLine(Object years, Object months) {
    return '$years г · $months мес · с дня рождения';
  }

  @override
  String get lifeCalendarBirthDateMissing => 'Не указана дата рождения';

  @override
  String get lifeCalendarTitle => 'Календарь жизни';

  @override
  String get lifeCalendarIntro =>
      'Каждый квадрат — неделя вашей жизни. Листайте годы и нажимите на неделю, чтобы отметить настроение.';

  @override
  String get lifeCalendarMoodLegend => 'Легенда настроений';

  @override
  String get lifeCalendarMoodProductive => 'Продуктивно';

  @override
  String get lifeCalendarMoodHappy => 'Радость';

  @override
  String get lifeCalendarMoodHard => 'Тяжело';

  @override
  String get lifeCalendarMoodTravel => 'Путешествие';

  @override
  String get lifeCalendarMoodEmptyChip => 'Пусто';

  @override
  String get lifeCalendarMoodUntagged => 'Без метки';

  @override
  String lifeCalendarWeekHeader(Object weekNumber, Object year) {
    return 'Неделя $weekNumber · $year';
  }

  @override
  String get lifeCalendarWeekFeelPrompt => 'Как прошла эта неделя?';

  @override
  String get lifeCalendarSaveWeek => 'Сохранить неделю';

  @override
  String get lifeCalendarWeekNoteOptional => 'Заметка (необязательно)';

  @override
  String get authWelcomeTitle => 'Добро пожаловать';

  @override
  String get authSignInSubtitle => 'Войдите с помощью почты и пароля.';

  @override
  String get authEmailLabel => 'Email';

  @override
  String get authPasswordLabel => 'Пароль';

  @override
  String get authSignInButton => 'Войти';

  @override
  String get authCreateAccountCta => 'Создать аккаунт';

  @override
  String get authRegisterTitle => 'Создать аккаунт';

  @override
  String get authRegisterSubtitle => 'Email и пароль (минимум 6 символов).';

  @override
  String get authRegisterButton => 'Зарегистрироваться';

  @override
  String get authEmailHint => 'you@example.com';

  @override
  String get authLoginErrorFallback => 'Ошибка входа';

  @override
  String get authRegisterErrorFallback => 'Ошибка регистрации';

  @override
  String get onboardingHeroStep0 => 'Life in Numbers';

  @override
  String get onboardingHeroStep1 => 'Ваш профиль';

  @override
  String get onboardingSubtitleStep0 => 'Когда вы родились? Мы покажем вашу жизнь наглядно.';

  @override
  String get onboardingSubtitleStep1 => 'Уникальный никнейм и как вас видят другие.';

  @override
  String get onboardingContinue => 'Далее';

  @override
  String get onboardingUsernameLabel => 'Имя пользователя';

  @override
  String get onboardingUsernameHint => 'your_name';

  @override
  String get onboardingDisplayNameLabel => 'Отображаемое имя';

  @override
  String get onboardingDisplayNameHint => 'Алекс';

  @override
  String get onboardingBioLabel => 'О себе (необязательно)';

  @override
  String get onboardingBioHint => 'Несколько слов о вас';

  @override
  String get onboardingBack => 'Назад';

  @override
  String get onboardingStart => 'Начать';

  @override
  String get onboardingErrorUsernameMinLength => 'Минимум 3 символа в имени пользователя';

  @override
  String get onboardingErrorUsernameChars => 'Только буквы, цифры и подчёркивание';

  @override
  String get onboardingErrorDisplayNameEmpty => 'Укажите отображаемое имя';

  @override
  String get onboardingErrorNotSignedIn => 'Вы не авторизованы';

  @override
  String get onboardingErrorUsernameTaken => 'Это имя пользователя занято';

  @override
  String get otherUserAddFriend => 'Добавить в друзья';

  @override
  String get otherUserFriendRequestSent => 'Запрос отправлен';

  @override
  String get otherUserMemberFallback => 'Участник';
}
