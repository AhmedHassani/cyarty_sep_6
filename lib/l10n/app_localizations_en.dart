// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get noMessagesFound => 'There are no messages yet, send a message';

  @override
  String get roomDeletedSuccessfully => 'Room deleted successfully';

  @override
  String get unsupportedMessage =>
      'Your browser is not supported please update the application to the latest version';

  @override
  String otpMessageBody(Object n, Object account) {
    return 'Please enter the code of $n digits that has been sent to your phone number $account';
  }

  @override
  String get noComments => 'No comments yet';

  @override
  String get otpIsNotValid => 'Otp is not valid';

  @override
  String get otpPageDidNotGetCode => 'Didn\'t get the code';

  @override
  String get otpPageResendCode => 'Resend';

  @override
  String otpPageCountDown(Object n) {
    return 'Resend in $n seconds';
  }

  @override
  String get systemLanguage => 'System language';

  @override
  String get language => 'Language';

  @override
  String get systemTheme => 'System theme';

  @override
  String get lightTheme => 'Light theme';

  @override
  String get darkTheme => 'Dark theme';

  @override
  String get theme => 'Theme';

  @override
  String get refresh => 'Refresh';

  @override
  String get requiredValidation => 'This field is required';

  @override
  String get shareImage => 'Share image';

  @override
  String get gallery => 'Gallery';

  @override
  String get takePicture => 'Take picture';

  @override
  String get home => 'Home';

  @override
  String get services => 'Services';

  @override
  String get pleaseEnterYourFullName => 'Please enter your full name';

  @override
  String get pleaseMakeSureThePhoneNumberIsCorrect =>
      'Please make sure the phone number is correct';

  @override
  String get pleaseSelectTheServiceType => 'Please select the service type';

  @override
  String get pleaseMakeSureThatTheServiceNameIsCorrect =>
      'Please make sure that the service name is correct';

  @override
  String get pleaseSelectAGovernorate => 'Please select a governorate';

  @override
  String get pleaseSelectACity => 'Please select a city';

  @override
  String get profile => 'Profile';

  @override
  String get otpSentSuccessfully => 'Otp sent successfully';

  @override
  String get imagesCompressionError => 'Images compression error';

  @override
  String get pleaseCompleteYourProfile => 'Please complete your profile';

  @override
  String get pleaseCompleteYourProfileDescription =>
      'Please complete your profile to be able to use the application';

  @override
  String get pressBackAgainToExit => 'Press back again to exit';

  @override
  String get myPosts => 'My posts';

  @override
  String get logout => 'Logout';

  @override
  String get verify => 'Verify';

  @override
  String get weHaveSentA_6DigitOtpToYourPhone =>
      'We have sent a 6 digit otp to your phone';

  @override
  String get otpShouldBe_6Digits => 'Otp should be 6 digits';

  @override
  String get otp => 'Otp';

  @override
  String get resend => 'Resend';

  @override
  String get signUp => 'Sign up';

  @override
  String get readMore => 'Read more';

  @override
  String get search => 'Search';

  @override
  String get deleteRoom => 'Are you sure about deleting the chat';

  @override
  String get yes => 'Yes';

  @override
  String get no => 'No';

  @override
  String get sendAMessage => 'Send a message';

  @override
  String get forgotPassword => 'Forgot\npassword';

  @override
  String get passwordShouldBeAtLeast_6Digits =>
      'Password should be at least 6 digits';

  @override
  String get newPassword => 'New password';

  @override
  String get fullNameShouldNotBeEmpty => 'Full name should be at least 6 char';

  @override
  String get fullName => 'Full name';

  @override
  String get defaultErrorMessage => 'Something went wrong';

  @override
  String get registeredSuccessfully => 'Registered successfully';

  @override
  String get passwordResetSuccessfully => 'Password reset successfully';

  @override
  String get notifications => 'Notifications';

  @override
  String get noItemsFoundIndicatorBuilderMessage => 'No items found';

  @override
  String get firstPageErrorIndicatorBuilderMessage => 'Something went wrong';

  @override
  String get newPageErrorIndicatorBuilderMessage => 'Something went wrong';

  @override
  String get phoneNumber => 'Phone number';

  @override
  String get phoneNumberShouldBeAtLeast_10Number =>
      'Phone number should be at least 10 number';

  @override
  String get password => 'Password';

  @override
  String get passwordMustBeSameAsAbove => 'Password must be same as above';

  @override
  String get confirmPassword => 'Confirm password';

  @override
  String get customer => 'Customer';

  @override
  String get serviceProvider => 'Service provider';

  @override
  String get welcomeTo => 'Welcome\nto';

  @override
  String get image => 'Image';

  @override
  String get imageDeletedSuccessfully => 'Image deleted successfully';

  @override
  String get postDeletedSuccessfully => 'Post deleted successfully';

  @override
  String get field => 'Field';

  @override
  String get incorrectEmailFormat => 'Incorrect email format';

  @override
  String get governorate => 'Governorate';

  @override
  String get city => 'City';

  @override
  String get address => 'Address';

  @override
  String get description => 'Description';

  @override
  String get deleteImg => 'Are u sure you want to delete this image';

  @override
  String get update => 'Update';

  @override
  String get uploadImages => 'Upload images';

  @override
  String get updateProfile => 'Update profile';

  @override
  String get selectServiceType => 'Select service type';

  @override
  String get selectBrand => 'Please select brand';

  @override
  String get selectModel => 'Please select model';

  @override
  String get selectGovernorate => 'Select governorate';

  @override
  String get serviceName => 'Please enter service name in correct way';

  @override
  String get leaveAComment => 'Leave a comment';

  @override
  String get commentEmpty => 'Please enter at least one char to send comment';

  @override
  String get getStarted => 'Get started';

  @override
  String get signIn => 'Sign in';

  @override
  String get donTHaveAnAccount => 'Don\'t have an account';

  @override
  String get registerNow => 'Register now';

  @override
  String get forgetPassword => 'Forget password';

  @override
  String get login => 'Login';

  @override
  String get deletePost => 'Delete post';

  @override
  String get whatDoYouWantToPost => 'What do you want to post';

  @override
  String get writeABriefDescription => 'Write a brief description';

  @override
  String get price => 'Price';

  @override
  String get hour => 'Hour';

  @override
  String get day => 'Day';

  @override
  String get week => 'Week';

  @override
  String get month => 'Month';

  @override
  String get year => 'Year';

  @override
  String get details => 'Details';

  @override
  String get brand => 'Brand model';

  @override
  String get model => 'Model';

  @override
  String get color => 'Color';

  @override
  String get post => 'Post';

  @override
  String get errDescription => 'Please enter description';

  @override
  String get errPrice => 'Please check price entry';

  @override
  String get checkInput => 'Please check your inputs';

  @override
  String get imageUploadErr => 'Please upload at least on image';

  @override
  String get carDetails => 'Car details';

  @override
  String get distanceKm => 'Distance km';

  @override
  String get spareItemDetails => 'Spare item details';

  @override
  String get itemStatus => 'Item status';

  @override
  String get old => 'Old';

  @override
  String get new_ => 'New';

  @override
  String get yearFrom => 'Year from';

  @override
  String get yearTo => 'Year to';

  @override
  String get settings => 'Settings';

  @override
  String get languageSelect => 'Change language';

  @override
  String get guest => 'Guest';

  @override
  String get alert => 'Alert';

  @override
  String get youMustBeLoggedInToContinue => 'You must be logged in to continue';

  @override
  String get confirm => 'Confirm';

  @override
  String get cancel => 'Cancel';

  @override
  String get warning => 'Warning';

  @override
  String get pleaseSignInToContinueUsingThisFeature =>
      'Please sign in to continue using this feature';

  @override
  String get all => 'All';

  @override
  String get carsForSale => 'Cars for sale';

  @override
  String get carsRental => 'Cars rental';

  @override
  String get roadAssistance => 'Road assistance';

  @override
  String get spareParts => 'Spare parts';

  @override
  String get workshops => 'Workshops';

  @override
  String get selectYear => 'Select year';

  @override
  String get networkError => 'Something went wrong';

  @override
  String get error => 'Error';

  @override
  String get info => 'Info';

  @override
  String get logoutSuccessfully => 'Logout successfully';

  @override
  String get carsForRental => 'Cars for rental';

  @override
  String get carPerUnitOtp => 'One Time Payment';

  @override
  String get carPerUnit => 'Pre';

  @override
  String get uploadOneImageValidation => 'Upload at least one image';

  @override
  String get deleteConfirmationMessage => 'Are you sure about deleting?';

  @override
  String get profileUpdatedSuccessfully => 'Profile updated successfully';

  @override
  String get forgotPasswordVerify => 'Verify';

  @override
  String get privacyMessage1 => 'By continuing, you agree to our';

  @override
  String get privacyMessage2 => 'Privacy Policy';

  @override
  String get validationPrivacyAgreement =>
      'You must agree to the privacy policy';

  @override
  String get postAddedSuccessfully => 'Post added successfully';

  @override
  String yearMustBeGreaterThan(Object n) {
    return 'Year must be greater than $n';
  }

  @override
  String maxFilesValidation(Object n) {
    return 'You can upload only $n images';
  }

  @override
  String validationMaxLength(num n) {
    return 'Max length is $n';
  }

  @override
  String validationMinLength(num n) {
    return 'Min length is $n';
  }

  @override
  String get validationRequired => 'This field is required';

  @override
  String get validationUrl => 'Invalid url';

  @override
  String get validationEmail => 'Invalid email';

  @override
  String get validationPhoneNumberIQ => 'Invalid phone number';
}
