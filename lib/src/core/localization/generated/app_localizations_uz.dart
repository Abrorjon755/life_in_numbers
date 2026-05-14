// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Uzbek (`uz`).
class AppLocalizationsUz extends AppLocalizations {
  AppLocalizationsUz([String locale = 'uz']) : super(locale);

  @override
  String get loginLanguageSheetTitle => 'Tilni tanlang';

  @override
  String get loginLanguageSheetSelectButton => 'Tanlash';

  @override
  String get loginLanguageRussian => 'Русский';

  @override
  String get loginLanguageUzbek => 'O‘zbekcha';

  @override
  String get loginLanguageEnglish => 'English';

  @override
  String get loginPhoneNotFoundError => 'Telefon raqami topilmadi';

  @override
  String get loginRegistrationTitle => 'Kirish';

  @override
  String get loginRegistrationSubtitle => 'Davom etish uchun telefon raqamingizni kiriting';

  @override
  String get loginPhoneLabel => 'Telefon raqami';

  @override
  String get loginPhoneHint => '99 123 45 67';

  @override
  String get loginPhonePrefix => '+998';

  @override
  String get loginContinueButton => 'Davom etish';

  @override
  String get loginAgreementPrefix => 'Davom etish orqali siz ';

  @override
  String get loginAgreementTerms => 'Foydalanish shartlari';

  @override
  String get loginAgreementMiddle => ' va ';

  @override
  String get loginAgreementPrivacyPolicy => 'Maxfiylik siyosati';

  @override
  String get loginAgreementSuffix => ' bilan tanishganingizni tasdiqlaysiz.';

  @override
  String get otpGenericError => 'Nimadir xato ketdi. Qayta urinib ko‘ring.';

  @override
  String get otpSmsResent => 'SMS-kod qayta yuborildi';

  @override
  String get otpTitle => 'Tasdiqlash';

  @override
  String otpSubtitle(Object phone) {
    return '$phone raqamiga yuborilgan kodni kiriting';
  }

  @override
  String get otpResendSms => 'SMSni qayta yuborish';

  @override
  String otpResendSmsIn(Object time) {
    return '$time dan so‘ng qayta yuborish';
  }

  @override
  String get otpConfirmButton => 'Tasdiqlash';

  @override
  String get homeTitle => 'Bosh sahifa';

  @override
  String get homeMyClassesSectionTitle => 'Mening sinflarim';

  @override
  String get homeTodayLessonsSectionTitle => 'Bugungi darslar';

  @override
  String get homeAllButton => 'Barchasi';

  @override
  String get homeLoadError => 'Yuklashda xatolik';

  @override
  String get homeRetryButton => 'Qayta urinish';

  @override
  String get homeNotifications => 'Bildirishnomalar';

  @override
  String get homeAllClasses => 'Barcha sinflar';

  @override
  String get homeAllLessons => 'Barcha darslar';

  @override
  String get homeLessonStatusCompleted => 'Yakunlangan';

  @override
  String get homeLessonStatusNow => 'Hozir';

  @override
  String get homeLessonStatusUpcoming => 'Tez orada';

  @override
  String get commonLoading => 'Yuklanmoqda';

  @override
  String get commonError => 'Xatolik';

  @override
  String get commonLoadError => 'Yuklashda xatolik';

  @override
  String get commonRetry => 'Qayta urinish';

  @override
  String commonPageNotFound(Object error) {
    return 'Sahifa topilmadi: $error';
  }

  @override
  String get commonInvalidOtpRequest => 'OTP so‘rovi noto‘g‘ri';

  @override
  String comingSoonWithTitle(Object title) {
    return '$title (tez orada)';
  }

  @override
  String get mainNavHome => 'Bosh sahifa';

  @override
  String get mainNavJournal => 'Jurnal';

  @override
  String get mainNavChats => 'Chatlar';

  @override
  String get mainNavProfile => 'Profil';

  @override
  String get journalTitle => 'Jurnal';

  @override
  String get chatTitle => 'Chatlar';

  @override
  String get chatListEmpty => 'Hali suhbatlar yo‘q';

  @override
  String get chatListEmptyHint => 'Do‘stingizning profilidan xabar yozing.';

  @override
  String get chatInputHint => 'Xabar yozing…';

  @override
  String get chatSendTooltip => 'Yuborish';

  @override
  String get chatNotFriends => 'Suhbatlashish uchun do‘st bo‘lishingiz kerak.';

