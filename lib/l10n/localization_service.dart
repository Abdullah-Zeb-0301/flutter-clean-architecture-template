import 'package:flutter/widgets.dart';
import 'package:muebly/l10n/arb/app_localizations.dart';

class Localization {
  static AppLocalizations? _localizations;

  /// Initialize the localization instance (called once in your app lifecycle).
  static void init(BuildContext context) {
    _localizations = AppLocalizations.of(context);
  }

  /// Access the localization instance.
  static AppLocalizations get _instance {
    if (_localizations == null) {
      throw Exception(
        'Localization.init must be called before accessing localized strings.',
      );
    }
    return _localizations!;
  }

  ///----------------- General App Strings (from app_en.arb) -----------------///

  static String get intro1Title => _instance.intro1Title;

  static String get intro1Description => _instance.intro1Description;

  static String get intro2Title => _instance.intro2Title;

  static String get intro2Description => _instance.intro2Description;

  static String get intro3Title => _instance.intro3Title;

  static String get intro3Description => _instance.intro3Description;

  static String get skipText => _instance.skipText;

  static String get nextText => _instance.nextText;

  static String get getStartedText => _instance.getStartedText;

  static String get appName => _instance.appName;

  static String get signIn => _instance.signIn;

  static String get signUp => _instance.signUp;

  static String get email => _instance.email;

  static String get password => _instance.password;

  static String get newPassword => _instance.newPassword;

  static String get confirmPassword => _instance.confirmPassword;

  static String get forgotPassword => _instance.forgotPassword;

  static String get resetPassword => _instance.resetPassword;

  static String get enterResetCode => _instance.enterResetCode;

  static String get continueText => _instance.continueText;

  static String get submit => _instance.submit;

  static String get cancel => _instance.cancel;

  static String get home => _instance.home;

  static String get settings => _instance.settings;

  static String get profile => _instance.profile;

  static String get logout => _instance.logout;

  static String get orConnectWith => _instance.orConnectWith;

  static String get createAccount => _instance.createAccount;

  static String get alreadyHaveAccount => _instance.alreadyHaveAccount;

  static String get dontHaveAccount => _instance.dontHaveAccount;

  static String get fieldRequired => _instance.fieldRequired;

  static String get passwordRequired => _instance.passwordRequired;

  static String get emailRequired => _instance.emailRequired;

  static String get invalidEmail => _instance.invalidEmail;

  static String get passwordTooShort => _instance.passwordTooShort;

  static String get passwordMismatch => _instance.passwordMismatch;

  static String get errorOccurred => _instance.errorOccurred;

  static String get success => _instance.success;

  static String get oops => _instance.oops;

  static String get retry => _instance.retry;

  static String get ok => _instance.ok;

  static String get yes => _instance.yes;

  static String get no => _instance.no;

  static String get search => _instance.search;

  static String get loading => _instance.loading;

  static String get pleaseWait => _instance.pleaseWait;

  static String get noInternetConnection => _instance.noInternetConnection;

  static String get timeoutError => _instance.timeoutError;

  static String get unknownError => _instance.unknownError;

  static String get featureComingSoon => _instance.featureComingSoon;

  static String get helloWorld => _instance.helloWorld;

  static String get dontHaveAnAccount => _instance.dontHaveAnAccount;

  static String get forgotPasswordSubtitle => _instance.forgotPasswordSubtitle;

  static String get resetCodeSubtitle => _instance.resetCodeSubtitle;

  static String get createANewOne => _instance.createANewOne;

  static String get signInToContinue => _instance.signInToContinue;

  static String get signUpToContinue => _instance.signUpToContinue;

  static String get continieWithApple => _instance.continueWithApple;

  static String get continueWithGoogle => _instance.continueWithGoogle;

  static String get passwordResetSuccessTitle =>
      _instance.passwordResetSuccessTitle;

  static String get passwordResetSuccessMessage =>
      _instance.passwordResetSuccessMessage;

  static String get codeSentToEmail => _instance.codeSentToEmail;

  static String get failedToSendPasswordRecovery =>
      _instance.failedToSendPasswordRecovery;

  static String get failedToResetPassword => _instance.failedToResetPassword;

  static String get failedToSignInUser => _instance.failedToSignInUser;

  static String get failedToSignUpUser => _instance.failedToSignUpUser;

  static String get failedToSignInWithGoogle =>
      _instance.failedToSignInWithGoogle;

  static String get successfullySignedInWithGoogle =>
      _instance.successfullySignedInWithGoogle;

  static String get yourName => _instance.yourName;

  static String get resetCodeSet => _instance.resetCodeSet;

  static String get codeMustBe6Digits => _instance.codeMustBe6Digits;

