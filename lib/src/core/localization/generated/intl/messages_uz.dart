// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a uz locale. All the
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
  String get localeName => 'uz';

  static String m0(years, months) => "${years} y · ${months} oy · tug‘ilgan kundan";

  static String m1(count) => "${Intl.plural(count, one: '1', other: '${count}')}";

  static String m2(title) => "${title} (tez orada)";

  static String m3(error) => "Sahifa topilmadi: ${error}";

  static String m4(date) => "${date} · Bosib profilingizni oching";

  static String m5(percent) => "${percent}% — taxminan 80 yillik yo‘lning ulushi";

  static String m6(name) => "${name} dan";

  static String m7(date) => "Do‘stlar ${date} dan";

  static String m8(count) => "So‘rovlar · ${count}";

  static String m9(count) => "Sizning do‘stlaringiz (${count})";

  static String m10(weekNumber, year) => "${weekNumber}-hafta · ${year}";

  static String m11(count) => "${Intl.plural(count, one: '1 qaror nuqtasi', other: '${count} boshlanish')}";

  static String m12(count) => "${Intl.plural(count, one: '1 yil', other: '${count} yil')}";

  static String m13(title) => "Bekor bo‘lmaydi. «${title}» qayta tiklanmaydi.";

  static String m14(count) => "${Intl.plural(count, one: '1 lahza', other: '${count} lahza')}";

  static String m15(time) => "${time} dan so‘ng qayta yuborish";

  static String m16(phone) => "${phone} raqamiga yuborilgan kodni kiriting";

  static String m17(count) => "${Intl.plural(count, one: '1 ulanish', other: '${count} ulanish')}";

  static String m18(count) => "${Intl.plural(count, one: '1 do‘st', other: '${count} do‘st')}";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "addMilestoneCancel": MessageLookupByLibrary.simpleMessage("Bekor"),
    "addMilestoneDescHint": MessageLookupByLibrary.simpleMessage("Ixtiyoriy — nima, qayerda, kim?"),
    "addMilestoneDescLabel": MessageLookupByLibrary.simpleMessage("Tavsif"),
    "addMilestoneLead": MessageLookupByLibrary.simpleMessage("Muhim lahzani yozib oling — keyin tarixda tahrirlaysiz."),
    "addMilestonePickDateHint": MessageLookupByLibrary.simpleMessage("Kelajak sanalari mumkin."),
    "addMilestoneSave": MessageLookupByLibrary.simpleMessage("Saqlash"),
    "addMilestoneSectionCategory": MessageLookupByLibrary.simpleMessage("Turkum"),
    "addMilestoneSectionCategoryHint": MessageLookupByLibrary.simpleMessage("Guruhlash uchun."),
    "addMilestoneSectionDetails": MessageLookupByLibrary.simpleMessage("Tafsilotlar"),
    "addMilestoneSectionDetailsHint": MessageLookupByLibrary.simpleMessage("Aniq sarlavha yordam beradi."),
    "addMilestoneTitle": MessageLookupByLibrary.simpleMessage("Yangi boshlanish"),
    "addMilestoneTitleError": MessageLookupByLibrary.simpleMessage("Saqlash uchun sarlavha kiriting"),
    "addMilestoneTitleHint": MessageLookupByLibrary.simpleMessage("masalan, Diplom himoyasi"),
    "addMilestoneTitleLabel": MessageLookupByLibrary.simpleMessage("Sarlavha"),
    "addMilestoneToday": MessageLookupByLibrary.simpleMessage("Bugun"),
    "addMilestoneTomorrow": MessageLookupByLibrary.simpleMessage("Ertaga"),
    "addMilestoneWhenTitle": MessageLookupByLibrary.simpleMessage("Qachon?"),
    "addMilestoneYesterday": MessageLookupByLibrary.simpleMessage("Kecha"),
    "ageCounterCalendarNote": MessageLookupByLibrary.simpleMessage("(taqvim)"),
    "ageCounterMonthsShort": MessageLookupByLibrary.simpleMessage("oy"),
    "ageCounterSinceBirthdayLine": m0,
    "ageCounterYearsShort": MessageLookupByLibrary.simpleMessage("y"),
    "authCreateAccountCta": MessageLookupByLibrary.simpleMessage("Hisob ochish"),
    "authEmailHint": MessageLookupByLibrary.simpleMessage("you@example.com"),
    "authEmailLabel": MessageLookupByLibrary.simpleMessage("Email"),
    "authLoginErrorFallback": MessageLookupByLibrary.simpleMessage("Kirish xatosi"),
    "authPasswordLabel": MessageLookupByLibrary.simpleMessage("Parol"),
    "authRegisterButton": MessageLookupByLibrary.simpleMessage("Ro‘yxatdan o‘tish"),
    "authRegisterErrorFallback": MessageLookupByLibrary.simpleMessage("Ro‘yxatdan o‘tish xatosi"),
    "authRegisterSubtitle": MessageLookupByLibrary.simpleMessage("Email va parol (kamida 6 belgi)."),
    "authRegisterTitle": MessageLookupByLibrary.simpleMessage("Hisob ochish"),
    "authSignInButton": MessageLookupByLibrary.simpleMessage("Kirish"),
    "authSignInSubtitle": MessageLookupByLibrary.simpleMessage("Email va parol bilan kiring."),
    "authWelcomeTitle": MessageLookupByLibrary.simpleMessage("Xush kelibsiz"),
    "chatInputHint": MessageLookupByLibrary.simpleMessage("Xabar yozing…"),
    "chatListEmpty": MessageLookupByLibrary.simpleMessage("Hali suhbatlar yo‘q"),
    "chatListEmptyHint": MessageLookupByLibrary.simpleMessage("Do‘stingizning profilidan xabar yozing."),
    "chatLoadingOlder": MessageLookupByLibrary.simpleMessage("Oldingi xabarlar yuklanmoqda…"),
    "chatNotFriends": MessageLookupByLibrary.simpleMessage("Suhbatlashish uchun do‘st bo‘lishingiz kerak."),
    "chatSendTooltip": MessageLookupByLibrary.simpleMessage("Yuborish"),
    "chatTimeJustNow": MessageLookupByLibrary.simpleMessage("Hozir"),
    "chatTimeYesterday": MessageLookupByLibrary.simpleMessage("Kecha"),
    "chatTitle": MessageLookupByLibrary.simpleMessage("Chatlar"),
    "chatUnreadBadge": m1,
    "comingSoonWithTitle": m2,
    "commonCancel": MessageLookupByLibrary.simpleMessage("Bekor qilish"),
    "commonClose": MessageLookupByLibrary.simpleMessage("Yopish"),
    "commonError": MessageLookupByLibrary.simpleMessage("Xatolik"),
    "commonErrorGeneric": MessageLookupByLibrary.simpleMessage("Xatolik"),
    "commonInvalidOtpRequest": MessageLookupByLibrary.simpleMessage("OTP so‘rovi noto‘g‘ri"),
    "commonLoadError": MessageLookupByLibrary.simpleMessage("Yuklashda xatolik"),
    "commonLoading": MessageLookupByLibrary.simpleMessage("Yuklanmoqda"),
    "commonNo": MessageLookupByLibrary.simpleMessage("Yo‘q"),
    "commonPageNotFound": m3,
    "commonRetry": MessageLookupByLibrary.simpleMessage("Qayta urinish"),
    "commonSomethingWrong": MessageLookupByLibrary.simpleMessage("Nimadir xato ketdi"),
    "commonYes": MessageLookupByLibrary.simpleMessage("Ha"),
    "dashboardFriendsSinceLine": m4,
    "dashboardLifeInNumbers": MessageLookupByLibrary.simpleMessage("Hayot raqamlarda"),
    "dashboardLifeProgressSubtitle": m5,
    "dashboardNoData": MessageLookupByLibrary.simpleMessage("Maʼlumot yoʻq"),
    "dashboardStatBreathsApprox": MessageLookupByLibrary.simpleMessage("~ Nafaslar"),
    "dashboardStatDaysLived": MessageLookupByLibrary.simpleMessage("Yashagan kunlar"),
    "dashboardStatHeartbeatsApprox": MessageLookupByLibrary.simpleMessage("~ Yurak urishlari"),
    "dashboardStatLifeProgressPercent": MessageLookupByLibrary.simpleMessage("Hayot progressi"),
    "dashboardStatSleepYearsApprox": MessageLookupByLibrary.simpleMessage("~ Uxlash yillari (kuniga 8 soat)"),
    "dashboardStatWeeksLived": MessageLookupByLibrary.simpleMessage("Yashagan haftalar"),
    "dashboardYourLifeHeadline": MessageLookupByLibrary.simpleMessage("Hayotingiz, hozir"),
    "editProfileBioLabel": MessageLookupByLibrary.simpleMessage("Bio"),
    "editProfileDisplayNameLabel": MessageLookupByLibrary.simpleMessage("Ko‘rinadigan ism"),
    "editProfileSave": MessageLookupByLibrary.simpleMessage("Saqlash"),
    "friendDashboardTitle": MessageLookupByLibrary.simpleMessage("Boshqaruv"),
    "friendMilestonesPrivate": MessageLookupByLibrary.simpleMessage("Bu do‘st boshlanishlarni yopgan."),
    "friendMilestonesSubtitle": MessageLookupByLibrary.simpleMessage("Uning bosqichlari yillar kesimida."),
    "friendMilestonesTitle": MessageLookupByLibrary.simpleMessage("Boshlanishlar"),
    "friendNoMilestonesYet": MessageLookupByLibrary.simpleMessage("Hozircha yozuvlar yo‘q."),
    "friendRequestFrom": m6,
    "friendRequestStubTitle": MessageLookupByLibrary.simpleMessage("Do‘stlik so‘rovi"),
    "friendRequestWantsConnect": MessageLookupByLibrary.simpleMessage("Ulanmoqchi"),
    "friendTheirLifeHero": MessageLookupByLibrary.simpleMessage("Uning hayoti — hozir"),
    "friendsAccept": MessageLookupByLibrary.simpleMessage("Qabul qilish"),
    "friendsCaughtUpBody": MessageLookupByLibrary.simpleMessage("Kelgan do‘stlik so‘rovlari bu yerda."),
    "friendsCaughtUpTitle": MessageLookupByLibrary.simpleMessage("Hammasi yangilangan"),
    "friendsCouldNotLoad": MessageLookupByLibrary.simpleMessage("Do‘stlar ro‘yxati yuklanmadi"),
    "friendsDecline": MessageLookupByLibrary.simpleMessage("Rad etish"),
    "friendsFindPeopleCta": MessageLookupByLibrary.simpleMessage("Insonlarni topish"),
    "friendsFindPeopleTooltip": MessageLookupByLibrary.simpleMessage("Insonlarni topish"),
    "friendsNoFriendsBody": MessageLookupByLibrary.simpleMessage("Profillardan jo‘nat yoki odamlarni izla."),
    "friendsNoFriendsYetTitle": MessageLookupByLibrary.simpleMessage("Hozircha do‘stlar yo‘q"),
    "friendsOpenChatTooltip": MessageLookupByLibrary.simpleMessage("Chat"),
    "friendsSinceLine": m7,
    "friendsTabRequests": MessageLookupByLibrary.simpleMessage("So‘rovlar"),
    "friendsTabRequestsWithCount": m8,
    "friendsTabYourFriendsCount": m9,
    "friendsTitle": MessageLookupByLibrary.simpleMessage("Do‘stlar"),
    "homeAllButton": MessageLookupByLibrary.simpleMessage("Barchasi"),
    "homeAllClasses": MessageLookupByLibrary.simpleMessage("Barcha sinflar"),
    "homeAllLessons": MessageLookupByLibrary.simpleMessage("Barcha darslar"),
    "homeLessonStatusCompleted": MessageLookupByLibrary.simpleMessage("Yakunlangan"),
    "homeLessonStatusNow": MessageLookupByLibrary.simpleMessage("Hozir"),
    "homeLessonStatusUpcoming": MessageLookupByLibrary.simpleMessage("Tez orada"),
    "homeLoadError": MessageLookupByLibrary.simpleMessage("Yuklashda xatolik"),
    "homeMyClassesSectionTitle": MessageLookupByLibrary.simpleMessage("Mening sinflarim"),
    "homeNotifications": MessageLookupByLibrary.simpleMessage("Bildirishnomalar"),
    "homeRetryButton": MessageLookupByLibrary.simpleMessage("Qayta urinish"),
    "homeTitle": MessageLookupByLibrary.simpleMessage("Bosh sahifa"),
    "homeTodayLessonsSectionTitle": MessageLookupByLibrary.simpleMessage("Bugungi darslar"),
    "journalTitle": MessageLookupByLibrary.simpleMessage("Jurnal"),
    "lifeCalendarBirthDateMissing": MessageLookupByLibrary.simpleMessage("Tug‘ilgan sana yo‘q"),
    "lifeCalendarIntro": MessageLookupByLibrary.simpleMessage(
      "Har bir kvadrat — hayotingizdan bir hafta. Yillarni scroll qiling va haftani bosib, kayfiyatingizni belgilang.",
    ),
    "lifeCalendarMoodEmptyChip": MessageLookupByLibrary.simpleMessage("Bo‘sh"),
    "lifeCalendarMoodHappy": MessageLookupByLibrary.simpleMessage("Xursand"),
    "lifeCalendarMoodHard": MessageLookupByLibrary.simpleMessage("Qiyin"),
    "lifeCalendarMoodLegend": MessageLookupByLibrary.simpleMessage("Kayfiyatlar"),
    "lifeCalendarMoodProductive": MessageLookupByLibrary.simpleMessage("Unumli"),
    "lifeCalendarMoodTravel": MessageLookupByLibrary.simpleMessage("Sayohat"),
    "lifeCalendarMoodUntagged": MessageLookupByLibrary.simpleMessage("Belgilanmagan"),
    "lifeCalendarSaveWeek": MessageLookupByLibrary.simpleMessage("Saqlash"),
    "lifeCalendarTitle": MessageLookupByLibrary.simpleMessage("Hayot kalendari"),
    "lifeCalendarWeekFeelPrompt": MessageLookupByLibrary.simpleMessage("Bu hafta qanday o‘tdi?"),
    "lifeCalendarWeekHeader": m10,
    "lifeCalendarWeekNoteOptional": MessageLookupByLibrary.simpleMessage("Izoh (ixtiyoriy)"),
    "lifeMetricsUnavailable": MessageLookupByLibrary.simpleMessage("Bu profil uchun metrikalar yo‘q."),
    "loginAgreementMiddle": MessageLookupByLibrary.simpleMessage(" va "),
    "loginAgreementPrefix": MessageLookupByLibrary.simpleMessage("Davom etish orqali siz "),
    "loginAgreementPrivacyPolicy": MessageLookupByLibrary.simpleMessage("Maxfiylik siyosati"),
    "loginAgreementSuffix": MessageLookupByLibrary.simpleMessage(" bilan tanishganingizni tasdiqlaysiz."),
    "loginAgreementTerms": MessageLookupByLibrary.simpleMessage("Foydalanish shartlari"),
    "loginContinueButton": MessageLookupByLibrary.simpleMessage("Davom etish"),
    "loginLanguageEnglish": MessageLookupByLibrary.simpleMessage("English"),
    "loginLanguageRussian": MessageLookupByLibrary.simpleMessage("Русский"),
    "loginLanguageSheetSelectButton": MessageLookupByLibrary.simpleMessage("Tanlash"),
    "loginLanguageSheetTitle": MessageLookupByLibrary.simpleMessage("Tilni tanlang"),
    "loginLanguageUzbek": MessageLookupByLibrary.simpleMessage("O‘zbekcha"),
    "loginPhoneHint": MessageLookupByLibrary.simpleMessage("99 123 45 67"),
    "loginPhoneLabel": MessageLookupByLibrary.simpleMessage("Telefon raqami"),
    "loginPhoneNotFoundError": MessageLookupByLibrary.simpleMessage("Telefon raqami topilmadi"),
    "loginPhonePrefix": MessageLookupByLibrary.simpleMessage("+998"),
    "loginRegistrationSubtitle": MessageLookupByLibrary.simpleMessage(
      "Davom etish uchun telefon raqamingizni kiriting",
    ),
    "loginRegistrationTitle": MessageLookupByLibrary.simpleMessage("Kirish"),
    "mainNavChats": MessageLookupByLibrary.simpleMessage("Chatlar"),
    "mainNavHome": MessageLookupByLibrary.simpleMessage("Bosh sahifa"),
    "mainNavJournal": MessageLookupByLibrary.simpleMessage("Jurnal"),
    "mainNavProfile": MessageLookupByLibrary.simpleMessage("Profil"),
    "milestoneCategoryCareer": MessageLookupByLibrary.simpleMessage("Kasb"),
    "milestoneCategoryEducation": MessageLookupByLibrary.simpleMessage("Ta\'lim"),
    "milestoneCategoryHealth": MessageLookupByLibrary.simpleMessage("Salomatlik"),
    "milestoneCategoryOther": MessageLookupByLibrary.simpleMessage("Boshqa"),
    "milestoneCategoryPersonal": MessageLookupByLibrary.simpleMessage("Shaxsiy"),
    "milestoneCategoryRelationship": MessageLookupByLibrary.simpleMessage("Munosabat"),
    "milestoneCategoryTravel": MessageLookupByLibrary.simpleMessage("Sayohat"),
    "milestoneSummaryMilestonesPart": m11,
    "milestoneSummarySeparator": MessageLookupByLibrary.simpleMessage(" · "),
    "milestoneSummaryYearsPart": m12,
    "milestonesEmptyBodyHint": MessageLookupByLibrary.simpleMessage(
      "Yutuqlar va burilishlarni yozib boring — tarix shakllanadi.",
    ),
    "milestonesEmptyPrimary": MessageLookupByLibrary.simpleMessage("Boshlanish qo‘shish"),
    "milestonesEmptyTitle": MessageLookupByLibrary.simpleMessage("Hozircha bo‘sh"),
    "milestonesFabAdd": MessageLookupByLibrary.simpleMessage("Qo‘shish"),
    "milestonesLoadFailedTitle": MessageLookupByLibrary.simpleMessage("Boshlanishlar yuklanmadi"),
    "milestonesRemoveBody": m13,
    "milestonesRemoveConfirm": MessageLookupByLibrary.simpleMessage("O‘chirish"),
    "milestonesRemoveTitle": MessageLookupByLibrary.simpleMessage("Boshlanishni o‘chirasizmi?"),
    "milestonesTimelineSubtitle": MessageLookupByLibrary.simpleMessage("Yo‘lingiz — yildan-yilga."),
    "milestonesTimelineTitle": MessageLookupByLibrary.simpleMessage("Boshlanishlar"),
    "milestonesYearMomentsLine": m14,
    "onboardingBack": MessageLookupByLibrary.simpleMessage("Orqaga"),
    "onboardingBioHint": MessageLookupByLibrary.simpleMessage("O‘zingiz haqingizda bir necha so‘z"),
    "onboardingBioLabel": MessageLookupByLibrary.simpleMessage("Bio (ixtiyoriy)"),
    "onboardingContinue": MessageLookupByLibrary.simpleMessage("Davom etish"),
    "onboardingDisplayNameHint": MessageLookupByLibrary.simpleMessage("Ali"),
    "onboardingDisplayNameLabel": MessageLookupByLibrary.simpleMessage("Ko‘rinadigan ism"),
    "onboardingErrorDisplayNameEmpty": MessageLookupByLibrary.simpleMessage("Ko‘rinadigan ism kiriting"),
    "onboardingErrorNotSignedIn": MessageLookupByLibrary.simpleMessage("Kirmagansiz"),
    "onboardingErrorUsernameChars": MessageLookupByLibrary.simpleMessage("Faqat harflar, raqamlar va pastki chiziq"),
    "onboardingErrorUsernameMinLength": MessageLookupByLibrary.simpleMessage(
      "Foydalanuvchi nomi kamida 3 belgi bo‘lishi kerak",
    ),
    "onboardingErrorUsernameTaken": MessageLookupByLibrary.simpleMessage("Bu foydalanuvchi nomi band"),
    "onboardingHeroStep0": MessageLookupByLibrary.simpleMessage("Life in Numbers"),
    "onboardingHeroStep1": MessageLookupByLibrary.simpleMessage("Profilingiz"),
    "onboardingStart": MessageLookupByLibrary.simpleMessage("Boshlash"),
    "onboardingSubtitleStep0": MessageLookupByLibrary.simpleMessage(
      "Qachon tug‘ilgansiz? Hayotingizni ko‘rinishga aylantiramiz.",
    ),
    "onboardingSubtitleStep1": MessageLookupByLibrary.simpleMessage(
      "Noyob foydalanuvchi nomi va boshqalar sizni qanday ko‘radi.",
    ),
    "onboardingUsernameHint": MessageLookupByLibrary.simpleMessage("your_name"),
    "onboardingUsernameLabel": MessageLookupByLibrary.simpleMessage("Foydalanuvchi nomi"),
    "otherUserAddFriend": MessageLookupByLibrary.simpleMessage("Do‘st qo‘shish"),
    "otherUserFriendRequestSent": MessageLookupByLibrary.simpleMessage("So‘rov yuborildi"),
    "otherUserMemberFallback": MessageLookupByLibrary.simpleMessage("A’zo"),
    "otherUserOpenChatTooltip": MessageLookupByLibrary.simpleMessage("Xabar"),
    "otherUserProfileTitle": MessageLookupByLibrary.simpleMessage("Profil"),
    "otpConfirmButton": MessageLookupByLibrary.simpleMessage("Tasdiqlash"),
    "otpGenericError": MessageLookupByLibrary.simpleMessage("Nimadir xato ketdi. Qayta urinib ko‘ring."),
    "otpResendSms": MessageLookupByLibrary.simpleMessage("SMSni qayta yuborish"),
    "otpResendSmsIn": m15,
    "otpSmsResent": MessageLookupByLibrary.simpleMessage("SMS-kod qayta yuborildi"),
    "otpSubtitle": m16,
    "otpTitle": MessageLookupByLibrary.simpleMessage("Tasdiqlash"),
    "privacyToggleHabitsFriends": MessageLookupByLibrary.simpleMessage("Do‘stlarga odatlarni ko‘rsatish"),
    "privacyToggleMilestonesFriends": MessageLookupByLibrary.simpleMessage("Do‘stlarga bosqiclarni ko‘rsatish"),
    "privacyToggleStatsFriends": MessageLookupByLibrary.simpleMessage("Do‘stlarga hayot statistikasini ko‘rsatish"),
    "profileAppearanceHint": MessageLookupByLibrary.simpleMessage("Mavzu va til butun ilovada darhol yangilanadi."),
    "profileAvatarSheetCamera": MessageLookupByLibrary.simpleMessage("Rasmga olish"),
    "profileAvatarSheetDeletePhoto": MessageLookupByLibrary.simpleMessage("Rasmni o‘chirish"),
    "profileAvatarSheetGallery": MessageLookupByLibrary.simpleMessage("Galereyadan yuklash"),
    "profileAvatarSheetSetPhoto": MessageLookupByLibrary.simpleMessage("Rasmni o\'rnatish"),
    "profileAvatarSheetTitle": MessageLookupByLibrary.simpleMessage("Avatar"),
    "profileBirthDateLabel": MessageLookupByLibrary.simpleMessage("Tug‘ilgan sana"),
    "profileBirthDateNotSet": MessageLookupByLibrary.simpleMessage("Kiritilmagan"),
    "profileBirthDateSubtitle": MessageLookupByLibrary.simpleMessage("Hayot statistikasi uchun"),
    "profileFriendsConnections": m17,
    "profileFriendsCountBadge": m18,
    "profileFriendsSubtitleEmpty": MessageLookupByLibrary.simpleMessage("Tanishlar bilan ulanish"),
    "profileFriendsTitle": MessageLookupByLibrary.simpleMessage("Do‘stlar"),
    "profileLanguageLabel": MessageLookupByLibrary.simpleMessage("Til"),
    "profileLanguageSheetHint": MessageLookupByLibrary.simpleMessage(
      "Katlamni kattalashtirish uchun tutqichni tepaga torting. Tilni bosib darhol tanlang.",
    ),
    "profileLanguageSubtitleEn": MessageLookupByLibrary.simpleMessage("Ingliz interfeysi"),
    "profileLanguageSubtitleRu": MessageLookupByLibrary.simpleMessage("Rus interfeysi"),
    "profileLanguageSubtitleUz": MessageLookupByLibrary.simpleMessage("O‘zbek interfeysi"),
    "profileLanguageUpdated": MessageLookupByLibrary.simpleMessage("Til yangilandi"),
    "profileLoadErrorSubtitle": MessageLookupByLibrary.simpleMessage("Yangilang yoki qayta urinib ko‘ring."),
    "profileLoadErrorTitle": MessageLookupByLibrary.simpleMessage("Profil yuklanmadi"),
    "profileLogoutConfirmTitle": MessageLookupByLibrary.simpleMessage("Hisobdan chiqmoqchimisiz?"),
    "profileMenuLogout": MessageLookupByLibrary.simpleMessage("Chiqish"),
    "profileMenuSettings": MessageLookupByLibrary.simpleMessage("Sozlamalar"),
    "profileMenuSupport": MessageLookupByLibrary.simpleMessage("Yordam"),
    "profileMenuTerms": MessageLookupByLibrary.simpleMessage("Foydalanish qoidalari"),
    "profileNavEditSubtitle": MessageLookupByLibrary.simpleMessage("Ism, bio va rasm"),
    "profileNavEditTitle": MessageLookupByLibrary.simpleMessage("Profilni tahrirlash"),
    "profileNavPrivacySubtitle": MessageLookupByLibrary.simpleMessage("Kim ko‘radi"),
    "profileNavPrivacyTitle": MessageLookupByLibrary.simpleMessage("Maxfiylik"),
    "profilePersonalDataAddressLabel": MessageLookupByLibrary.simpleMessage("Manzil"),
    "profilePersonalDataDobLabel": MessageLookupByLibrary.simpleMessage("Tug\'ilgan sana"),
    "profilePersonalDataGenderLabel": MessageLookupByLibrary.simpleMessage("Jinsi"),
    "profilePersonalDataIdLabel": MessageLookupByLibrary.simpleMessage("ID"),
    "profilePersonalDataPassportLabel": MessageLookupByLibrary.simpleMessage("Pasport seriya va raqami"),
    "profilePersonalDataPhoneLabel": MessageLookupByLibrary.simpleMessage("Bog\'lanish telefoni"),
    "profilePersonalDataTitle": MessageLookupByLibrary.simpleMessage("Shaxsiy ma\'lumotlar"),
    "profilePrivacyTitle": MessageLookupByLibrary.simpleMessage("Maxfiylik"),
    "profileSectionAccount": MessageLookupByLibrary.simpleMessage("Hisob"),
    "profileSectionAppearance": MessageLookupByLibrary.simpleMessage("Ko‘rinish"),
    "profileSectionSocial": MessageLookupByLibrary.simpleMessage("Ijtimoiy"),
    "profileSessionLabel": MessageLookupByLibrary.simpleMessage("Sessiya"),
    "profileSupportTelegram": MessageLookupByLibrary.simpleMessage("Telegram orqali yozish"),
    "profileThemeLabel": MessageLookupByLibrary.simpleMessage("Mavzu"),
    "profileThemeModeSubtitleDark": MessageLookupByLibrary.simpleMessage("Kechasi qulay — qorong‘u rejim"),
    "profileThemeModeSubtitleLight": MessageLookupByLibrary.simpleMessage("Har doim yorug‘ interfeys"),
    "profileThemeModeSubtitleSystem": MessageLookupByLibrary.simpleMessage("Telefon/y planshet sozlamalariga mos"),
    "profileTitle": MessageLookupByLibrary.simpleMessage("Profil"),
    "searchScreenHint": MessageLookupByLibrary.simpleMessage("Foydalanuvchini qidirish"),
    "searchScreenTitleFallback": MessageLookupByLibrary.simpleMessage("Qidiruv"),
    "settingsLanguageTitle": MessageLookupByLibrary.simpleMessage("Til"),
    "shellNavCalendar": MessageLookupByLibrary.simpleMessage("Taqvim"),
    "shellNavChats": MessageLookupByLibrary.simpleMessage("Chatlar"),
    "shellNavDashboard": MessageLookupByLibrary.simpleMessage("Boshqaruv"),
    "shellNavMilestones": MessageLookupByLibrary.simpleMessage("Boshlanishlar"),
    "shellNavProfile": MessageLookupByLibrary.simpleMessage("Profil"),
    "themeModeDark": MessageLookupByLibrary.simpleMessage("Qorong‘u"),
    "themeModeLight": MessageLookupByLibrary.simpleMessage("Yorug‘"),
    "themeModeSystem": MessageLookupByLibrary.simpleMessage("Tizim"),
    "userNotFound": MessageLookupByLibrary.simpleMessage("Foydalanuvchi yo‘q"),
  };
}
