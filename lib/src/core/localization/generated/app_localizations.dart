import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_uz.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates = <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[Locale('en'), Locale('ru'), Locale('uz')];

  /// No description provided for @loginLanguageSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose language'**
  String get loginLanguageSheetTitle;

  /// No description provided for @loginLanguageSheetSelectButton.
  ///
  /// In en, this message translates to:
  /// **'Select'**
  String get loginLanguageSheetSelectButton;

  /// No description provided for @loginLanguageRussian.
  ///
  /// In en, this message translates to:
  /// **'Русский'**
  String get loginLanguageRussian;

  /// No description provided for @loginLanguageUzbek.
  ///
  /// In en, this message translates to:
  /// **'O‘zbekcha'**
  String get loginLanguageUzbek;

  /// No description provided for @loginLanguageEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get loginLanguageEnglish;

  /// No description provided for @loginPhoneNotFoundError.
  ///
  /// In en, this message translates to:
  /// **'Phone number not found'**
  String get loginPhoneNotFoundError;

  /// No description provided for @loginRegistrationTitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get loginRegistrationTitle;

  /// No description provided for @loginRegistrationSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Enter your phone number to continue'**
  String get loginRegistrationSubtitle;

  /// No description provided for @loginPhoneLabel.
  ///
  /// In en, this message translates to:
  /// **'Phone number'**
  String get loginPhoneLabel;

  /// No description provided for @loginPhoneHint.
  ///
  /// In en, this message translates to:
  /// **'99 123 45 67'**
  String get loginPhoneHint;

  /// No description provided for @loginPhonePrefix.
  ///
  /// In en, this message translates to:
  /// **'+998'**
  String get loginPhonePrefix;

  /// No description provided for @loginContinueButton.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get loginContinueButton;

  /// No description provided for @loginAgreementPrefix.
  ///
  /// In en, this message translates to:
  /// **'By continuing, you agree to the '**
  String get loginAgreementPrefix;

  /// No description provided for @loginAgreementTerms.
  ///
  /// In en, this message translates to:
  /// **'Terms of Service'**
  String get loginAgreementTerms;

  /// No description provided for @loginAgreementMiddle.
  ///
  /// In en, this message translates to:
  /// **' and '**
  String get loginAgreementMiddle;

  /// No description provided for @loginAgreementPrivacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get loginAgreementPrivacyPolicy;

  /// No description provided for @loginAgreementSuffix.
  ///
  /// In en, this message translates to:
  /// **'.'**
  String get loginAgreementSuffix;

  /// No description provided for @otpGenericError.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Try again.'**
  String get otpGenericError;

  /// No description provided for @otpSmsResent.
  ///
  /// In en, this message translates to:
  /// **'SMS code resent'**
  String get otpSmsResent;

  /// No description provided for @otpTitle.
  ///
  /// In en, this message translates to:
  /// **'Verification'**
  String get otpTitle;

  /// No description provided for @otpSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Enter the code sent to {phone}'**
  String otpSubtitle(Object phone);

  /// No description provided for @otpResendSms.
  ///
  /// In en, this message translates to:
  /// **'Resend SMS'**
  String get otpResendSms;

  /// No description provided for @otpResendSmsIn.
  ///
  /// In en, this message translates to:
  /// **'Resend in {time}'**
  String otpResendSmsIn(Object time);

  /// No description provided for @otpConfirmButton.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get otpConfirmButton;

  /// No description provided for @homeTitle.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get homeTitle;

  /// No description provided for @homeMyClassesSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'My classes'**
  String get homeMyClassesSectionTitle;

  /// No description provided for @homeTodayLessonsSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Lessons today'**
  String get homeTodayLessonsSectionTitle;

  /// No description provided for @homeAllButton.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get homeAllButton;

  /// No description provided for @homeLoadError.
  ///
  /// In en, this message translates to:
  /// **'Failed to load'**
  String get homeLoadError;

  /// No description provided for @homeRetryButton.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get homeRetryButton;

  /// No description provided for @homeNotifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get homeNotifications;

  /// No description provided for @homeAllClasses.
  ///
  /// In en, this message translates to:
  /// **'All classes'**
  String get homeAllClasses;

  /// No description provided for @homeAllLessons.
  ///
  /// In en, this message translates to:
  /// **'All lessons'**
  String get homeAllLessons;

  /// No description provided for @homeLessonStatusCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get homeLessonStatusCompleted;

  /// No description provided for @homeLessonStatusNow.
  ///
  /// In en, this message translates to:
  /// **'Now'**
  String get homeLessonStatusNow;

  /// No description provided for @homeLessonStatusUpcoming.
  ///
  /// In en, this message translates to:
  /// **'Upcoming'**
  String get homeLessonStatusUpcoming;

  /// No description provided for @commonLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading'**
  String get commonLoading;

  /// No description provided for @commonError.
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get commonError;

  /// No description provided for @commonLoadError.
  ///
  /// In en, this message translates to:
  /// **'Failed to load'**
  String get commonLoadError;

  /// No description provided for @commonRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get commonRetry;

  /// No description provided for @commonPageNotFound.
  ///
  /// In en, this message translates to:
  /// **'Page not found: {error}'**
  String commonPageNotFound(Object error);

  /// No description provided for @commonInvalidOtpRequest.
  ///
  /// In en, this message translates to:
  /// **'Invalid OTP request'**
  String get commonInvalidOtpRequest;

  /// No description provided for @comingSoonWithTitle.
  ///
  /// In en, this message translates to:
  /// **'{title} (coming soon)'**
  String comingSoonWithTitle(Object title);

  /// No description provided for @mainNavHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get mainNavHome;

  /// No description provided for @mainNavJournal.
  ///
  /// In en, this message translates to:
  /// **'Journal'**
  String get mainNavJournal;

  /// No description provided for @mainNavChats.
  ///
  /// In en, this message translates to:
  /// **'Chats'**
  String get mainNavChats;

  /// No description provided for @mainNavProfile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get mainNavProfile;

  /// No description provided for @journalTitle.
  ///
  /// In en, this message translates to:
  /// **'Journal'**
  String get journalTitle;

  /// No description provided for @chatTitle.
  ///
  /// In en, this message translates to:
  /// **'Chats'**
  String get chatTitle;

  /// No description provided for @chatListEmpty.
  ///
  /// In en, this message translates to:
  /// **'No conversations yet'**
  String get chatListEmpty;

  /// No description provided for @chatListEmptyHint.
  ///
  /// In en, this message translates to:
  /// **'Message a friend from their profile.'**
  String get chatListEmptyHint;

  /// No description provided for @chatInputHint.
  ///
  /// In en, this message translates to:
  /// **'Type a message…'**
  String get chatInputHint;

  /// No description provided for @chatSendTooltip.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get chatSendTooltip;

  /// No description provided for @chatNotFriends.
  ///
  /// In en, this message translates to:
  /// **'You must be friends to chat.'**
  String get chatNotFriends;

  /// No description provided for @chatUnreadBadge.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1}other{{count}}}'**
  String chatUnreadBadge(num count);

  /// No description provided for @chatLoadingOlder.
  ///
  /// In en, this message translates to:
  /// **'Loading earlier messages…'**
  String get chatLoadingOlder;

  /// No description provided for @chatTimeJustNow.
  ///
  /// In en, this message translates to:
  /// **'Now'**
  String get chatTimeJustNow;

  /// No description provided for @chatTimeYesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get chatTimeYesterday;

  /// No description provided for @otherUserOpenChatTooltip.
  ///
  /// In en, this message translates to:
  /// **'Message'**
  String get otherUserOpenChatTooltip;

  /// No description provided for @friendsOpenChatTooltip.
  ///
  /// In en, this message translates to:
  /// **'Chat'**
  String get friendsOpenChatTooltip;

  /// No description provided for @profileTitle.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profileTitle;

  /// No description provided for @profileMenuSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get profileMenuSettings;

  /// No description provided for @profileMenuTerms.
  ///
  /// In en, this message translates to:
  /// **'Terms of use'**
  String get profileMenuTerms;

  /// No description provided for @profileMenuSupport.
  ///
  /// In en, this message translates to:
  /// **'Support'**
  String get profileMenuSupport;

  /// No description provided for @profileSupportTelegram.
  ///
  /// In en, this message translates to:
  /// **'Write via Telegram'**
  String get profileSupportTelegram;

  /// No description provided for @profileMenuLogout.
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get profileMenuLogout;

  /// No description provided for @profileLogoutConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to log out?'**
  String get profileLogoutConfirmTitle;

  /// No description provided for @profilePersonalDataTitle.
  ///
  /// In en, this message translates to:
  /// **'Personal data'**
  String get profilePersonalDataTitle;

  /// No description provided for @profilePersonalDataIdLabel.
  ///
  /// In en, this message translates to:
  /// **'ID'**
  String get profilePersonalDataIdLabel;

  /// No description provided for @profilePersonalDataDobLabel.
  ///
  /// In en, this message translates to:
  /// **'Date of birth'**
  String get profilePersonalDataDobLabel;

  /// No description provided for @profilePersonalDataGenderLabel.
  ///
  /// In en, this message translates to:
  /// **'Gender'**
  String get profilePersonalDataGenderLabel;

  /// No description provided for @profilePersonalDataPhoneLabel.
  ///
  /// In en, this message translates to:
  /// **'Contact phone number'**
  String get profilePersonalDataPhoneLabel;

  /// No description provided for @profilePersonalDataAddressLabel.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get profilePersonalDataAddressLabel;

  /// No description provided for @profilePersonalDataPassportLabel.
  ///
  /// In en, this message translates to:
  /// **'Passport series and number'**
  String get profilePersonalDataPassportLabel;

  /// No description provided for @profileAvatarSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Avatar'**
  String get profileAvatarSheetTitle;

  /// No description provided for @profileAvatarSheetGallery.
  ///
  /// In en, this message translates to:
  /// **'Upload from gallery'**
  String get profileAvatarSheetGallery;

  /// No description provided for @profileAvatarSheetCamera.
  ///
  /// In en, this message translates to:
  /// **'Take a photo'**
  String get profileAvatarSheetCamera;

  /// No description provided for @profileAvatarSheetSetPhoto.
  ///
  /// In en, this message translates to:
  /// **'Set photo'**
  String get profileAvatarSheetSetPhoto;

  /// No description provided for @profileAvatarSheetDeletePhoto.
  ///
  /// In en, this message translates to:
  /// **'Delete photo'**
  String get profileAvatarSheetDeletePhoto;

  /// No description provided for @settingsLanguageTitle.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get settingsLanguageTitle;

  /// No description provided for @commonNo.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get commonNo;

  /// No description provided for @commonYes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get commonYes;

  /// No description provided for @commonCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get commonCancel;

  /// No description provided for @commonClose.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get commonClose;

  /// No description provided for @commonErrorGeneric.
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get commonErrorGeneric;

  /// No description provided for @commonSomethingWrong.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong'**
  String get commonSomethingWrong;

  /// No description provided for @shellNavDashboard.
  ///
  /// In en, this message translates to:
  /// **'Dashboard'**
  String get shellNavDashboard;

  /// No description provided for @shellNavCalendar.
  ///
  /// In en, this message translates to:
  /// **'Calendar'**
  String get shellNavCalendar;

  /// No description provided for @shellNavMilestones.
  ///
  /// In en, this message translates to:
  /// **'Milestones'**
  String get shellNavMilestones;

  /// No description provided for @shellNavChats.
  ///
  /// In en, this message translates to:
  /// **'Chats'**
  String get shellNavChats;

  /// No description provided for @shellNavProfile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get shellNavProfile;

  /// No description provided for @profileSectionSocial.
  ///
  /// In en, this message translates to:
  /// **'Social'**
  String get profileSectionSocial;

  /// No description provided for @profileSectionAccount.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get profileSectionAccount;

  /// No description provided for @profileSectionAppearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get profileSectionAppearance;

  /// No description provided for @profileFriendsTitle.
  ///
  /// In en, this message translates to:
  /// **'Friends'**
  String get profileFriendsTitle;

  /// No description provided for @profileFriendsSubtitleEmpty.
  ///
  /// In en, this message translates to:
  /// **'Connect with people you know'**
  String get profileFriendsSubtitleEmpty;

  /// No description provided for @profileFriendsConnections.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 connection}other{{count} connections}}'**
  String profileFriendsConnections(num count);

  /// No description provided for @profileNavEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit profile'**
  String get profileNavEditTitle;

  /// No description provided for @profileNavEditSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Name, bio, and photo'**
  String get profileNavEditSubtitle;

  /// No description provided for @profileNavPrivacyTitle.
  ///
  /// In en, this message translates to:
  /// **'Privacy'**
  String get profileNavPrivacyTitle;

  /// No description provided for @profileNavPrivacySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Who can see your stats and activity'**
  String get profileNavPrivacySubtitle;

  /// No description provided for @profileThemeLabel.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get profileThemeLabel;

  /// No description provided for @themeModeSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get themeModeSystem;

  /// No description provided for @themeModeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeModeLight;

  /// No description provided for @themeModeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeModeDark;

  /// No description provided for @profileAppearanceHint.
  ///
  /// In en, this message translates to:
  /// **'Theme and language update instantly everywhere in the app.'**
  String get profileAppearanceHint;

  /// No description provided for @profileThemeModeSubtitleSystem.
  ///
  /// In en, this message translates to:
  /// **'Matches your phone or tablet settings'**
  String get profileThemeModeSubtitleSystem;

  /// No description provided for @profileThemeModeSubtitleLight.
  ///
  /// In en, this message translates to:
  /// **'Bright backgrounds and accents'**
  String get profileThemeModeSubtitleLight;

  /// No description provided for @profileThemeModeSubtitleDark.
  ///
  /// In en, this message translates to:
  /// **'Dimmed backgrounds, easier at night'**
  String get profileThemeModeSubtitleDark;

  /// No description provided for @profileLanguageLabel.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get profileLanguageLabel;

  /// No description provided for @profileLanguageSheetHint.
  ///
  /// In en, this message translates to:
  /// **'Drag the handle up for more room. Tap a language to switch immediately.'**
  String get profileLanguageSheetHint;

  /// No description provided for @profileLanguageSubtitleEn.
  ///
  /// In en, this message translates to:
  /// **'English interface'**
  String get profileLanguageSubtitleEn;

  /// No description provided for @profileLanguageSubtitleRu.
  ///
  /// In en, this message translates to:
  /// **'Russian interface'**
  String get profileLanguageSubtitleRu;

  /// No description provided for @profileLanguageSubtitleUz.
  ///
  /// In en, this message translates to:
  /// **'Uzbek interface'**
  String get profileLanguageSubtitleUz;

  /// No description provided for @profileLanguageUpdated.
  ///
  /// In en, this message translates to:
  /// **'Language updated'**
  String get profileLanguageUpdated;

  /// No description provided for @profileSessionLabel.
  ///
  /// In en, this message translates to:
  /// **'Session'**
  String get profileSessionLabel;

  /// No description provided for @profileLoadErrorTitle.
  ///
  /// In en, this message translates to:
  /// **'Could not load your profile'**
  String get profileLoadErrorTitle;

  /// No description provided for @profileLoadErrorSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Pull to refresh or try again.'**
  String get profileLoadErrorSubtitle;

  /// No description provided for @profileBirthDateLabel.
  ///
  /// In en, this message translates to:
  /// **'Birth date'**
  String get profileBirthDateLabel;

  /// No description provided for @profileBirthDateSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Used for life stats'**
  String get profileBirthDateSubtitle;

  /// No description provided for @profileBirthDateNotSet.
  ///
  /// In en, this message translates to:
  /// **'Not set'**
  String get profileBirthDateNotSet;

  /// No description provided for @profileFriendsCountBadge.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 friend}other{{count} friends}}'**
  String profileFriendsCountBadge(num count);

  /// No description provided for @milestonesTimelineTitle.
  ///
  /// In en, this message translates to:
  /// **'Milestones'**
  String get milestonesTimelineTitle;

  /// No description provided for @milestonesTimelineSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your journey, year by year.'**
  String get milestonesTimelineSubtitle;

  /// No description provided for @milestonesEmptyBodyHint.
  ///
  /// In en, this message translates to:
  /// **'Record wins, milestones, and turning points — they build your story over time.'**
  String get milestonesEmptyBodyHint;

  /// No description provided for @milestonesEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'Nothing here yet'**
  String get milestonesEmptyTitle;

  /// No description provided for @milestonesFabAdd.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get milestonesFabAdd;

  /// No description provided for @milestonesEmptyPrimary.
  ///
  /// In en, this message translates to:
  /// **'Add milestone'**
  String get milestonesEmptyPrimary;

  /// No description provided for @milestoneSummaryMilestonesPart.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 milestone}other{{count} milestones}}'**
  String milestoneSummaryMilestonesPart(num count);

  /// No description provided for @milestoneSummaryYearsPart.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 year}other{{count} years}}'**
  String milestoneSummaryYearsPart(num count);

  /// No description provided for @milestoneSummarySeparator.
  ///
  /// In en, this message translates to:
  /// **' · '**
  String get milestoneSummarySeparator;

  /// No description provided for @milestonesYearMomentsLine.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 moment}other{{count} moments}}'**
  String milestonesYearMomentsLine(num count);

  /// No description provided for @milestonesRemoveTitle.
  ///
  /// In en, this message translates to:
  /// **'Remove milestone?'**
  String get milestonesRemoveTitle;

  /// No description provided for @milestonesRemoveBody.
  ///
  /// In en, this message translates to:
  /// **'This cannot be undone. \"{title}\" will be permanently removed.'**
  String milestonesRemoveBody(Object title);

  /// No description provided for @milestonesRemoveConfirm.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get milestonesRemoveConfirm;

  /// No description provided for @milestonesLoadFailedTitle.
  ///
  /// In en, this message translates to:
  /// **'Could not load milestones'**
  String get milestonesLoadFailedTitle;

  /// No description provided for @friendsTitle.
  ///
  /// In en, this message translates to:
  /// **'Friends'**
  String get friendsTitle;

  /// No description provided for @friendsFindPeopleTooltip.
  ///
  /// In en, this message translates to:
  /// **'Find people'**
  String get friendsFindPeopleTooltip;

  /// No description provided for @friendsTabRequests.
  ///
  /// In en, this message translates to:
  /// **'Requests'**
  String get friendsTabRequests;

  /// No description provided for @friendsTabRequestsWithCount.
  ///
  /// In en, this message translates to:
  /// **'Requests · {count}'**
  String friendsTabRequestsWithCount(num count);

  /// No description provided for @friendsTabYourFriendsCount.
  ///
  /// In en, this message translates to:
  /// **'Your friends ({count})'**
  String friendsTabYourFriendsCount(num count);

  /// No description provided for @friendsCaughtUpTitle.
  ///
  /// In en, this message translates to:
  /// **'You are all caught up'**
  String get friendsCaughtUpTitle;

  /// No description provided for @friendsCaughtUpBody.
  ///
  /// In en, this message translates to:
  /// **'Incoming friend requests appear here.'**
  String get friendsCaughtUpBody;

  /// No description provided for @friendRequestStubTitle.
  ///
  /// In en, this message translates to:
  /// **'Friend request'**
  String get friendRequestStubTitle;

  /// No description provided for @friendRequestWantsConnect.
  ///
  /// In en, this message translates to:
  /// **'Wants to connect'**
  String get friendRequestWantsConnect;

  /// No description provided for @friendsDecline.
  ///
  /// In en, this message translates to:
  /// **'Decline'**
  String get friendsDecline;

  /// No description provided for @friendsAccept.
  ///
  /// In en, this message translates to:
  /// **'Accept'**
  String get friendsAccept;

  /// No description provided for @friendsNoFriendsYetTitle.
  ///
  /// In en, this message translates to:
  /// **'No friends yet'**
  String get friendsNoFriendsYetTitle;

  /// No description provided for @friendsNoFriendsBody.
  ///
  /// In en, this message translates to:
  /// **'Send requests from profiles, or discover people below.'**
  String get friendsNoFriendsBody;

  /// No description provided for @friendsFindPeopleCta.
  ///
  /// In en, this message translates to:
  /// **'Find people'**
  String get friendsFindPeopleCta;

  /// No description provided for @friendsCouldNotLoad.
  ///
  /// In en, this message translates to:
  /// **'Could not load friends'**
  String get friendsCouldNotLoad;

  /// No description provided for @friendsSinceLine.
  ///
  /// In en, this message translates to:
  /// **'Friends since {date}'**
  String friendsSinceLine(Object date);

  /// No description provided for @dashboardLifeInNumbers.
  ///
  /// In en, this message translates to:
  /// **'Life in Numbers'**
  String get dashboardLifeInNumbers;

  /// No description provided for @dashboardYourLifeHeadline.
  ///
  /// In en, this message translates to:
  /// **'Your life, right now'**
  String get dashboardYourLifeHeadline;

  /// No description provided for @dashboardFriendsSinceLine.
  ///
  /// In en, this message translates to:
  /// **'{date} · Tap to view profile'**
  String dashboardFriendsSinceLine(Object date);

  /// No description provided for @addMilestoneTitle.
  ///
  /// In en, this message translates to:
  /// **'New milestone'**
  String get addMilestoneTitle;

  /// No description provided for @addMilestoneLead.
  ///
  /// In en, this message translates to:
  /// **'Capture a moment that mattered — you can edit this later from your timeline.'**
  String get addMilestoneLead;

  /// No description provided for @addMilestoneSectionDetails.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get addMilestoneSectionDetails;

  /// No description provided for @addMilestoneSectionDetailsHint.
  ///
  /// In en, this message translates to:
  /// **'A clear title helps your future self remember the moment.'**
  String get addMilestoneSectionDetailsHint;

  /// No description provided for @addMilestoneTitleLabel.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get addMilestoneTitleLabel;

  /// No description provided for @addMilestoneTitleHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Finished my thesis'**
  String get addMilestoneTitleHint;

  /// No description provided for @addMilestoneTitleError.
  ///
  /// In en, this message translates to:
  /// **'Add a title to save this milestone'**
  String get addMilestoneTitleError;

  /// No description provided for @addMilestoneDescLabel.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get addMilestoneDescLabel;

  /// No description provided for @addMilestoneDescHint.
  ///
  /// In en, this message translates to:
  /// **'Optional — what happened, where, who was there?'**
  String get addMilestoneDescHint;

  /// No description provided for @addMilestoneWhenTitle.
  ///
  /// In en, this message translates to:
  /// **'When did it happen?'**
  String get addMilestoneWhenTitle;

  /// No description provided for @addMilestoneToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get addMilestoneToday;

  /// No description provided for @addMilestoneYesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get addMilestoneYesterday;

  /// No description provided for @addMilestoneTomorrow.
  ///
  /// In en, this message translates to:
  /// **'Tomorrow'**
  String get addMilestoneTomorrow;

  /// No description provided for @addMilestonePickDateHint.
  ///
  /// In en, this message translates to:
  /// **'Dates can be in the future (e.g. an upcoming milestone).'**
  String get addMilestonePickDateHint;

  /// No description provided for @addMilestoneSectionCategory.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get addMilestoneSectionCategory;

  /// No description provided for @addMilestoneSectionCategoryHint.
  ///
  /// In en, this message translates to:
  /// **'Pick what fits best — it only affects how the entry is grouped.'**
  String get addMilestoneSectionCategoryHint;

  /// No description provided for @addMilestoneCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get addMilestoneCancel;

  /// No description provided for @addMilestoneSave.
  ///
  /// In en, this message translates to:
  /// **'Save milestone'**
  String get addMilestoneSave;

  /// No description provided for @searchScreenHint.
  ///
  /// In en, this message translates to:
  /// **'Search username'**
  String get searchScreenHint;

  /// No description provided for @searchScreenTitleFallback.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get searchScreenTitleFallback;

  /// No description provided for @otherUserProfileTitle.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get otherUserProfileTitle;

  /// No description provided for @userNotFound.
  ///
  /// In en, this message translates to:
  /// **'User not found'**
  String get userNotFound;

  /// No description provided for @friendDashboardTitle.
  ///
  /// In en, this message translates to:
  /// **'Dashboard'**
  String get friendDashboardTitle;

  /// No description provided for @friendMilestonesTitle.
  ///
  /// In en, this message translates to:
  /// **'Milestones'**
  String get friendMilestonesTitle;

  /// No description provided for @friendMilestonesPrivate.
  ///
  /// In en, this message translates to:
  /// **'Milestones are private for this friend.'**
  String get friendMilestonesPrivate;

  /// No description provided for @friendMilestonesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Their milestones, year by year.'**
  String get friendMilestonesSubtitle;

  /// No description provided for @friendNoMilestonesYet.
  ///
  /// In en, this message translates to:
  /// **'No milestones yet.'**
  String get friendNoMilestonesYet;

  /// No description provided for @friendTheirLifeHero.
  ///
  /// In en, this message translates to:
  /// **'Their life, right now'**
  String get friendTheirLifeHero;

  /// No description provided for @lifeMetricsUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Life metrics are not available for this profile.'**
  String get lifeMetricsUnavailable;

  /// No description provided for @editProfileSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get editProfileSave;

  /// No description provided for @editProfileDisplayNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Display name'**
  String get editProfileDisplayNameLabel;

  /// No description provided for @editProfileBioLabel.
  ///
  /// In en, this message translates to:
  /// **'Bio'**
  String get editProfileBioLabel;

  /// No description provided for @profilePrivacyTitle.
  ///
  /// In en, this message translates to:
  /// **'Privacy'**
  String get profilePrivacyTitle;

  /// No description provided for @privacyToggleStatsFriends.
  ///
  /// In en, this message translates to:
  /// **'Show life stats to friends'**
  String get privacyToggleStatsFriends;

  /// No description provided for @privacyToggleHabitsFriends.
  ///
  /// In en, this message translates to:
  /// **'Show habits to friends'**
  String get privacyToggleHabitsFriends;

  /// No description provided for @privacyToggleMilestonesFriends.
  ///
  /// In en, this message translates to:
  /// **'Show milestones to friends'**
  String get privacyToggleMilestonesFriends;

  /// No description provided for @friendRequestFrom.
  ///
  /// In en, this message translates to:
  /// **'From {name}'**
  String friendRequestFrom(Object name);

  /// No description provided for @milestoneCategoryEducation.
  ///
  /// In en, this message translates to:
  /// **'Education'**
  String get milestoneCategoryEducation;

  /// No description provided for @milestoneCategoryCareer.
  ///
  /// In en, this message translates to:
  /// **'Career'**
  String get milestoneCategoryCareer;

  /// No description provided for @milestoneCategoryRelationship.
  ///
  /// In en, this message translates to:
  /// **'Relationship'**
  String get milestoneCategoryRelationship;

  /// No description provided for @milestoneCategoryTravel.
  ///
  /// In en, this message translates to:
  /// **'Travel'**
  String get milestoneCategoryTravel;

  /// No description provided for @milestoneCategoryHealth.
  ///
  /// In en, this message translates to:
  /// **'Health'**
  String get milestoneCategoryHealth;

  /// No description provided for @milestoneCategoryPersonal.
  ///
  /// In en, this message translates to:
  /// **'Personal'**
  String get milestoneCategoryPersonal;

  /// No description provided for @milestoneCategoryOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get milestoneCategoryOther;

  /// No description provided for @dashboardNoData.
  ///
  /// In en, this message translates to:
  /// **'No data'**
  String get dashboardNoData;

  /// No description provided for @dashboardStatDaysLived.
  ///
  /// In en, this message translates to:
  /// **'Days lived'**
  String get dashboardStatDaysLived;

  /// No description provided for @dashboardStatWeeksLived.
  ///
  /// In en, this message translates to:
  /// **'Weeks lived'**
  String get dashboardStatWeeksLived;

  /// No description provided for @dashboardStatSleepYearsApprox.
  ///
  /// In en, this message translates to:
  /// **'~ Years sleeping (8h/day)'**
  String get dashboardStatSleepYearsApprox;

  /// No description provided for @dashboardStatHeartbeatsApprox.
  ///
  /// In en, this message translates to:
  /// **'~ Heartbeats'**
  String get dashboardStatHeartbeatsApprox;

  /// No description provided for @dashboardStatBreathsApprox.
  ///
  /// In en, this message translates to:
  /// **'~ Breaths'**
  String get dashboardStatBreathsApprox;

  /// No description provided for @dashboardStatLifeProgressPercent.
  ///
  /// In en, this message translates to:
  /// **'Life progress'**
  String get dashboardStatLifeProgressPercent;

  /// No description provided for @dashboardLifeProgressSubtitle.
  ///
  /// In en, this message translates to:
  /// **'{percent}% of an assumed 80-year arc'**
  String dashboardLifeProgressSubtitle(Object percent);

  /// No description provided for @ageCounterYearsShort.
  ///
  /// In en, this message translates to:
  /// **'y'**
  String get ageCounterYearsShort;

  /// No description provided for @ageCounterMonthsShort.
  ///
  /// In en, this message translates to:
  /// **'mo'**
  String get ageCounterMonthsShort;

  /// No description provided for @ageCounterCalendarNote.
  ///
  /// In en, this message translates to:
  /// **'(calendar)'**
  String get ageCounterCalendarNote;

  /// No description provided for @ageCounterSinceBirthdayLine.
  ///
  /// In en, this message translates to:
  /// **'{years} y · {months} mo · since birthday'**
  String ageCounterSinceBirthdayLine(Object years, Object months);

  /// No description provided for @lifeCalendarBirthDateMissing.
  ///
  /// In en, this message translates to:
  /// **'Birth date missing'**
  String get lifeCalendarBirthDateMissing;

  /// No description provided for @lifeCalendarTitle.
  ///
  /// In en, this message translates to:
  /// **'Life calendar'**
  String get lifeCalendarTitle;

  /// No description provided for @lifeCalendarIntro.
  ///
  /// In en, this message translates to:
  /// **'Each square is one week of your life. Scroll to move through the years, then tap a week to tag how it felt.'**
  String get lifeCalendarIntro;

  /// No description provided for @lifeCalendarMoodLegend.
  ///
  /// In en, this message translates to:
  /// **'Mood legend'**
  String get lifeCalendarMoodLegend;

  /// No description provided for @lifeCalendarMoodProductive.
  ///
  /// In en, this message translates to:
  /// **'Productive'**
  String get lifeCalendarMoodProductive;

  /// No description provided for @lifeCalendarMoodHappy.
  ///
  /// In en, this message translates to:
  /// **'Happy'**
  String get lifeCalendarMoodHappy;

  /// No description provided for @lifeCalendarMoodHard.
  ///
  /// In en, this message translates to:
  /// **'Hard'**
  String get lifeCalendarMoodHard;

  /// No description provided for @lifeCalendarMoodTravel.
  ///
  /// In en, this message translates to:
  /// **'Travel'**
  String get lifeCalendarMoodTravel;

  /// No description provided for @lifeCalendarMoodEmptyChip.
  ///
  /// In en, this message translates to:
  /// **'Empty'**
  String get lifeCalendarMoodEmptyChip;

  /// No description provided for @lifeCalendarMoodUntagged.
  ///
  /// In en, this message translates to:
  /// **'Untagged'**
  String get lifeCalendarMoodUntagged;

  /// No description provided for @lifeCalendarWeekHeader.
  ///
  /// In en, this message translates to:
  /// **'Week {weekNumber} · {year}'**
  String lifeCalendarWeekHeader(Object weekNumber, Object year);

  /// No description provided for @lifeCalendarWeekFeelPrompt.
  ///
  /// In en, this message translates to:
  /// **'How did this week feel?'**
  String get lifeCalendarWeekFeelPrompt;

  /// No description provided for @lifeCalendarSaveWeek.
  ///
  /// In en, this message translates to:
  /// **'Save week'**
  String get lifeCalendarSaveWeek;

  /// No description provided for @lifeCalendarWeekNoteOptional.
  ///
  /// In en, this message translates to:
  /// **'Optional note'**
  String get lifeCalendarWeekNoteOptional;

  /// No description provided for @authWelcomeTitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome'**
  String get authWelcomeTitle;

  /// No description provided for @authSignInSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in with your email and password.'**
  String get authSignInSubtitle;

  /// No description provided for @authEmailLabel.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get authEmailLabel;

  /// No description provided for @authPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get authPasswordLabel;

  /// No description provided for @authSignInButton.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get authSignInButton;

  /// No description provided for @authCreateAccountCta.
  ///
  /// In en, this message translates to:
  /// **'Create account'**
  String get authCreateAccountCta;

  /// No description provided for @authRegisterTitle.
  ///
  /// In en, this message translates to:
  /// **'Create account'**
  String get authRegisterTitle;

  /// No description provided for @authRegisterSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Use email and password (min. 6 characters).'**
  String get authRegisterSubtitle;

  /// No description provided for @authRegisterButton.
  ///
  /// In en, this message translates to:
  /// **'Register'**
  String get authRegisterButton;

  /// No description provided for @authEmailHint.
  ///
  /// In en, this message translates to:
  /// **'you@example.com'**
  String get authEmailHint;

  /// No description provided for @authLoginErrorFallback.
  ///
  /// In en, this message translates to:
  /// **'Login error'**
  String get authLoginErrorFallback;

  /// No description provided for @authRegisterErrorFallback.
  ///
  /// In en, this message translates to:
  /// **'Registration error'**
  String get authRegisterErrorFallback;

  /// No description provided for @onboardingHeroStep0.
  ///
  /// In en, this message translates to:
  /// **'Life in Numbers'**
  String get onboardingHeroStep0;

  /// No description provided for @onboardingHeroStep1.
  ///
  /// In en, this message translates to:
  /// **'Your profile'**
  String get onboardingHeroStep1;

  /// No description provided for @onboardingSubtitleStep0.
  ///
  /// In en, this message translates to:
  /// **'When were you born? We turn your lifespan into something you can see.'**
  String get onboardingSubtitleStep0;

  /// No description provided for @onboardingSubtitleStep1.
  ///
  /// In en, this message translates to:
  /// **'Pick a unique username and how others see you.'**
  String get onboardingSubtitleStep1;

  /// No description provided for @onboardingContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get onboardingContinue;

  /// No description provided for @onboardingUsernameLabel.
  ///
  /// In en, this message translates to:
  /// **'Username'**
  String get onboardingUsernameLabel;

  /// No description provided for @onboardingUsernameHint.
  ///
  /// In en, this message translates to:
  /// **'your_name'**
  String get onboardingUsernameHint;

  /// No description provided for @onboardingDisplayNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Display name'**
  String get onboardingDisplayNameLabel;

  /// No description provided for @onboardingDisplayNameHint.
  ///
  /// In en, this message translates to:
  /// **'Alex'**
  String get onboardingDisplayNameHint;

  /// No description provided for @onboardingBioLabel.
  ///
  /// In en, this message translates to:
  /// **'Bio (optional)'**
  String get onboardingBioLabel;

  /// No description provided for @onboardingBioHint.
  ///
  /// In en, this message translates to:
  /// **'A few words about you'**
  String get onboardingBioHint;

  /// No description provided for @onboardingBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get onboardingBack;

  /// No description provided for @onboardingStart.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get onboardingStart;

  /// No description provided for @onboardingErrorUsernameMinLength.
  ///
  /// In en, this message translates to:
  /// **'Username must be at least 3 characters'**
  String get onboardingErrorUsernameMinLength;

  /// No description provided for @onboardingErrorUsernameChars.
  ///
  /// In en, this message translates to:
  /// **'Letters, numbers, and underscore only'**
  String get onboardingErrorUsernameChars;

  /// No description provided for @onboardingErrorDisplayNameEmpty.
  ///
  /// In en, this message translates to:
  /// **'Add a display name'**
  String get onboardingErrorDisplayNameEmpty;

  /// No description provided for @onboardingErrorNotSignedIn.
  ///
  /// In en, this message translates to:
  /// **'Not signed in'**
  String get onboardingErrorNotSignedIn;

  /// No description provided for @onboardingErrorUsernameTaken.
  ///
  /// In en, this message translates to:
  /// **'Username is taken'**
  String get onboardingErrorUsernameTaken;

  /// No description provided for @otherUserAddFriend.
  ///
  /// In en, this message translates to:
  /// **'Add friend'**
  String get otherUserAddFriend;

  /// No description provided for @otherUserFriendRequestSent.
  ///
  /// In en, this message translates to:
  /// **'Friend request sent'**
  String get otherUserFriendRequestSent;

  /// No description provided for @otherUserMemberFallback.
  ///
  /// In en, this message translates to:
  /// **'Member'**
  String get otherUserMemberFallback;
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['en', 'ru', 'uz'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'ru':
      return AppLocalizationsRu();
    case 'uz':
      return AppLocalizationsUz();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