  static String get pleaseEnterResetCode => _instance.pleaseEnterResetCode;

  static String get byContinuingYouAgreeToOur =>
      _instance.byContinuingYouAgreeToOur;

  static String get termsOfService => _instance.termsOfServiceLink;

  static String get verify => _instance.verify;

  static String get resetPasswordSubtitle => _instance.resetPasswordSubtitle;

  static String get signInSuccess => _instance.signInSuccess;

  // --- End of General App Strings ---

  // Add other getters from AppLocalizations here if they were intentionally removed
  // and are still needed, otherwise, this file is now synced with app_en.arb
  // as per the generated AppLocalizations.

  // Form Validation Messages
  static String get enterPhoneNumber => _instance.enterPhoneNumber;

  static String get enterValidPhoneNumber => _instance.enterValidPhoneNumber;

  static String get enterCompletePhoneNumber =>
      _instance.enterCompletePhoneNumber;

  static String get enterEmail => _instance.enterEmail;

  static String get enterValidEmail => _instance.enterValidEmail;

  static String get enterPassword => _instance.enterPassword;

  static String get passwordTooShortMessage =>
      _instance.passwordTooShortMessage;

  static String get passwordTooLongMessage => _instance.passwordTooLongMessage;

  static String get confirmYourPassword => _instance.confirmYourPassword;

  static String get passwordsDoNotMatch => _instance.passwordsDoNotMatch;

  static String get enterName => _instance.enterName;

  static String get invalidNameFormat => _instance.invalidNameFormat;

  static String get nameTooShort => _instance.nameTooShort;

  static String get nameTooLong => _instance.nameTooLong;

  static String get enterText => _instance.enterText;

  static String get enterNumber => _instance.enterNumber;

  static String get enterValidNumber => _instance.enterValidNumber;

  static String get enterDate => _instance.enterDate;

  static String get enterValidDateFormat => _instance.enterValidDateFormat;

  static String get dateMustBeInPast => _instance.dateMustBeInPast;

  static String get today => _instance.today;

  static String get yesterday => _instance.yesterday;

  static String get firstName => _instance.firstName;

  static String get lastName => _instance.lastName;

  static String get dateOfBirth => _instance.dateOfBirth;

  static String get viewAll => _instance.viewAll;

  static String get profileSetupDetailsTitle =>
      _instance.profileSetupDetailsTitle;

  static String get profileSetupDetailsSubtitle =>
      _instance.profileSetupDetailsSubtitle;

  static String get profileSetupGenderTitle =>
      _instance.profileSetupGenderTitle;

  static String get profileSetupGenderSubtitle =>
      _instance.profileSetupGenderSubtitle;

  static String get profileSetupInterestsTitle =>
      _instance.profileSetupInterestsTitle;

  static String get profileSetupInterestsSubtitle =>
      _instance.profileSetupInterestsSubtitle;

  static String get unexpectedStepIndex => _instance.unexpectedStepIndex;

  static String get onboardingCompleted => _instance.onboardingCompleted;

  static String get male => _instance.male;

  static String get female => _instance.female;

  static String howDoYouRateYourselfIn(String sportName) =>
      _instance.howDoYouRateYourselfIn(sportName);

  static String get thisHelpsUsFindAndConnectYouToRelevantPeople =>
      _instance.thisHelpsUsFindAndConnectYouToRelevantPeople;

  static String get or => _instance.or;

  static String get dateMustBeInFuture => _instance.dateMustBeInFuture;

  static String get homeTitle => _instance.homeTitle;

  static String get noResultsFound => _instance.noResultsFound;

  static String get tapToViewDetails => _instance.tapToViewDetails;

  static String selectedSnackBar(String item) =>
      _instance.selectedSnackBar(item);

  static String get footballMatchAtCentralPark =>
      _instance.footballMatchAtCentralPark;

  static String get tennisCourtBooking => _instance.tennisCourtBooking;

  static String get swimmingPoolSession => _instance.swimmingPoolSession;

  static String get basketballGameTonight => _instance.basketballGameTonight;

  static String get yogaClassDowntown => _instance.yogaClassDowntown;

  static String get runningGroupMeetup => _instance.runningGroupMeetup;

  static String get profileTitle => _instance.profileTitle;

  static String get accountInformationTitle =>
      _instance.accountInformationTitle;

  static String get emailLabel => _instance.emailLabel;

  static String get firstNameLabel => _instance.firstNameLabel;

  static String get lastNameLabel => _instance.lastNameLabel;

  static String get phoneNumberLabel => _instance.phoneNumberLabel;

  static String get dateOfBirthLabel => _instance.dateOfBirthLabel;

  static String get saveChanges => _instance.saveChanges;

