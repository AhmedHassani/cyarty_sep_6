import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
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
  AppLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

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
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en')
  ];

  /// No description provided for @noMessagesFound.
  ///
  /// In en, this message translates to:
  /// **'There are no messages yet, send a message'**
  String get noMessagesFound;

  /// No description provided for @roomDeletedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Room deleted successfully'**
  String get roomDeletedSuccessfully;

  /// No description provided for @unsupportedMessage.
  ///
  /// In en, this message translates to:
  /// **'Your browser is not supported please update the application to the latest version'**
  String get unsupportedMessage;

  /// No description provided for @otpMessageBody.
  ///
  /// In en, this message translates to:
  /// **'Please enter the code of {n} digits that has been sent to your phone number {account}'**
  String otpMessageBody(Object n, Object account);

  /// No description provided for @noComments.
  ///
  /// In en, this message translates to:
  /// **'No comments yet'**
  String get noComments;

  /// No description provided for @otpIsNotValid.
  ///
  /// In en, this message translates to:
  /// **'Otp is not valid'**
  String get otpIsNotValid;

  /// No description provided for @otpPageDidNotGetCode.
  ///
  /// In en, this message translates to:
  /// **'Didn\'t get the code'**
  String get otpPageDidNotGetCode;

  /// No description provided for @otpPageResendCode.
  ///
  /// In en, this message translates to:
  /// **'Resend'**
  String get otpPageResendCode;

  /// No description provided for @otpPageCountDown.
  ///
  /// In en, this message translates to:
  /// **'Resend in {n} seconds'**
  String otpPageCountDown(Object n);

  /// No description provided for @systemLanguage.
  ///
  /// In en, this message translates to:
  /// **'System language'**
  String get systemLanguage;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @systemTheme.
  ///
  /// In en, this message translates to:
  /// **'System theme'**
  String get systemTheme;

  /// No description provided for @lightTheme.
  ///
  /// In en, this message translates to:
  /// **'Light theme'**
  String get lightTheme;

  /// No description provided for @darkTheme.
  ///
  /// In en, this message translates to:
  /// **'Dark theme'**
  String get darkTheme;

  /// No description provided for @theme.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get theme;

  /// No description provided for @refresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get refresh;

  /// No description provided for @requiredValidation.
  ///
  /// In en, this message translates to:
  /// **'This field is required'**
  String get requiredValidation;

  /// No description provided for @shareImage.
  ///
  /// In en, this message translates to:
  /// **'Share image'**
  String get shareImage;

  /// No description provided for @gallery.
  ///
  /// In en, this message translates to:
  /// **'Gallery'**
  String get gallery;

  /// No description provided for @takePicture.
  ///
  /// In en, this message translates to:
  /// **'Take picture'**
  String get takePicture;

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @services.
  ///
  /// In en, this message translates to:
  /// **'Services'**
  String get services;

  /// No description provided for @pleaseEnterYourFullName.
  ///
  /// In en, this message translates to:
  /// **'Please enter your full name'**
  String get pleaseEnterYourFullName;

  /// No description provided for @pleaseMakeSureThePhoneNumberIsCorrect.
  ///
  /// In en, this message translates to:
  /// **'Please make sure the phone number is correct'**
  String get pleaseMakeSureThePhoneNumberIsCorrect;

  /// No description provided for @pleaseSelectTheServiceType.
  ///
  /// In en, this message translates to:
  /// **'Please select the service type'**
  String get pleaseSelectTheServiceType;

  /// No description provided for @pleaseMakeSureThatTheServiceNameIsCorrect.
  ///
  /// In en, this message translates to:
  /// **'Please make sure that the service name is correct'**
  String get pleaseMakeSureThatTheServiceNameIsCorrect;

  /// No description provided for @pleaseSelectAGovernorate.
  ///
  /// In en, this message translates to:
  /// **'Please select a governorate'**
  String get pleaseSelectAGovernorate;

  /// No description provided for @pleaseSelectACity.
  ///
  /// In en, this message translates to:
  /// **'Please select a city'**
  String get pleaseSelectACity;

  /// No description provided for @profile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profile;

  /// No description provided for @otpSentSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Otp sent successfully'**
  String get otpSentSuccessfully;

  /// No description provided for @imagesCompressionError.
  ///
  /// In en, this message translates to:
  /// **'Images compression error'**
  String get imagesCompressionError;

  /// No description provided for @pleaseCompleteYourProfile.
  ///
  /// In en, this message translates to:
  /// **'Please complete your profile'**
  String get pleaseCompleteYourProfile;

  /// No description provided for @pleaseCompleteYourProfileDescription.
  ///
  /// In en, this message translates to:
  /// **'Please complete your profile to be able to use the application'**
  String get pleaseCompleteYourProfileDescription;

  /// No description provided for @pressBackAgainToExit.
  ///
  /// In en, this message translates to:
  /// **'Press back again to exit'**
  String get pressBackAgainToExit;

  /// No description provided for @myPosts.
  ///
  /// In en, this message translates to:
  /// **'My posts'**
  String get myPosts;

  /// No description provided for @logout.
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get logout;

  /// No description provided for @verify.
  ///
  /// In en, this message translates to:
  /// **'Verify'**
  String get verify;

  /// No description provided for @weHaveSentA_6DigitOtpToYourPhone.
  ///
  /// In en, this message translates to:
  /// **'We have sent a 6 digit otp to your phone'**
  String get weHaveSentA_6DigitOtpToYourPhone;

  /// No description provided for @otpShouldBe_6Digits.
  ///
  /// In en, this message translates to:
  /// **'Otp should be 6 digits'**
  String get otpShouldBe_6Digits;

  /// No description provided for @otp.
  ///
  /// In en, this message translates to:
  /// **'Otp'**
  String get otp;

  /// No description provided for @resend.
  ///
  /// In en, this message translates to:
  /// **'Resend'**
  String get resend;

  /// No description provided for @signUp.
  ///
  /// In en, this message translates to:
  /// **'Sign up'**
  String get signUp;

  /// No description provided for @readMore.
  ///
  /// In en, this message translates to:
  /// **'Read more'**
  String get readMore;

  /// No description provided for @search.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get search;

  /// No description provided for @deleteRoom.
  ///
  /// In en, this message translates to:
  /// **'Are you sure about deleting the chat'**
  String get deleteRoom;

  /// No description provided for @yes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get yes;

  /// No description provided for @no.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get no;

  /// No description provided for @sendAMessage.
  ///
  /// In en, this message translates to:
  /// **'Send a message'**
  String get sendAMessage;

  /// No description provided for @forgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot\npassword'**
  String get forgotPassword;

  /// No description provided for @passwordShouldBeAtLeast_6Digits.
  ///
  /// In en, this message translates to:
  /// **'Password should be at least 6 digits'**
  String get passwordShouldBeAtLeast_6Digits;

  /// No description provided for @newPassword.
  ///
  /// In en, this message translates to:
  /// **'New password'**
  String get newPassword;

  /// No description provided for @fullNameShouldNotBeEmpty.
  ///
  /// In en, this message translates to:
  /// **'Full name should be at least 6 char'**
  String get fullNameShouldNotBeEmpty;

  /// No description provided for @fullName.
  ///
  /// In en, this message translates to:
  /// **'Full name'**
  String get fullName;

  /// No description provided for @defaultErrorMessage.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong'**
  String get defaultErrorMessage;

  /// No description provided for @registeredSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Registered successfully'**
  String get registeredSuccessfully;

  /// No description provided for @passwordResetSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Password reset successfully'**
  String get passwordResetSuccessfully;

  /// No description provided for @notifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// No description provided for @noItemsFoundIndicatorBuilderMessage.
  ///
  /// In en, this message translates to:
  /// **'No items found'**
  String get noItemsFoundIndicatorBuilderMessage;

  /// No description provided for @firstPageErrorIndicatorBuilderMessage.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong'**
  String get firstPageErrorIndicatorBuilderMessage;

  /// No description provided for @newPageErrorIndicatorBuilderMessage.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong'**
  String get newPageErrorIndicatorBuilderMessage;

  /// No description provided for @phoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Phone number'**
  String get phoneNumber;

  /// No description provided for @phoneNumberShouldBeAtLeast_10Number.
  ///
  /// In en, this message translates to:
  /// **'Phone number should be at least 10 number'**
  String get phoneNumberShouldBeAtLeast_10Number;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @passwordMustBeSameAsAbove.
  ///
  /// In en, this message translates to:
  /// **'Password must be same as above'**
  String get passwordMustBeSameAsAbove;

  /// No description provided for @confirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm password'**
  String get confirmPassword;

  /// No description provided for @customer.
  ///
  /// In en, this message translates to:
  /// **'Customer'**
  String get customer;

  /// No description provided for @serviceProvider.
  ///
  /// In en, this message translates to:
  /// **'Service provider'**
  String get serviceProvider;

  /// No description provided for @welcomeTo.
  ///
  /// In en, this message translates to:
  /// **'Welcome\nto'**
  String get welcomeTo;

  /// No description provided for @image.
  ///
  /// In en, this message translates to:
  /// **'Image'**
  String get image;

  /// No description provided for @imageDeletedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Image deleted successfully'**
  String get imageDeletedSuccessfully;

  /// No description provided for @postDeletedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Post deleted successfully'**
  String get postDeletedSuccessfully;

  /// No description provided for @field.
  ///
  /// In en, this message translates to:
  /// **'Field'**
  String get field;

  /// No description provided for @incorrectEmailFormat.
  ///
  /// In en, this message translates to:
  /// **'Incorrect email format'**
  String get incorrectEmailFormat;

  /// No description provided for @governorate.
  ///
  /// In en, this message translates to:
  /// **'Governorate'**
  String get governorate;

  /// No description provided for @city.
  ///
  /// In en, this message translates to:
  /// **'City'**
  String get city;

  /// No description provided for @address.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get address;

  /// No description provided for @description.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get description;

  /// No description provided for @deleteImg.
  ///
  /// In en, this message translates to:
  /// **'Are u sure you want to delete this image'**
  String get deleteImg;

  /// No description provided for @update.
  ///
  /// In en, this message translates to:
  /// **'Update'**
  String get update;

  /// No description provided for @uploadImages.
  ///
  /// In en, this message translates to:
  /// **'Upload images'**
  String get uploadImages;

  /// No description provided for @updateProfile.
  ///
  /// In en, this message translates to:
  /// **'Update profile'**
  String get updateProfile;

  /// No description provided for @selectServiceType.
  ///
  /// In en, this message translates to:
  /// **'Select service type'**
  String get selectServiceType;

  /// No description provided for @selectBrand.
  ///
  /// In en, this message translates to:
  /// **'Please select brand'**
  String get selectBrand;

  /// No description provided for @selectModel.
  ///
  /// In en, this message translates to:
  /// **'Please select model'**
  String get selectModel;

  /// No description provided for @selectGovernorate.
  ///
  /// In en, this message translates to:
  /// **'Select governorate'**
  String get selectGovernorate;

  /// No description provided for @serviceName.
  ///
  /// In en, this message translates to:
  /// **'Please enter service name in correct way'**
  String get serviceName;

  /// No description provided for @leaveAComment.
  ///
  /// In en, this message translates to:
  /// **'Leave a comment'**
  String get leaveAComment;

  /// No description provided for @commentEmpty.
  ///
  /// In en, this message translates to:
  /// **'Please enter at least one char to send comment'**
  String get commentEmpty;

  /// No description provided for @getStarted.
  ///
  /// In en, this message translates to:
  /// **'Get started'**
  String get getStarted;

  /// No description provided for @signIn.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get signIn;

  /// No description provided for @donTHaveAnAccount.
  ///
  /// In en, this message translates to:
  /// **'Don\'t have an account'**
  String get donTHaveAnAccount;

  /// No description provided for @registerNow.
  ///
  /// In en, this message translates to:
  /// **'Register now'**
  String get registerNow;

  /// No description provided for @forgetPassword.
  ///
  /// In en, this message translates to:
  /// **'Forget password'**
  String get forgetPassword;

  /// No description provided for @login.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get login;

  /// No description provided for @deletePost.
  ///
  /// In en, this message translates to:
  /// **'Delete post'**
  String get deletePost;

  /// No description provided for @whatDoYouWantToPost.
  ///
  /// In en, this message translates to:
  /// **'What do you want to post'**
  String get whatDoYouWantToPost;

  /// No description provided for @writeABriefDescription.
  ///
  /// In en, this message translates to:
  /// **'Write a brief description'**
  String get writeABriefDescription;

  /// No description provided for @price.
  ///
  /// In en, this message translates to:
  /// **'Price'**
  String get price;

  /// No description provided for @hour.
  ///
  /// In en, this message translates to:
  /// **'Hour'**
  String get hour;

  /// No description provided for @day.
  ///
  /// In en, this message translates to:
  /// **'Day'**
  String get day;

  /// No description provided for @week.
  ///
  /// In en, this message translates to:
  /// **'Week'**
  String get week;

  /// No description provided for @month.
  ///
  /// In en, this message translates to:
  /// **'Month'**
  String get month;

  /// No description provided for @year.
  ///
  /// In en, this message translates to:
  /// **'Year'**
  String get year;

  /// No description provided for @details.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get details;

  /// No description provided for @brand.
  ///
  /// In en, this message translates to:
  /// **'Brand model'**
  String get brand;

  /// No description provided for @model.
  ///
  /// In en, this message translates to:
  /// **'Model'**
  String get model;

  /// No description provided for @color.
  ///
  /// In en, this message translates to:
  /// **'Color'**
  String get color;

  /// No description provided for @post.
  ///
  /// In en, this message translates to:
  /// **'Post'**
  String get post;

  /// No description provided for @errDescription.
  ///
  /// In en, this message translates to:
  /// **'Please enter description'**
  String get errDescription;

  /// No description provided for @errPrice.
  ///
  /// In en, this message translates to:
  /// **'Please check price entry'**
  String get errPrice;

  /// No description provided for @checkInput.
  ///
  /// In en, this message translates to:
  /// **'Please check your inputs'**
  String get checkInput;

  /// No description provided for @imageUploadErr.
  ///
  /// In en, this message translates to:
  /// **'Please upload at least on image'**
  String get imageUploadErr;

  /// No description provided for @carDetails.
  ///
  /// In en, this message translates to:
  /// **'Car details'**
  String get carDetails;

  /// No description provided for @distanceKm.
  ///
  /// In en, this message translates to:
  /// **'Distance km'**
  String get distanceKm;

  /// No description provided for @spareItemDetails.
  ///
  /// In en, this message translates to:
  /// **'Spare item details'**
  String get spareItemDetails;

  /// No description provided for @itemStatus.
  ///
  /// In en, this message translates to:
  /// **'Item status'**
  String get itemStatus;

  /// No description provided for @old.
  ///
  /// In en, this message translates to:
  /// **'Old'**
  String get old;

  /// No description provided for @new_.
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get new_;

  /// No description provided for @yearFrom.
  ///
  /// In en, this message translates to:
  /// **'Year from'**
  String get yearFrom;

  /// No description provided for @yearTo.
  ///
  /// In en, this message translates to:
  /// **'Year to'**
  String get yearTo;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @languageSelect.
  ///
  /// In en, this message translates to:
  /// **'Change language'**
  String get languageSelect;

  /// No description provided for @guest.
  ///
  /// In en, this message translates to:
  /// **'Guest'**
  String get guest;

  /// No description provided for @alert.
  ///
  /// In en, this message translates to:
  /// **'Alert'**
  String get alert;

  /// No description provided for @youMustBeLoggedInToContinue.
  ///
  /// In en, this message translates to:
  /// **'You must be logged in to continue'**
  String get youMustBeLoggedInToContinue;

  /// No description provided for @confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @warning.
  ///
  /// In en, this message translates to:
  /// **'Warning'**
  String get warning;

  /// No description provided for @pleaseSignInToContinueUsingThisFeature.
  ///
  /// In en, this message translates to:
  /// **'Please sign in to continue using this feature'**
  String get pleaseSignInToContinueUsingThisFeature;

  /// No description provided for @all.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get all;

  /// No description provided for @carsForSale.
  ///
  /// In en, this message translates to:
  /// **'Cars for sale'**
  String get carsForSale;

  /// No description provided for @carsRental.
  ///
  /// In en, this message translates to:
  /// **'Cars rental'**
  String get carsRental;

  /// No description provided for @roadAssistance.
  ///
  /// In en, this message translates to:
  /// **'Road assistance'**
  String get roadAssistance;

  /// No description provided for @spareParts.
  ///
  /// In en, this message translates to:
  /// **'Spare parts'**
  String get spareParts;

  /// No description provided for @workshops.
  ///
  /// In en, this message translates to:
  /// **'Workshops'**
  String get workshops;

  /// No description provided for @selectYear.
  ///
  /// In en, this message translates to:
  /// **'Select year'**
  String get selectYear;

  /// No description provided for @networkError.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong'**
  String get networkError;

  /// No description provided for @error.
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get error;

  /// No description provided for @info.
  ///
  /// In en, this message translates to:
  /// **'Info'**
  String get info;

  /// No description provided for @logoutSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Logout successfully'**
  String get logoutSuccessfully;

  /// No description provided for @carsForRental.
  ///
  /// In en, this message translates to:
  /// **'Cars for rental'**
  String get carsForRental;

  /// No description provided for @carPerUnitOtp.
  ///
  /// In en, this message translates to:
  /// **'One Time Payment'**
  String get carPerUnitOtp;

  /// No description provided for @carPerUnit.
  ///
  /// In en, this message translates to:
  /// **'Pre'**
  String get carPerUnit;

  /// No description provided for @uploadOneImageValidation.
  ///
  /// In en, this message translates to:
  /// **'Upload at least one image'**
  String get uploadOneImageValidation;

  /// No description provided for @deleteConfirmationMessage.
  ///
  /// In en, this message translates to:
  /// **'Are you sure about deleting?'**
  String get deleteConfirmationMessage;

  /// No description provided for @profileUpdatedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Profile updated successfully'**
  String get profileUpdatedSuccessfully;

  /// No description provided for @forgotPasswordVerify.
  ///
  /// In en, this message translates to:
  /// **'Verify'**
  String get forgotPasswordVerify;

  /// No description provided for @privacyMessage1.
  ///
  /// In en, this message translates to:
  /// **'By continuing, you agree to our'**
  String get privacyMessage1;

  /// No description provided for @privacyMessage2.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get privacyMessage2;

  /// No description provided for @validationPrivacyAgreement.
  ///
  /// In en, this message translates to:
  /// **'You must agree to the privacy policy'**
  String get validationPrivacyAgreement;

  /// No description provided for @postAddedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Post added successfully'**
  String get postAddedSuccessfully;

  /// No description provided for @yearMustBeGreaterThan.
  ///
  /// In en, this message translates to:
  /// **'Year must be greater than {n}'**
  String yearMustBeGreaterThan(Object n);

  /// No description provided for @maxFilesValidation.
  ///
  /// In en, this message translates to:
  /// **'You can upload only {n} images'**
  String maxFilesValidation(Object n);

  /// No description provided for @validationMaxLength.
  ///
  /// In en, this message translates to:
  /// **'Max length is {n}'**
  String validationMaxLength(num n);

  /// No description provided for @validationMinLength.
  ///
  /// In en, this message translates to:
  /// **'Min length is {n}'**
  String validationMinLength(num n);

  /// No description provided for @validationRequired.
  ///
  /// In en, this message translates to:
  /// **'This field is required'**
  String get validationRequired;

  /// No description provided for @validationUrl.
  ///
  /// In en, this message translates to:
  /// **'Invalid url'**
  String get validationUrl;

  /// No description provided for @validationEmail.
  ///
  /// In en, this message translates to:
  /// **'Invalid email'**
  String get validationEmail;

  /// No description provided for @validationPhoneNumberIQ.
  ///
  /// In en, this message translates to:
  /// **'Invalid phone number'**
  String get validationPhoneNumberIQ;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