  @override
  String chatUnreadBadge(num count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count', one: '1');
    return '$_temp0';
  }

  @override
  String get chatLoadingOlder => 'Oldingi xabarlar yuklanmoqda…';

  @override
  String get chatTimeJustNow => 'Hozir';

  @override
  String get chatTimeYesterday => 'Kecha';

  @override
  String get otherUserOpenChatTooltip => 'Xabar';

  @override
  String get friendsOpenChatTooltip => 'Chat';

  @override
  String get profileTitle => 'Profil';

  @override
  String get profileMenuSettings => 'Sozlamalar';

  @override
  String get profileMenuTerms => 'Foydalanish qoidalari';

  @override
  String get profileMenuSupport => 'Yordam';

  @override
  String get profileSupportTelegram => 'Telegram orqali yozish';

  @override
  String get profileMenuLogout => 'Chiqish';

  @override
  String get profileLogoutConfirmTitle => 'Hisobdan chiqmoqchimisiz?';

  @override
  String get profilePersonalDataTitle => 'Shaxsiy ma\'lumotlar';

  @override
  String get profilePersonalDataIdLabel => 'ID';

  @override
  String get profilePersonalDataDobLabel => 'Tug\'ilgan sana';

  @override
  String get profilePersonalDataGenderLabel => 'Jinsi';

  @override
  String get profilePersonalDataPhoneLabel => 'Bog\'lanish telefoni';

  @override
  String get profilePersonalDataAddressLabel => 'Manzil';

  @override
  String get profilePersonalDataPassportLabel => 'Pasport seriya va raqami';

  @override
  String get profileAvatarSheetTitle => 'Avatar';

  @override
  String get profileAvatarSheetGallery => 'Galereyadan yuklash';

  @override
  String get profileAvatarSheetCamera => 'Rasmga olish';

  @override
  String get profileAvatarSheetSetPhoto => 'Rasmni o\'rnatish';

  @override
  String get profileAvatarSheetDeletePhoto => 'Rasmni o‘chirish';

  @override
  String get settingsLanguageTitle => 'Til';

  @override
  String get commonNo => 'Yo‘q';

  @override
  String get commonYes => 'Ha';

  @override
  String get commonCancel => 'Bekor qilish';

  @override
  String get commonClose => 'Yopish';

  @override
  String get commonErrorGeneric => 'Xatolik';

  @override
  String get commonSomethingWrong => 'Nimadir xato ketdi';

  @override
  String get shellNavDashboard => 'Boshqaruv';

  @override
  String get shellNavCalendar => 'Taqvim';

  @override
  String get shellNavMilestones => 'Boshlanishlar';

  @override
  String get shellNavChats => 'Chatlar';

  @override
  String get shellNavProfile => 'Profil';

  @override
  String get profileSectionSocial => 'Ijtimoiy';

  @override
  String get profileSectionAccount => 'Hisob';

  @override
  String get profileSectionAppearance => 'Ko‘rinish';

  @override
  String get profileFriendsTitle => 'Do‘stlar';

  @override
  String get profileFriendsSubtitleEmpty => 'Tanishlar bilan ulanish';

  @override
  String profileFriendsConnections(num count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count ulanish', one: '1 ulanish');
    return '$_temp0';
  }

  @override
  String get profileNavEditTitle => 'Profilni tahrirlash';

  @override
  String get profileNavEditSubtitle => 'Ism, bio va rasm';

  @override
  String get profileNavPrivacyTitle => 'Maxfiylik';

  @override
  String get profileNavPrivacySubtitle => 'Kim ko‘radi';

  @override
  String get profileThemeLabel => 'Mavzu';

  @override
  String get themeModeSystem => 'Tizim';

  @override
  String get themeModeLight => 'Yorug‘';

  @override
  String get themeModeDark => 'Qorong‘u';

  @override
  String get profileAppearanceHint => 'Mavzu va til butun ilovada darhol yangilanadi.';

  @override
  String get profileThemeModeSubtitleSystem => 'Telefon/y planshet sozlamalariga mos';

  @override
  String get profileThemeModeSubtitleLight => 'Har doim yorug‘ interfeys';

  @override
  String get profileThemeModeSubtitleDark => 'Kechasi qulay — qorong‘u rejim';

  @override
  String get profileLanguageLabel => 'Til';

  @override
  String get profileLanguageSheetHint =>
      'Katlamni kattalashtirish uchun tutqichni tepaga torting. Tilni bosib darhol tanlang.';

