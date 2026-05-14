// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get loginLanguageSheetTitle => 'Choose language';

  @override
  String get loginLanguageSheetSelectButton => 'Select';

  @override
  String get loginLanguageRussian => 'Русский';

  @override
  String get loginLanguageUzbek => 'O‘zbekcha';

  @override
  String get loginLanguageEnglish => 'English';

  @override
  String get loginPhoneNotFoundError => 'Phone number not found';

  @override
  String get loginRegistrationTitle => 'Sign in';

  @override
  String get loginRegistrationSubtitle => 'Enter your phone number to continue';

  @override
  String get loginPhoneLabel => 'Phone number';

  @override
  String get loginPhoneHint => '99 123 45 67';

  @override
  String get loginPhonePrefix => '+998';

  @override
  String get loginContinueButton => 'Continue';

  @override
  String get loginAgreementPrefix => 'By continuing, you agree to the ';

  @override
  String get loginAgreementTerms => 'Terms of Service';

  @override
  String get loginAgreementMiddle => ' and ';

  @override
  String get loginAgreementPrivacyPolicy => 'Privacy Policy';

  @override
  String get loginAgreementSuffix => '.';

  @override
  String get otpGenericError => 'Something went wrong. Try again.';

  @override
  String get otpSmsResent => 'SMS code resent';

  @override
  String get otpTitle => 'Verification';

  @override
  String otpSubtitle(Object phone) {
    return 'Enter the code sent to $phone';
  }

  @override
  String get otpResendSms => 'Resend SMS';

  @override
  String otpResendSmsIn(Object time) {
    return 'Resend in $time';
  }

  @override
  String get otpConfirmButton => 'Confirm';

  @override
  String get homeTitle => 'Home';

  @override
  String get homeMyClassesSectionTitle => 'My classes';

  @override
  String get homeTodayLessonsSectionTitle => 'Lessons today';

  @override
  String get homeAllButton => 'All';

  @override
  String get homeLoadError => 'Failed to load';

  @override
  String get homeRetryButton => 'Retry';

  @override
  String get homeNotifications => 'Notifications';

  @override
  String get homeAllClasses => 'All classes';

  @override
  String get homeAllLessons => 'All lessons';

  @override
  String get homeLessonStatusCompleted => 'Completed';

  @override
  String get homeLessonStatusNow => 'Now';

  @override
  String get homeLessonStatusUpcoming => 'Upcoming';

  @override
  String get commonLoading => 'Loading';

  @override
  String get commonError => 'Error';

  @override
  String get commonLoadError => 'Failed to load';

  @override
  String get commonRetry => 'Retry';

  @override
  String commonPageNotFound(Object error) {
    return 'Page not found: $error';
  }

  @override
  String get commonInvalidOtpRequest => 'Invalid OTP request';

  @override
  String comingSoonWithTitle(Object title) {
    return '$title (coming soon)';
  }

  @override
  String get mainNavHome => 'Home';

  @override
  String get mainNavJournal => 'Journal';

  @override
  String get mainNavChats => 'Chats';

  @override
  String get mainNavProfile => 'Profile';

  @override
  String get journalTitle => 'Journal';

  @override
  String get chatTitle => 'Chats';

  @override
  String get chatListEmpty => 'No conversations yet';

  @override
  String get chatListEmptyHint => 'Message a friend from their profile.';

  @override
  String get chatInputHint => 'Type a message…';

  @override
  String get chatSendTooltip => 'Send';

  @override
  String get chatNotFriends => 'You must be friends to chat.';

  @override
  String chatUnreadBadge(num count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count', one: '1');
    return '$_temp0';
  }

  @override
  String get chatLoadingOlder => 'Loading earlier messages…';

  @override
  String get chatTimeJustNow => 'Now';

  @override
  String get chatTimeYesterday => 'Yesterday';

  @override
  String get otherUserOpenChatTooltip => 'Message';

  @override
  String get friendsOpenChatTooltip => 'Chat';

  @override
  String get profileTitle => 'Profile';

  @override
  String get profileMenuSettings => 'Settings';

  @override
  String get profileMenuTerms => 'Terms of use';

  @override
  String get profileMenuSupport => 'Support';

  @override
  String get profileSupportTelegram => 'Write via Telegram';

  @override
  String get profileMenuLogout => 'Logout';

  @override
  String get profileLogoutConfirmTitle => 'Are you sure you want to log out?';

  @override
  String get profilePersonalDataTitle => 'Personal data';

  @override
  String get profilePersonalDataIdLabel => 'ID';

  @override
  String get profilePersonalDataDobLabel => 'Date of birth';

  @override
  String get profilePersonalDataGenderLabel => 'Gender';

  @override
  String get profilePersonalDataPhoneLabel => 'Contact phone number';

  @override
  String get profilePersonalDataAddressLabel => 'Address';

  @override
  String get profilePersonalDataPassportLabel => 'Passport series and number';

  @override
  String get profileAvatarSheetTitle => 'Avatar';

  @override
  String get profileAvatarSheetGallery => 'Upload from gallery';

  @override
  String get profileAvatarSheetCamera => 'Take a photo';

  @override
  String get profileAvatarSheetSetPhoto => 'Set photo';

  @override
  String get profileAvatarSheetDeletePhoto => 'Delete photo';

  @override
  String get settingsLanguageTitle => 'Language';

  @override
  String get commonNo => 'No';

  @override
  String get commonYes => 'Yes';

  @override
  String get commonCancel => 'Cancel';

  @override
  String get commonClose => 'Close';

  @override
  String get commonErrorGeneric => 'Error';

  @override
  String get commonSomethingWrong => 'Something went wrong';

  @override
  String get shellNavDashboard => 'Dashboard';

  @override
  String get shellNavCalendar => 'Calendar';

  @override
  String get shellNavMilestones => 'Milestones';

  @override
  String get shellNavChats => 'Chats';

  @override
  String get shellNavProfile => 'Profile';

  @override
  String get profileSectionSocial => 'Social';

  @override
  String get profileSectionAccount => 'Account';

  @override
  String get profileSectionAppearance => 'Appearance';

  @override
  String get profileFriendsTitle => 'Friends';

  @override
  String get profileFriendsSubtitleEmpty => 'Connect with people you know';

  @override
  String profileFriendsConnections(num count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count connections', one: '1 connection');
    return '$_temp0';
  }

  @override
  String get profileNavEditTitle => 'Edit profile';

  @override
  String get profileNavEditSubtitle => 'Name, bio, and photo';

  @override
  String get profileNavPrivacyTitle => 'Privacy';

  @override
  String get profileNavPrivacySubtitle => 'Who can see your stats and activity';

  @override
  String get profileThemeLabel => 'Theme';

  @override
  String get themeModeSystem => 'System';

  @override
  String get themeModeLight => 'Light';

  @override
  String get themeModeDark => 'Dark';

  @override
  String get profileAppearanceHint => 'Theme and language update instantly everywhere in the app.';

  @override
  String get profileThemeModeSubtitleSystem => 'Matches your phone or tablet settings';

  @override
  String get profileThemeModeSubtitleLight => 'Bright backgrounds and accents';

  @override
  String get profileThemeModeSubtitleDark => 'Dimmed backgrounds, easier at night';

  @override
  String get profileLanguageLabel => 'Language';

  @override
  String get profileLanguageSheetHint => 'Drag the handle up for more room. Tap a language to switch immediately.';

  @override
  String get profileLanguageSubtitleEn => 'English interface';

  @override
  String get profileLanguageSubtitleRu => 'Russian interface';

  @override
  String get profileLanguageSubtitleUz => 'Uzbek interface';

  @override
  String get profileLanguageUpdated => 'Language updated';

  @override
  String get profileSessionLabel => 'Session';

  @override
  String get profileLoadErrorTitle => 'Could not load your profile';

  @override
  String get profileLoadErrorSubtitle => 'Pull to refresh or try again.';

  @override
  String get profileBirthDateLabel => 'Birth date';

  @override
  String get profileBirthDateSubtitle => 'Used for life stats';

  @override
  String get profileBirthDateNotSet => 'Not set';

  @override
  String profileFriendsCountBadge(num count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count friends', one: '1 friend');
    return '$_temp0';
  }

  @override
  String get milestonesTimelineTitle => 'Milestones';

  @override
  String get milestonesTimelineSubtitle => 'Your journey, year by year.';

  @override
  String get milestonesEmptyBodyHint =>
      'Record wins, milestones, and turning points — they build your story over time.';

  @override
  String get milestonesEmptyTitle => 'Nothing here yet';

  @override
  String get milestonesFabAdd => 'Add';

  @override
  String get milestonesEmptyPrimary => 'Add milestone';

  @override
  String milestoneSummaryMilestonesPart(num count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count milestones', one: '1 milestone');
    return '$_temp0';
  }

  @override
  String milestoneSummaryYearsPart(num count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count years', one: '1 year');
    return '$_temp0';
  }

  @override
  String get milestoneSummarySeparator => ' · ';

  @override
  String milestonesYearMomentsLine(num count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count moments', one: '1 moment');
    return '$_temp0';
  }

  @override
  String get milestonesRemoveTitle => 'Remove milestone?';

  @override
  String milestonesRemoveBody(Object title) {
    return 'This cannot be undone. \"$title\" will be permanently removed.';
  }

  @override
  String get milestonesRemoveConfirm => 'Remove';

  @override
  String get milestonesLoadFailedTitle => 'Could not load milestones';

  @override
  String get friendsTitle => 'Friends';

  @override
  String get friendsFindPeopleTooltip => 'Find people';

  @override
  String get friendsTabRequests => 'Requests';

  @override
  String friendsTabRequestsWithCount(num count) {
    return 'Requests · $count';
  }

  @override
  String friendsTabYourFriendsCount(num count) {
    return 'Your friends ($count)';
  }

  @override
  String get friendsCaughtUpTitle => 'You are all caught up';

  @override
  String get friendsCaughtUpBody => 'Incoming friend requests appear here.';

  @override
  String get friendRequestStubTitle => 'Friend request';

  @override
  String get friendRequestWantsConnect => 'Wants to connect';

  @override
  String get friendsDecline => 'Decline';

  @override
  String get friendsAccept => 'Accept';

  @override
  String get friendsNoFriendsYetTitle => 'No friends yet';

  @override
  String get friendsNoFriendsBody => 'Send requests from profiles, or discover people below.';

  @override
  String get friendsFindPeopleCta => 'Find people';

  @override
  String get friendsCouldNotLoad => 'Could not load friends';

  @override
  String friendsSinceLine(Object date) {
    return 'Friends since $date';
  }

  @override
  String get dashboardLifeInNumbers => 'Life in Numbers';

  @override
  String get dashboardYourLifeHeadline => 'Your life, right now';

  @override
  String dashboardFriendsSinceLine(Object date) {
    return '$date · Tap to view profile';
  }

  @override
  String get addMilestoneTitle => 'New milestone';

  @override
  String get addMilestoneLead => 'Capture a moment that mattered — you can edit this later from your timeline.';

  @override
  String get addMilestoneSectionDetails => 'Details';

  @override
  String get addMilestoneSectionDetailsHint => 'A clear title helps your future self remember the moment.';

  @override
  String get addMilestoneTitleLabel => 'Title';

  @override
  String get addMilestoneTitleHint => 'e.g. Finished my thesis';

  @override
  String get addMilestoneTitleError => 'Add a title to save this milestone';

  @override
  String get addMilestoneDescLabel => 'Description';

  @override
  String get addMilestoneDescHint => 'Optional — what happened, where, who was there?';

  @override
  String get addMilestoneWhenTitle => 'When did it happen?';

  @override
  String get addMilestoneToday => 'Today';

  @override
  String get addMilestoneYesterday => 'Yesterday';

  @override
  String get addMilestoneTomorrow => 'Tomorrow';

  @override
  String get addMilestonePickDateHint => 'Dates can be in the future (e.g. an upcoming milestone).';

  @override
  String get addMilestoneSectionCategory => 'Category';

  @override
  String get addMilestoneSectionCategoryHint => 'Pick what fits best — it only affects how the entry is grouped.';

  @override
  String get addMilestoneCancel => 'Cancel';

  @override
  String get addMilestoneSave => 'Save milestone';

  @override
  String get searchScreenHint => 'Search username';

  @override
  String get searchScreenTitleFallback => 'Search';

  @override
  String get otherUserProfileTitle => 'Profile';

  @override
  String get userNotFound => 'User not found';

  @override
  String get friendDashboardTitle => 'Dashboard';

  @override
  String get friendMilestonesTitle => 'Milestones';

  @override
  String get friendMilestonesPrivate => 'Milestones are private for this friend.';

  @override
  String get friendMilestonesSubtitle => 'Their milestones, year by year.';

  @override
  String get friendNoMilestonesYet => 'No milestones yet.';

  @override
  String get friendTheirLifeHero => 'Their life, right now';

  @override
  String get lifeMetricsUnavailable => 'Life metrics are not available for this profile.';

  @override
  String get editProfileSave => 'Save';

  @override
  String get editProfileDisplayNameLabel => 'Display name';

  @override
  String get editProfileBioLabel => 'Bio';

  @override
  String get profilePrivacyTitle => 'Privacy';

  @override
  String get privacyToggleStatsFriends => 'Show life stats to friends';

  @override
  String get privacyToggleHabitsFriends => 'Show habits to friends';

  @override
  String get privacyToggleMilestonesFriends => 'Show milestones to friends';

  @override
  String friendRequestFrom(Object name) {
    return 'From $name';
  }

  @override
  String get milestoneCategoryEducation => 'Education';

  @override
  String get milestoneCategoryCareer => 'Career';

  @override
  String get milestoneCategoryRelationship => 'Relationship';

  @override
  String get milestoneCategoryTravel => 'Travel';

  @override
  String get milestoneCategoryHealth => 'Health';

  @override
  String get milestoneCategoryPersonal => 'Personal';

  @override
  String get milestoneCategoryOther => 'Other';

  @override
  String get dashboardNoData => 'No data';

  @override
  String get dashboardStatDaysLived => 'Days lived';

  @override
  String get dashboardStatWeeksLived => 'Weeks lived';

  @override
  String get dashboardStatSleepYearsApprox => '~ Years sleeping (8h/day)';

  @override
  String get dashboardStatHeartbeatsApprox => '~ Heartbeats';

  @override
  String get dashboardStatBreathsApprox => '~ Breaths';

  @override
  String get dashboardStatLifeProgressPercent => 'Life progress';

  @override
  String dashboardLifeProgressSubtitle(Object percent) {
    return '$percent% of an assumed 80-year arc';
  }

  @override
  String get ageCounterYearsShort => 'y';

  @override
  String get ageCounterMonthsShort => 'mo';

  @override
  String get ageCounterCalendarNote => '(calendar)';

  @override
  String ageCounterSinceBirthdayLine(Object years, Object months) {
    return '$years y · $months mo · since birthday';
  }

  @override
  String get lifeCalendarBirthDateMissing => 'Birth date missing';

  @override
  String get lifeCalendarTitle => 'Life calendar';

  @override
  String get lifeCalendarIntro =>
      'Each square is one week of your life. Scroll to move through the years, then tap a week to tag how it felt.';

  @override
  String get lifeCalendarMoodLegend => 'Mood legend';

  @override
  String get lifeCalendarMoodProductive => 'Productive';

  @override
  String get lifeCalendarMoodHappy => 'Happy';

  @override
  String get lifeCalendarMoodHard => 'Hard';

  @override
  String get lifeCalendarMoodTravel => 'Travel';

  @override
  String get lifeCalendarMoodEmptyChip => 'Empty';

  @override
  String get lifeCalendarMoodUntagged => 'Untagged';

  @override
  String lifeCalendarWeekHeader(Object weekNumber, Object year) {
    return 'Week $weekNumber · $year';
  }

  @override
  String get lifeCalendarWeekFeelPrompt => 'How did this week feel?';

  @override
  String get lifeCalendarSaveWeek => 'Save week';

  @override
  String get lifeCalendarWeekNoteOptional => 'Optional note';

  @override
  String get authWelcomeTitle => 'Welcome';

  @override
  String get authSignInSubtitle => 'Sign in with your email and password.';

  @override
  String get authEmailLabel => 'Email';

  @override
  String get authPasswordLabel => 'Password';

  @override
  String get authSignInButton => 'Sign in';

  @override
  String get authCreateAccountCta => 'Create account';

  @override
  String get authRegisterTitle => 'Create account';

  @override
  String get authRegisterSubtitle => 'Use email and password (min. 6 characters).';

  @override
  String get authRegisterButton => 'Register';

  @override
  String get authEmailHint => 'you@example.com';

  @override
  String get authLoginErrorFallback => 'Login error';

  @override
  String get authRegisterErrorFallback => 'Registration error';

  @override
  String get onboardingHeroStep0 => 'Life in Numbers';

  @override
  String get onboardingHeroStep1 => 'Your profile';

  @override
  String get onboardingSubtitleStep0 => 'When were you born? We turn your lifespan into something you can see.';

  @override
  String get onboardingSubtitleStep1 => 'Pick a unique username and how others see you.';

  @override
  String get onboardingContinue => 'Continue';

  @override
  String get onboardingUsernameLabel => 'Username';

  @override
  String get onboardingUsernameHint => 'your_name';

  @override
  String get onboardingDisplayNameLabel => 'Display name';

  @override
  String get onboardingDisplayNameHint => 'Alex';

  @override
  String get onboardingBioLabel => 'Bio (optional)';

  @override
  String get onboardingBioHint => 'A few words about you';

  @override
  String get onboardingBack => 'Back';

  @override
  String get onboardingStart => 'Start';

  @override
  String get onboardingErrorUsernameMinLength => 'Username must be at least 3 characters';

  @override
  String get onboardingErrorUsernameChars => 'Letters, numbers, and underscore only';

  @override
  String get onboardingErrorDisplayNameEmpty => 'Add a display name';

  @override
  String get onboardingErrorNotSignedIn => 'Not signed in';

  @override
  String get onboardingErrorUsernameTaken => 'Username is taken';

  @override
  String get otherUserAddFriend => 'Add friend';

  @override
  String get otherUserFriendRequestSent => 'Friend request sent';

  @override
  String get otherUserMemberFallback => 'Member';
}
