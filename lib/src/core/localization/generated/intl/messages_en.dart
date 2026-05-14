// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a en locale. All the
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
  String get localeName => 'en';

  static String m0(years, months) => "${years} y · ${months} mo · since birthday";

  static String m1(count) => "${Intl.plural(count, one: '1', other: '${count}')}";

  static String m2(title) => "${title} (coming soon)";

  static String m3(error) => "Page not found: ${error}";

  static String m4(date) => "${date} · Tap to view profile";

  static String m5(percent) => "${percent}% of an assumed 80-year arc";

  static String m6(name) => "From ${name}";

  static String m7(date) => "Friends since ${date}";

  static String m8(count) => "Requests · ${count}";

  static String m9(count) => "Your friends (${count})";

  static String m10(weekNumber, year) => "Week ${weekNumber} · ${year}";

  static String m11(count) => "${Intl.plural(count, one: '1 milestone', other: '${count} milestones')}";

  static String m12(count) => "${Intl.plural(count, one: '1 year', other: '${count} years')}";

  static String m13(title) => "This cannot be undone. \"${title}\" will be permanently removed.";

  static String m14(count) => "${Intl.plural(count, one: '1 moment', other: '${count} moments')}";

  static String m15(time) => "Resend in ${time}";

  static String m16(phone) => "Enter the code sent to ${phone}";

  static String m17(count) => "${Intl.plural(count, one: '1 connection', other: '${count} connections')}";

  static String m18(count) => "${Intl.plural(count, one: '1 friend', other: '${count} friends')}";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "addMilestoneCancel": MessageLookupByLibrary.simpleMessage("Cancel"),
    "addMilestoneDescHint": MessageLookupByLibrary.simpleMessage("Optional — what happened, where, who was there?"),
    "addMilestoneDescLabel": MessageLookupByLibrary.simpleMessage("Description"),
    "addMilestoneLead": MessageLookupByLibrary.simpleMessage(
      "Capture a moment that mattered — you can edit this later from your timeline.",
    ),
    "addMilestonePickDateHint": MessageLookupByLibrary.simpleMessage(
      "Dates can be in the future (e.g. an upcoming milestone).",
    ),
    "addMilestoneSave": MessageLookupByLibrary.simpleMessage("Save milestone"),
    "addMilestoneSectionCategory": MessageLookupByLibrary.simpleMessage("Category"),
    "addMilestoneSectionCategoryHint": MessageLookupByLibrary.simpleMessage(
      "Pick what fits best — it only affects how the entry is grouped.",
    ),
    "addMilestoneSectionDetails": MessageLookupByLibrary.simpleMessage("Details"),
    "addMilestoneSectionDetailsHint": MessageLookupByLibrary.simpleMessage(
      "A clear title helps your future self remember the moment.",
    ),
    "addMilestoneTitle": MessageLookupByLibrary.simpleMessage("New milestone"),
    "addMilestoneTitleError": MessageLookupByLibrary.simpleMessage("Add a title to save this milestone"),
    "addMilestoneTitleHint": MessageLookupByLibrary.simpleMessage("e.g. Finished my thesis"),
    "addMilestoneTitleLabel": MessageLookupByLibrary.simpleMessage("Title"),
    "addMilestoneToday": MessageLookupByLibrary.simpleMessage("Today"),
    "addMilestoneTomorrow": MessageLookupByLibrary.simpleMessage("Tomorrow"),
    "addMilestoneWhenTitle": MessageLookupByLibrary.simpleMessage("When did it happen?"),
    "addMilestoneYesterday": MessageLookupByLibrary.simpleMessage("Yesterday"),
    "ageCounterCalendarNote": MessageLookupByLibrary.simpleMessage("(calendar)"),
    "ageCounterMonthsShort": MessageLookupByLibrary.simpleMessage("mo"),
    "ageCounterSinceBirthdayLine": m0,
    "ageCounterYearsShort": MessageLookupByLibrary.simpleMessage("y"),
    "authCreateAccountCta": MessageLookupByLibrary.simpleMessage("Create account"),
    "authEmailHint": MessageLookupByLibrary.simpleMessage("you@example.com"),
    "authEmailLabel": MessageLookupByLibrary.simpleMessage("Email"),
    "authLoginErrorFallback": MessageLookupByLibrary.simpleMessage("Login error"),
    "authPasswordLabel": MessageLookupByLibrary.simpleMessage("Password"),
    "authRegisterButton": MessageLookupByLibrary.simpleMessage("Register"),
    "authRegisterErrorFallback": MessageLookupByLibrary.simpleMessage("Registration error"),
    "authRegisterSubtitle": MessageLookupByLibrary.simpleMessage("Use email and password (min. 6 characters)."),
    "authRegisterTitle": MessageLookupByLibrary.simpleMessage("Create account"),
    "authSignInButton": MessageLookupByLibrary.simpleMessage("Sign in"),
    "authSignInSubtitle": MessageLookupByLibrary.simpleMessage("Sign in with your email and password."),
    "authWelcomeTitle": MessageLookupByLibrary.simpleMessage("Welcome"),
    "chatInputHint": MessageLookupByLibrary.simpleMessage("Type a message…"),
    "chatListEmpty": MessageLookupByLibrary.simpleMessage("No conversations yet"),
    "chatListEmptyHint": MessageLookupByLibrary.simpleMessage("Message a friend from their profile."),
    "chatLoadingOlder": MessageLookupByLibrary.simpleMessage("Loading earlier messages…"),
    "chatNotFriends": MessageLookupByLibrary.simpleMessage("You must be friends to chat."),
    "chatSendTooltip": MessageLookupByLibrary.simpleMessage("Send"),
    "chatTimeJustNow": MessageLookupByLibrary.simpleMessage("Now"),
    "chatTimeYesterday": MessageLookupByLibrary.simpleMessage("Yesterday"),
    "chatTitle": MessageLookupByLibrary.simpleMessage("Chats"),
    "chatUnreadBadge": m1,
    "comingSoonWithTitle": m2,
    "commonCancel": MessageLookupByLibrary.simpleMessage("Cancel"),
    "commonClose": MessageLookupByLibrary.simpleMessage("Close"),
    "commonError": MessageLookupByLibrary.simpleMessage("Error"),
    "commonErrorGeneric": MessageLookupByLibrary.simpleMessage("Error"),
    "commonInvalidOtpRequest": MessageLookupByLibrary.simpleMessage("Invalid OTP request"),
    "commonLoadError": MessageLookupByLibrary.simpleMessage("Failed to load"),
    "commonLoading": MessageLookupByLibrary.simpleMessage("Loading"),
    "commonNo": MessageLookupByLibrary.simpleMessage("No"),
    "commonPageNotFound": m3,
    "commonRetry": MessageLookupByLibrary.simpleMessage("Retry"),
    "commonSomethingWrong": MessageLookupByLibrary.simpleMessage("Something went wrong"),
    "commonYes": MessageLookupByLibrary.simpleMessage("Yes"),
    "dashboardFriendsSinceLine": m4,
    "dashboardLifeInNumbers": MessageLookupByLibrary.simpleMessage("Life in Numbers"),
    "dashboardLifeProgressSubtitle": m5,
    "dashboardNoData": MessageLookupByLibrary.simpleMessage("No data"),
    "dashboardStatBreathsApprox": MessageLookupByLibrary.simpleMessage("~ Breaths"),
    "dashboardStatDaysLived": MessageLookupByLibrary.simpleMessage("Days lived"),
    "dashboardStatHeartbeatsApprox": MessageLookupByLibrary.simpleMessage("~ Heartbeats"),
    "dashboardStatLifeProgressPercent": MessageLookupByLibrary.simpleMessage("Life progress"),
    "dashboardStatSleepYearsApprox": MessageLookupByLibrary.simpleMessage("~ Years sleeping (8h/day)"),
    "dashboardStatWeeksLived": MessageLookupByLibrary.simpleMessage("Weeks lived"),
    "dashboardYourLifeHeadline": MessageLookupByLibrary.simpleMessage("Your life, right now"),
    "editProfileBioLabel": MessageLookupByLibrary.simpleMessage("Bio"),
    "editProfileDisplayNameLabel": MessageLookupByLibrary.simpleMessage("Display name"),
    "editProfileSave": MessageLookupByLibrary.simpleMessage("Save"),
    "friendDashboardTitle": MessageLookupByLibrary.simpleMessage("Dashboard"),
    "friendMilestonesPrivate": MessageLookupByLibrary.simpleMessage("Milestones are private for this friend."),
    "friendMilestonesSubtitle": MessageLookupByLibrary.simpleMessage("Their milestones, year by year."),
    "friendMilestonesTitle": MessageLookupByLibrary.simpleMessage("Milestones"),
    "friendNoMilestonesYet": MessageLookupByLibrary.simpleMessage("No milestones yet."),
    "friendRequestFrom": m6,
    "friendRequestStubTitle": MessageLookupByLibrary.simpleMessage("Friend request"),
    "friendRequestWantsConnect": MessageLookupByLibrary.simpleMessage("Wants to connect"),
    "friendTheirLifeHero": MessageLookupByLibrary.simpleMessage("Their life, right now"),
    "friendsAccept": MessageLookupByLibrary.simpleMessage("Accept"),
    "friendsCaughtUpBody": MessageLookupByLibrary.simpleMessage("Incoming friend requests appear here."),
    "friendsCaughtUpTitle": MessageLookupByLibrary.simpleMessage("You are all caught up"),
    "friendsCouldNotLoad": MessageLookupByLibrary.simpleMessage("Could not load friends"),
    "friendsDecline": MessageLookupByLibrary.simpleMessage("Decline"),
    "friendsFindPeopleCta": MessageLookupByLibrary.simpleMessage("Find people"),
    "friendsFindPeopleTooltip": MessageLookupByLibrary.simpleMessage("Find people"),
    "friendsNoFriendsBody": MessageLookupByLibrary.simpleMessage(
      "Send requests from profiles, or discover people below.",
    ),
    "friendsNoFriendsYetTitle": MessageLookupByLibrary.simpleMessage("No friends yet"),
    "friendsOpenChatTooltip": MessageLookupByLibrary.simpleMessage("Chat"),
    "friendsSinceLine": m7,
    "friendsTabRequests": MessageLookupByLibrary.simpleMessage("Requests"),
    "friendsTabRequestsWithCount": m8,
    "friendsTabYourFriendsCount": m9,
    "friendsTitle": MessageLookupByLibrary.simpleMessage("Friends"),
    "homeAllButton": MessageLookupByLibrary.simpleMessage("All"),
    "homeAllClasses": MessageLookupByLibrary.simpleMessage("All classes"),
    "homeAllLessons": MessageLookupByLibrary.simpleMessage("All lessons"),
    "homeLessonStatusCompleted": MessageLookupByLibrary.simpleMessage("Completed"),
    "homeLessonStatusNow": MessageLookupByLibrary.simpleMessage("Now"),
    "homeLessonStatusUpcoming": MessageLookupByLibrary.simpleMessage("Upcoming"),
    "homeLoadError": MessageLookupByLibrary.simpleMessage("Failed to load"),
    "homeMyClassesSectionTitle": MessageLookupByLibrary.simpleMessage("My classes"),
    "homeNotifications": MessageLookupByLibrary.simpleMessage("Notifications"),
    "homeRetryButton": MessageLookupByLibrary.simpleMessage("Retry"),
    "homeTitle": MessageLookupByLibrary.simpleMessage("Home"),
    "homeTodayLessonsSectionTitle": MessageLookupByLibrary.simpleMessage("Lessons today"),
    "journalTitle": MessageLookupByLibrary.simpleMessage("Journal"),
    "lifeCalendarBirthDateMissing": MessageLookupByLibrary.simpleMessage("Birth date missing"),
    "lifeCalendarIntro": MessageLookupByLibrary.simpleMessage(
      "Each square is one week of your life. Scroll to move through the years, then tap a week to tag how it felt.",
    ),
    "lifeCalendarMoodEmptyChip": MessageLookupByLibrary.simpleMessage("Empty"),
    "lifeCalendarMoodHappy": MessageLookupByLibrary.simpleMessage("Happy"),
    "lifeCalendarMoodHard": MessageLookupByLibrary.simpleMessage("Hard"),
    "lifeCalendarMoodLegend": MessageLookupByLibrary.simpleMessage("Mood legend"),
    "lifeCalendarMoodProductive": MessageLookupByLibrary.simpleMessage("Productive"),
    "lifeCalendarMoodTravel": MessageLookupByLibrary.simpleMessage("Travel"),
    "lifeCalendarMoodUntagged": MessageLookupByLibrary.simpleMessage("Untagged"),
    "lifeCalendarSaveWeek": MessageLookupByLibrary.simpleMessage("Save week"),
    "lifeCalendarTitle": MessageLookupByLibrary.simpleMessage("Life calendar"),
    "lifeCalendarWeekFeelPrompt": MessageLookupByLibrary.simpleMessage("How did this week feel?"),
    "lifeCalendarWeekHeader": m10,
    "lifeCalendarWeekNoteOptional": MessageLookupByLibrary.simpleMessage("Optional note"),
    "lifeMetricsUnavailable": MessageLookupByLibrary.simpleMessage("Life metrics are not available for this profile."),
    "loginAgreementMiddle": MessageLookupByLibrary.simpleMessage(" and "),
    "loginAgreementPrefix": MessageLookupByLibrary.simpleMessage("By continuing, you agree to the "),
    "loginAgreementPrivacyPolicy": MessageLookupByLibrary.simpleMessage("Privacy Policy"),
    "loginAgreementSuffix": MessageLookupByLibrary.simpleMessage("."),
    "loginAgreementTerms": MessageLookupByLibrary.simpleMessage("Terms of Service"),
    "loginContinueButton": MessageLookupByLibrary.simpleMessage("Continue"),
    "loginLanguageEnglish": MessageLookupByLibrary.simpleMessage("English"),
    "loginLanguageRussian": MessageLookupByLibrary.simpleMessage("Русский"),
    "loginLanguageSheetSelectButton": MessageLookupByLibrary.simpleMessage("Select"),
    "loginLanguageSheetTitle": MessageLookupByLibrary.simpleMessage("Choose language"),
    "loginLanguageUzbek": MessageLookupByLibrary.simpleMessage("O‘zbekcha"),
    "loginPhoneHint": MessageLookupByLibrary.simpleMessage("99 123 45 67"),
    "loginPhoneLabel": MessageLookupByLibrary.simpleMessage("Phone number"),
    "loginPhoneNotFoundError": MessageLookupByLibrary.simpleMessage("Phone number not found"),
    "loginPhonePrefix": MessageLookupByLibrary.simpleMessage("+998"),
    "loginRegistrationSubtitle": MessageLookupByLibrary.simpleMessage("Enter your phone number to continue"),
    "loginRegistrationTitle": MessageLookupByLibrary.simpleMessage("Sign in"),
    "mainNavChats": MessageLookupByLibrary.simpleMessage("Chats"),
    "mainNavHome": MessageLookupByLibrary.simpleMessage("Home"),
    "mainNavJournal": MessageLookupByLibrary.simpleMessage("Journal"),
    "mainNavProfile": MessageLookupByLibrary.simpleMessage("Profile"),
    "milestoneCategoryCareer": MessageLookupByLibrary.simpleMessage("Career"),
    "milestoneCategoryEducation": MessageLookupByLibrary.simpleMessage("Education"),
    "milestoneCategoryHealth": MessageLookupByLibrary.simpleMessage("Health"),
    "milestoneCategoryOther": MessageLookupByLibrary.simpleMessage("Other"),
    "milestoneCategoryPersonal": MessageLookupByLibrary.simpleMessage("Personal"),
    "milestoneCategoryRelationship": MessageLookupByLibrary.simpleMessage("Relationship"),
    "milestoneCategoryTravel": MessageLookupByLibrary.simpleMessage("Travel"),
    "milestoneSummaryMilestonesPart": m11,
    "milestoneSummarySeparator": MessageLookupByLibrary.simpleMessage(" · "),
    "milestoneSummaryYearsPart": m12,
    "milestonesEmptyBodyHint": MessageLookupByLibrary.simpleMessage(
      "Record wins, milestones, and turning points — they build your story over time.",
    ),
    "milestonesEmptyPrimary": MessageLookupByLibrary.simpleMessage("Add milestone"),
    "milestonesEmptyTitle": MessageLookupByLibrary.simpleMessage("Nothing here yet"),
    "milestonesFabAdd": MessageLookupByLibrary.simpleMessage("Add"),
    "milestonesLoadFailedTitle": MessageLookupByLibrary.simpleMessage("Could not load milestones"),
    "milestonesRemoveBody": m13,
    "milestonesRemoveConfirm": MessageLookupByLibrary.simpleMessage("Remove"),
    "milestonesRemoveTitle": MessageLookupByLibrary.simpleMessage("Remove milestone?"),
    "milestonesTimelineSubtitle": MessageLookupByLibrary.simpleMessage("Your journey, year by year."),
    "milestonesTimelineTitle": MessageLookupByLibrary.simpleMessage("Milestones"),
    "milestonesYearMomentsLine": m14,
    "onboardingBack": MessageLookupByLibrary.simpleMessage("Back"),
    "onboardingBioHint": MessageLookupByLibrary.simpleMessage("A few words about you"),
    "onboardingBioLabel": MessageLookupByLibrary.simpleMessage("Bio (optional)"),
    "onboardingContinue": MessageLookupByLibrary.simpleMessage("Continue"),
    "onboardingDisplayNameHint": MessageLookupByLibrary.simpleMessage("Alex"),
    "onboardingDisplayNameLabel": MessageLookupByLibrary.simpleMessage("Display name"),
    "onboardingErrorDisplayNameEmpty": MessageLookupByLibrary.simpleMessage("Add a display name"),
    "onboardingErrorNotSignedIn": MessageLookupByLibrary.simpleMessage("Not signed in"),
    "onboardingErrorUsernameChars": MessageLookupByLibrary.simpleMessage("Letters, numbers, and underscore only"),
    "onboardingErrorUsernameMinLength": MessageLookupByLibrary.simpleMessage("Username must be at least 3 characters"),
    "onboardingErrorUsernameTaken": MessageLookupByLibrary.simpleMessage("Username is taken"),
    "onboardingHeroStep0": MessageLookupByLibrary.simpleMessage("Life in Numbers"),
    "onboardingHeroStep1": MessageLookupByLibrary.simpleMessage("Your profile"),
    "onboardingStart": MessageLookupByLibrary.simpleMessage("Start"),
    "onboardingSubtitleStep0": MessageLookupByLibrary.simpleMessage(
      "When were you born? We turn your lifespan into something you can see.",
    ),
    "onboardingSubtitleStep1": MessageLookupByLibrary.simpleMessage("Pick a unique username and how others see you."),
    "onboardingUsernameHint": MessageLookupByLibrary.simpleMessage("your_name"),
    "onboardingUsernameLabel": MessageLookupByLibrary.simpleMessage("Username"),
    "otherUserAddFriend": MessageLookupByLibrary.simpleMessage("Add friend"),
    "otherUserFriendRequestSent": MessageLookupByLibrary.simpleMessage("Friend request sent"),
    "otherUserMemberFallback": MessageLookupByLibrary.simpleMessage("Member"),
    "otherUserOpenChatTooltip": MessageLookupByLibrary.simpleMessage("Message"),
    "otherUserProfileTitle": MessageLookupByLibrary.simpleMessage("Profile"),
    "otpConfirmButton": MessageLookupByLibrary.simpleMessage("Confirm"),
    "otpGenericError": MessageLookupByLibrary.simpleMessage("Something went wrong. Try again."),
    "otpResendSms": MessageLookupByLibrary.simpleMessage("Resend SMS"),
    "otpResendSmsIn": m15,
    "otpSmsResent": MessageLookupByLibrary.simpleMessage("SMS code resent"),
    "otpSubtitle": m16,
    "otpTitle": MessageLookupByLibrary.simpleMessage("Verification"),
    "privacyToggleHabitsFriends": MessageLookupByLibrary.simpleMessage("Show habits to friends"),
    "privacyToggleMilestonesFriends": MessageLookupByLibrary.simpleMessage("Show milestones to friends"),
    "privacyToggleStatsFriends": MessageLookupByLibrary.simpleMessage("Show life stats to friends"),
    "profileAppearanceHint": MessageLookupByLibrary.simpleMessage(
      "Theme and language update instantly everywhere in the app.",
    ),
    "profileAvatarSheetCamera": MessageLookupByLibrary.simpleMessage("Take a photo"),
    "profileAvatarSheetDeletePhoto": MessageLookupByLibrary.simpleMessage("Delete photo"),
    "profileAvatarSheetGallery": MessageLookupByLibrary.simpleMessage("Upload from gallery"),
    "profileAvatarSheetSetPhoto": MessageLookupByLibrary.simpleMessage("Set photo"),
    "profileAvatarSheetTitle": MessageLookupByLibrary.simpleMessage("Avatar"),
    "profileBirthDateLabel": MessageLookupByLibrary.simpleMessage("Birth date"),
    "profileBirthDateNotSet": MessageLookupByLibrary.simpleMessage("Not set"),
    "profileBirthDateSubtitle": MessageLookupByLibrary.simpleMessage("Used for life stats"),
    "profileFriendsConnections": m17,
    "profileFriendsCountBadge": m18,
    "profileFriendsSubtitleEmpty": MessageLookupByLibrary.simpleMessage("Connect with people you know"),
    "profileFriendsTitle": MessageLookupByLibrary.simpleMessage("Friends"),
    "profileLanguageLabel": MessageLookupByLibrary.simpleMessage("Language"),
    "profileLanguageSheetHint": MessageLookupByLibrary.simpleMessage(
      "Drag the handle up for more room. Tap a language to switch immediately.",
    ),
    "profileLanguageSubtitleEn": MessageLookupByLibrary.simpleMessage("English interface"),
    "profileLanguageSubtitleRu": MessageLookupByLibrary.simpleMessage("Russian interface"),
    "profileLanguageSubtitleUz": MessageLookupByLibrary.simpleMessage("Uzbek interface"),
    "profileLanguageUpdated": MessageLookupByLibrary.simpleMessage("Language updated"),
    "profileLoadErrorSubtitle": MessageLookupByLibrary.simpleMessage("Pull to refresh or try again."),
    "profileLoadErrorTitle": MessageLookupByLibrary.simpleMessage("Could not load your profile"),
    "profileLogoutConfirmTitle": MessageLookupByLibrary.simpleMessage("Are you sure you want to log out?"),
    "profileMenuLogout": MessageLookupByLibrary.simpleMessage("Logout"),
    "profileMenuSettings": MessageLookupByLibrary.simpleMessage("Settings"),
    "profileMenuSupport": MessageLookupByLibrary.simpleMessage("Support"),
    "profileMenuTerms": MessageLookupByLibrary.simpleMessage("Terms of use"),
    "profileNavEditSubtitle": MessageLookupByLibrary.simpleMessage("Name, bio, and photo"),
    "profileNavEditTitle": MessageLookupByLibrary.simpleMessage("Edit profile"),
    "profileNavPrivacySubtitle": MessageLookupByLibrary.simpleMessage("Who can see your stats and activity"),
    "profileNavPrivacyTitle": MessageLookupByLibrary.simpleMessage("Privacy"),
    "profilePersonalDataAddressLabel": MessageLookupByLibrary.simpleMessage("Address"),
    "profilePersonalDataDobLabel": MessageLookupByLibrary.simpleMessage("Date of birth"),
    "profilePersonalDataGenderLabel": MessageLookupByLibrary.simpleMessage("Gender"),
    "profilePersonalDataIdLabel": MessageLookupByLibrary.simpleMessage("ID"),
    "profilePersonalDataPassportLabel": MessageLookupByLibrary.simpleMessage("Passport series and number"),
    "profilePersonalDataPhoneLabel": MessageLookupByLibrary.simpleMessage("Contact phone number"),
    "profilePersonalDataTitle": MessageLookupByLibrary.simpleMessage("Personal data"),
    "profilePrivacyTitle": MessageLookupByLibrary.simpleMessage("Privacy"),
    "profileSectionAccount": MessageLookupByLibrary.simpleMessage("Account"),
    "profileSectionAppearance": MessageLookupByLibrary.simpleMessage("Appearance"),
    "profileSectionSocial": MessageLookupByLibrary.simpleMessage("Social"),
    "profileSessionLabel": MessageLookupByLibrary.simpleMessage("Session"),
    "profileSupportTelegram": MessageLookupByLibrary.simpleMessage("Write via Telegram"),
    "profileThemeLabel": MessageLookupByLibrary.simpleMessage("Theme"),
    "profileThemeModeSubtitleDark": MessageLookupByLibrary.simpleMessage("Dimmed backgrounds, easier at night"),
    "profileThemeModeSubtitleLight": MessageLookupByLibrary.simpleMessage("Bright backgrounds and accents"),
    "profileThemeModeSubtitleSystem": MessageLookupByLibrary.simpleMessage("Matches your phone or tablet settings"),
    "profileTitle": MessageLookupByLibrary.simpleMessage("Profile"),
    "searchScreenHint": MessageLookupByLibrary.simpleMessage("Search username"),
    "searchScreenTitleFallback": MessageLookupByLibrary.simpleMessage("Search"),
    "settingsLanguageTitle": MessageLookupByLibrary.simpleMessage("Language"),
    "shellNavCalendar": MessageLookupByLibrary.simpleMessage("Calendar"),
    "shellNavChats": MessageLookupByLibrary.simpleMessage("Chats"),
    "shellNavDashboard": MessageLookupByLibrary.simpleMessage("Dashboard"),
    "shellNavMilestones": MessageLookupByLibrary.simpleMessage("Milestones"),
    "shellNavProfile": MessageLookupByLibrary.simpleMessage("Profile"),
    "themeModeDark": MessageLookupByLibrary.simpleMessage("Dark"),
    "themeModeLight": MessageLookupByLibrary.simpleMessage("Light"),
    "themeModeSystem": MessageLookupByLibrary.simpleMessage("System"),
    "userNotFound": MessageLookupByLibrary.simpleMessage("User not found"),
  };
}