  @override
  String get profileLanguageSubtitleEn => 'Ingliz interfeysi';

  @override
  String get profileLanguageSubtitleRu => 'Rus interfeysi';

  @override
  String get profileLanguageSubtitleUz => 'O‘zbek interfeysi';

  @override
  String get profileLanguageUpdated => 'Til yangilandi';

  @override
  String get profileSessionLabel => 'Sessiya';

  @override
  String get profileLoadErrorTitle => 'Profil yuklanmadi';

  @override
  String get profileLoadErrorSubtitle => 'Yangilang yoki qayta urinib ko‘ring.';

  @override
  String get profileBirthDateLabel => 'Tug‘ilgan sana';

  @override
  String get profileBirthDateSubtitle => 'Hayot statistikasi uchun';

  @override
  String get profileBirthDateNotSet => 'Kiritilmagan';

  @override
  String profileFriendsCountBadge(num count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count do‘st', one: '1 do‘st');
    return '$_temp0';
  }

  @override
  String get milestonesTimelineTitle => 'Boshlanishlar';

  @override
  String get milestonesTimelineSubtitle => 'Yo‘lingiz — yildan-yilga.';

  @override
  String get milestonesEmptyBodyHint => 'Yutuqlar va burilishlarni yozib boring — tarix shakllanadi.';

  @override
  String get milestonesEmptyTitle => 'Hozircha bo‘sh';

  @override
  String get milestonesFabAdd => 'Qo‘shish';

  @override
  String get milestonesEmptyPrimary => 'Boshlanish qo‘shish';