  static String get userUpdatedSuccess => _instance.userUpdatedSuccess;

  static String get interestsGamesTitle => _instance.interestsGamesTitle;

  static String get generalTitle => _instance.generalTitle;

  static String get passwordTitle => _instance.passwordTitle;

  static String get accountSecurityTitle => _instance.accountSecurityTitle;

  static String get settingsTitle => _instance.settingsTitle;

  static String get logoutDialogTitle => _instance.logoutDialogTitle;

  static String get logoutDialogMessage => _instance.logoutDialogMessage;

  static String get logoutDialogConfirm => _instance.logoutDialogConfirm;

  static String get somethingWentWrong => _instance.somethingWentWrong;

  static String get notificationsTitle => _instance.notificationsTitle;

  static String get locationTitle => _instance.locationTitle;

  static String get changeLanguageTitle => _instance.changeLanguageTitle;

  static String get changeCurrencyTitle => _instance.changeCurrencyTitle;

  static String get contactUsTitle => _instance.contactUsTitle;

  static String get privacyPolicyTitle => _instance.privacyPolicyTitle;

  static String get deleteAccountTitle => _instance.deleteAccountTitle;

  static String get updateButton => _instance.updateButton;

  static String get selectedCurrencyEmpty => _instance.selectedCurrencyEmpty;

  static String get addInterestTitle => _instance.addInterestTitle;

  static String get changePasswordTitle => _instance.changePasswordTitle;

  static String get oldPasswordLabel => _instance.oldPasswordLabel;

  static String get newPasswordLabel => _instance.newPasswordLabel;

  static String get confirmPasswordLabel => _instance.confirmPasswordLabel;

  static String get saveButton => _instance.saveButton;

  static String get yourQueryLabel => _instance.yourQueryLabel;

  static String get yourMessageLabel => _instance.yourMessageLabel;

  static String get submitButton => _instance.submitButton;

  static String get deleteAccountDialogMessage =>
      _instance.deleteAccountDialogMessage;

  static String get deleteButton => _instance.deleteButton;

  static String get noInterestsAdded => _instance.noInterestsAdded;

  // New profile localization keys
  static String get passwordChangedSuccessfully =>
      _instance.passwordChangedSuccessfully;

  static String get saveChangesButton => _instance.saveChangesButton;

  static String get deleteAccountDialogTitle =>
      _instance.deleteAccountDialogTitle;

  static String get deleteAccountButton => _instance.deleteAccountButton;

  static String get deleteAccountWarningTitle =>
      _instance.deleteAccountWarningTitle;

  static String get deleteAccountWarningSubtitle =>
      _instance.deleteAccountWarningSubtitle;

  static String get deleteAccountWarning1 => _instance.deleteAccountWarning1;

  static String get deleteAccountWarning2 => _instance.deleteAccountWarning2;

  static String get deleteAccountWarning3 => _instance.deleteAccountWarning3;

  static String get deleteAccountWarning4 => _instance.deleteAccountWarning4;

  static String get deleteAccountCheckboxText =>
      _instance.deleteAccountCheckboxText;

  static String get deleteAccountConfirmDialogTitle =>
      _instance.deleteAccountConfirmDialogTitle;

  static String get contactUsHelpTitle => _instance.contactUsHelpTitle;

  static String get contactUsQueryHint => _instance.contactUsQueryHint;

  static String get contactUsGeneralInquiry =>
      _instance.contactUsGeneralInquiry;

  static String get contactUsTechnicalSupport =>
      _instance.contactUsTechnicalSupport;

  static String get contactUsAccountIssue => _instance.contactUsAccountIssue;

  static String get contactUsOther => _instance.contactUsOther;

  static String get contactUsMessageHint => _instance.contactUsMessageHint;

  static String get contactUsSendButton => _instance.contactUsSendButton;

  static String get contactUsMessageRequired =>
      _instance.contactUsMessageRequired;

  static String get contactUsQueryRequired => _instance.contactUsQueryRequired;

  static String get contactUsMessageSentSuccess =>
      _instance.contactUsMessageSentSuccess;

  static String get languageScreenTitle => _instance.languageScreenTitle;

  static String get currencyScreenTitle => _instance.currencyScreenTitle;

  // Game Actions
  static String get seePlayersButton => _instance.seePlayersButton;

  static String get joinGameButton => _instance.joinGameButton;

  static String get leaveGameButton => _instance.leaveGameButton;

  static String get cantJoinGameNow => _instance.cantJoinGameNow;

  // Player and Game Info
  static String get owner => _instance.owner;

  static String get newPlayer => _instance.newPlayer;

  static String get skill => _instance.skill;

  static String get punctuality => _instance.punctuality;

  static String get done => _instance.done;

  static String get rate => _instance.rate;

  // Screen Content
  static String get noSportsFound => _instance.noSportsFound;

  static String get messages => _instance.messages;

  static String get sendMessageToStart => _instance.sendMessageToStart;

  static String get location => _instance.location;

  static String get date => _instance.date;

  static String get gameLevel => _instance.gameLevel;

  static String get playerCount => _instance.playerCount;

  static String get amountPerPlayer => _instance.amountPerPlayer;

  // Empty States
  static String get youreAllCaughtUp => _instance.youreAllCaughtUp;

  static String get noNewGameNotifications => _instance.noNewGameNotifications;

  static String get noUpcomingGamesFound => _instance.noUpcomingGamesFound;

  static String get noPastGamesFound => _instance.noPastGamesFound;

  // Game Details
  static String get fees => _instance.fees;

  static String get viewOnMap => _instance.viewOnMap;

  static String get level => _instance.level;

  static String get levelPrefix => _instance.levelPrefix;

  static String get feesPrefix => _instance.feesPrefix;

  // Screen Titles
  static String get rateGameTitle => _instance.rateGameTitle;

  static String get newGameTitle => _instance.newGameTitle;

  static String get gamesTitle => _instance.gamesTitle;

  static String get chatTitle => _instance.chatTitle;

  // Permissions
  static String get locationPermissionRequired =>
      _instance.locationPermissionRequired;

  // Parameterized strings
  static String rateSomeonesGame(String playerName) =>
      _instance.rateSomeonesGame(playerName);

  static String rateSkillOrPunctuality(String ratingType) =>
      _instance.rateSkillOrPunctuality(ratingType);

  static String howWouldYouRatePlayer(String playerName, String ratingType) =>
      _instance.howWouldYouRatePlayer(playerName, ratingType);

  // Button text
  static String get rateButton => _instance.rateButton;

  // Language options
  static String get english => _instance.english;

  static String get arabic => _instance.arabic;

  static String get punctualityRatingTitle => _instance.punctualityRatingTitle;

  static String get logoutText => _instance.logoutText;

  static String get selectedLanguageEmpty => _instance.selectedLanguageEmpty;

  static String get failedToLoadSports => _instance.failedToLoadSports;

  static String numberMustBeGreaterThan(int min) =>
      _instance.numberMustBeGreaterThan(min);

  static String numberMustBeLessThan(int max) =>
      _instance.numberMustBeLessThan(max);

  // Game-related strings
  static String get whatTypeOfGameQuestion => _instance.whatTypeOfGameQuestion;

  static String get interestedInOtherGames => _instance.interestedInOtherGames;

  static String get clickToAddThem => _instance.clickToAddThem;

  static String get ratePlayers => _instance.ratePlayers;

  static String ratePlayerGame(String playerName) =>
      _instance.ratePlayerGame(playerName);

  static String get noGamesFoundMoment => _instance.noGamesFoundMoment;

  static String get checkBackLaterLocation => _instance.checkBackLaterLocation;

  static String get noMessagesYet => _instance.noMessagesYet;

  static String get noPlayersFound => _instance.noPlayersFound;

  static String get unableToLoadChats => _instance.unableToLoadChats;

  // Form and UI strings
  static String get selectGame => _instance.selectGame;

  static String get selectGameLevel => _instance.selectGameLevel;

  static String get applyFilters => _instance.applyFilters;

  static String searchLocationsIn(String city) =>
      _instance.searchLocationsIn(city);

  // Dialog and action strings
  static String get openSettings => _instance.openSettings;

  static String get submitAllRatings => _instance.submitAllRatings;

  static String get submitUpper => _instance.submitUpper;

  static String get ratingDialogTitle => _instance.ratingDialogTitle;

  static String get goToPastGames => _instance.goToPastGames;

  // Error messages
  static String get errorWhileAddingGame => _instance.errorWhileAddingGame;

  static String get errorWhileFetchingGames =>
      _instance.errorWhileFetchingGames;

  // Sample/test strings
  static String get sampleToastMessage => _instance.sampleToastMessage;

  static String get interestsUpdatedSuccess =>
      _instance.interestsUpdatedSuccess;

  static String get addInterestButton => _instance.addInterestButton;

  static String get updateInterestsButton => _instance.updateInterestsButton;

  static String get noInterestsFound => _instance.noInterestsFound;

  static String get addInterestScreenTitle => _instance.addInterestScreenTitle;

  static String get addInterestScreenSubtitle =>
      _instance.addInterestScreenSubtitle;

  // Sliding tabs text
  static String get upcomingGames => _instance.upcomingGames;

  static String get pastGames => _instance.pastGames;

  static String get plannedGames => _instance.plannedGames;
}