  @override
  String milestoneSummaryMilestonesPart(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count boshlanish',
      one: '1 qaror nuqtasi',
    );
    return '$_temp0';
  }

  @override
  String milestoneSummaryYearsPart(num count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count yil', one: '1 yil');
    return '$_temp0';
  }

  @override
  String get milestoneSummarySeparator => ' · ';

  @override
  String milestonesYearMomentsLine(num count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count lahza', one: '1 lahza');
    return '$_temp0';
  }

  @override
  String get milestonesRemoveTitle => 'Boshlanishni o‘chirasizmi?';

  @override
  String milestonesRemoveBody(Object title) {
    return 'Bekor bo‘lmaydi. «$title» qayta tiklanmaydi.';
  }

  @override
  String get milestonesRemoveConfirm => 'O‘chirish';

  @override
  String get milestonesLoadFailedTitle => 'Boshlanishlar yuklanmadi';

  @override
  String get friendsTitle => 'Do‘stlar';

  @override
  String get friendsFindPeopleTooltip => 'Insonlarni topish';

  @override
  String get friendsTabRequests => 'So‘rovlar';

  @override
  String friendsTabRequestsWithCount(num count) {
    return 'So‘rovlar · $count';
  }

  @override
  String friendsTabYourFriendsCount(num count) {
    return 'Sizning do‘stlaringiz ($count)';
  }

  @override
  String get friendsCaughtUpTitle => 'Hammasi yangilangan';

  @override
  String get friendsCaughtUpBody => 'Kelgan do‘stlik so‘rovlari bu yerda.';

  @override
  String get friendRequestStubTitle => 'Do‘stlik so‘rovi';

  @override
  String get friendRequestWantsConnect => 'Ulanmoqchi';

  @override
  String get friendsDecline => 'Rad etish';

  @override
  String get friendsAccept => 'Qabul qilish';

  @override
  String get friendsNoFriendsYetTitle => 'Hozircha do‘stlar yo‘q';

  @override
  String get friendsNoFriendsBody => 'Profillardan jo‘nat yoki odamlarni izla.';

  @override
  String get friendsFindPeopleCta => 'Insonlarni topish';

  @override
  String get friendsCouldNotLoad => 'Do‘stlar ro‘yxati yuklanmadi';

  @override
  String friendsSinceLine(Object date) {
    return 'Do‘stlar $date dan';
  }

  @override
  String get dashboardLifeInNumbers => 'Hayot raqamlarda';

  @override
  String get dashboardYourLifeHeadline => 'Hayotingiz, hozir';

  @override
  String dashboardFriendsSinceLine(Object date) {
    return '$date · Bosib profilingizni oching';
  }

  @override
  String get addMilestoneTitle => 'Yangi boshlanish';

  @override
  String get addMilestoneLead => 'Muhim lahzani yozib oling — keyin tarixda tahrirlaysiz.';

  @override
  String get addMilestoneSectionDetails => 'Tafsilotlar';

  @override
  String get addMilestoneSectionDetailsHint => 'Aniq sarlavha yordam beradi.';

  @override
  String get addMilestoneTitleLabel => 'Sarlavha';

  @override
  String get addMilestoneTitleHint => 'masalan, Diplom himoyasi';

  @override
  String get addMilestoneTitleError => 'Saqlash uchun sarlavha kiriting';

  @override
  String get addMilestoneDescLabel => 'Tavsif';

  @override
  String get addMilestoneDescHint => 'Ixtiyoriy — nima, qayerda, kim?';

  @override
  String get addMilestoneWhenTitle => 'Qachon?';

  @override
  String get addMilestoneToday => 'Bugun';

  @override
  String get addMilestoneYesterday => 'Kecha';

  @override
  String get addMilestoneTomorrow => 'Ertaga';

  @override
  String get addMilestonePickDateHint => 'Kelajak sanalari mumkin.';

  @override
  String get addMilestoneSectionCategory => 'Turkum';

  @override
  String get addMilestoneSectionCategoryHint => 'Guruhlash uchun.';

  @override
  String get addMilestoneCancel => 'Bekor';

  @override
  String get addMilestoneSave => 'Saqlash';

  @override
  String get searchScreenHint => 'Foydalanuvchini qidirish';

  @override
  String get searchScreenTitleFallback => 'Qidiruv';

  @override
  String get otherUserProfileTitle => 'Profil';

  @override
  String get userNotFound => 'Foydalanuvchi yo‘q';

  @override
  String get friendDashboardTitle => 'Boshqaruv';

  @override
  String get friendMilestonesTitle => 'Boshlanishlar';

  @override
  String get friendMilestonesPrivate => 'Bu do‘st boshlanishlarni yopgan.';

  @override
  String get friendMilestonesSubtitle => 'Uning bosqichlari yillar kesimida.';

  @override
  String get friendNoMilestonesYet => 'Hozircha yozuvlar yo‘q.';

  @override
  String get friendTheirLifeHero => 'Uning hayoti — hozir';

  @override
  String get lifeMetricsUnavailable => 'Bu profil uchun metrikalar yo‘q.';

  @override
  String get editProfileSave => 'Saqlash';

  @override
  String get editProfileDisplayNameLabel => 'Ko‘rinadigan ism';

  @override
  String get editProfileBioLabel => 'Bio';

  @override
  String get profilePrivacyTitle => 'Maxfiylik';

  @override
  String get privacyToggleStatsFriends => 'Do‘stlarga hayot statistikasini ko‘rsatish';

  @override
  String get privacyToggleHabitsFriends => 'Do‘stlarga odatlarni ko‘rsatish';

  @override
  String get privacyToggleMilestonesFriends => 'Do‘stlarga bosqiclarni ko‘rsatish';

  @override
  String friendRequestFrom(Object name) {
    return '$name dan';
  }

  @override
  String get milestoneCategoryEducation => 'Ta\'lim';

  @override
  String get milestoneCategoryCareer => 'Kasb';

  @override
  String get milestoneCategoryRelationship => 'Munosabat';

  @override
  String get milestoneCategoryTravel => 'Sayohat';

  @override
  String get milestoneCategoryHealth => 'Salomatlik';

  @override
  String get milestoneCategoryPersonal => 'Shaxsiy';

  @override
  String get milestoneCategoryOther => 'Boshqa';

  @override
  String get dashboardNoData => 'Maʼlumot yoʻq';

  @override
  String get dashboardStatDaysLived => 'Yashagan kunlar';

  @override
  String get dashboardStatWeeksLived => 'Yashagan haftalar';

  @override
  String get dashboardStatSleepYearsApprox => '~ Uxlash yillari (kuniga 8 soat)';

  @override
  String get dashboardStatHeartbeatsApprox => '~ Yurak urishlari';

  @override
  String get dashboardStatBreathsApprox => '~ Nafaslar';

  @override
  String get dashboardStatLifeProgressPercent => 'Hayot progressi';

  @override
  String dashboardLifeProgressSubtitle(Object percent) {
    return '$percent% — taxminan 80 yillik yo‘lning ulushi';
  }

  @override
  String get ageCounterYearsShort => 'y';

  @override
  String get ageCounterMonthsShort => 'oy';

  @override
  String get ageCounterCalendarNote => '(taqvim)';

  @override
  String ageCounterSinceBirthdayLine(Object years, Object months) {
    return '$years y · $months oy · tug‘ilgan kundan';
  }

  @override
  String get lifeCalendarBirthDateMissing => 'Tug‘ilgan sana yo‘q';

  @override
  String get lifeCalendarTitle => 'Hayot kalendari';

  @override
  String get lifeCalendarIntro =>
      'Har bir kvadrat — hayotingizdan bir hafta. Yillarni scroll qiling va haftani bosib, kayfiyatingizni belgilang.';

  @override
  String get lifeCalendarMoodLegend => 'Kayfiyatlar';

  @override
  String get lifeCalendarMoodProductive => 'Unumli';

  @override
  String get lifeCalendarMoodHappy => 'Xursand';

  @override
  String get lifeCalendarMoodHard => 'Qiyin';

  @override
  String get lifeCalendarMoodTravel => 'Sayohat';

  @override
  String get lifeCalendarMoodEmptyChip => 'Bo‘sh';

  @override
  String get lifeCalendarMoodUntagged => 'Belgilanmagan';

  @override
  String lifeCalendarWeekHeader(Object weekNumber, Object year) {
    return '$weekNumber-hafta · $year';
  }

  @override
  String get lifeCalendarWeekFeelPrompt => 'Bu hafta qanday o‘tdi?';

  @override
  String get lifeCalendarSaveWeek => 'Saqlash';

  @override
  String get lifeCalendarWeekNoteOptional => 'Izoh (ixtiyoriy)';

  @override
  String get authWelcomeTitle => 'Xush kelibsiz';

  @override
  String get authSignInSubtitle => 'Email va parol bilan kiring.';

  @override
  String get authEmailLabel => 'Email';

  @override
  String get authPasswordLabel => 'Parol';

  @override
  String get authSignInButton => 'Kirish';

  @override
  String get authCreateAccountCta => 'Hisob ochish';

  @override
  String get authRegisterTitle => 'Hisob ochish';

  @override
  String get authRegisterSubtitle => 'Email va parol (kamida 6 belgi).';

  @override
  String get authRegisterButton => 'Ro‘yxatdan o‘tish';

  @override
  String get authEmailHint => 'you@example.com';

  @override
  String get authLoginErrorFallback => 'Kirish xatosi';

  @override
  String get authRegisterErrorFallback => 'Ro‘yxatdan o‘tish xatosi';

  @override
  String get onboardingHeroStep0 => 'Life in Numbers';

  @override
  String get onboardingHeroStep1 => 'Profilingiz';

  @override
  String get onboardingSubtitleStep0 => 'Qachon tug‘ilgansiz? Hayotingizni ko‘rinishga aylantiramiz.';

  @override
  String get onboardingSubtitleStep1 => 'Noyob foydalanuvchi nomi va boshqalar sizni qanday ko‘radi.';

  @override
  String get onboardingContinue => 'Davom etish';

  @override
  String get onboardingUsernameLabel => 'Foydalanuvchi nomi';

  @override
  String get onboardingUsernameHint => 'your_name';

  @override
  String get onboardingDisplayNameLabel => 'Ko‘rinadigan ism';

  @override
  String get onboardingDisplayNameHint => 'Ali';

  @override
  String get onboardingBioLabel => 'Bio (ixtiyoriy)';

  @override
  String get onboardingBioHint => 'O‘zingiz haqingizda bir necha so‘z';

  @override
  String get onboardingBack => 'Orqaga';

  @override
  String get onboardingStart => 'Boshlash';

  @override
  String get onboardingErrorUsernameMinLength => 'Foydalanuvchi nomi kamida 3 belgi bo‘lishi kerak';

  @override
  String get onboardingErrorUsernameChars => 'Faqat harflar, raqamlar va pastki chiziq';

  @override
  String get onboardingErrorDisplayNameEmpty => 'Ko‘rinadigan ism kiriting';

  @override
  String get onboardingErrorNotSignedIn => 'Kirmagansiz';

  @override
  String get onboardingErrorUsernameTaken => 'Bu foydalanuvchi nomi band';

  @override
  String get otherUserAddFriend => 'Do‘st qo‘shish';

  @override
  String get otherUserFriendRequestSent => 'So‘rov yuborildi';

  @override
  String get otherUserMemberFallback => 'A’zo';
}
