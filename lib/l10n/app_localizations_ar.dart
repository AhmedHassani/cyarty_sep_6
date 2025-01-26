// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get noMessagesFound => 'لا توجد رسائل الى الان, قم بارسال رسالة';

  @override
  String get roomDeletedSuccessfully => 'تم حذف الدردشة بنجاح';

  @override
  String get unsupportedMessage =>
      'هذه الرسالة غير مدعومة الرجاء تحديث التطبيق لاخر نسخة';

  @override
  String otpMessageBody(Object n, Object account) {
    return 'يرجى إدخال الرمز المكون من $n أرقام المرسل إلى حسابك $account';
  }

  @override
  String get noComments => 'لا توجد تعليقات';

  @override
  String get otpIsNotValid => 'يجب ان يحتوي الرمز على ٦ احرف او ارقام';

  @override
  String get otpPageDidNotGetCode => 'لم تتلقى الرمز؟';

  @override
  String get otpPageResendCode => 'إعادة إرسال الرمز';

  @override
  String otpPageCountDown(Object n) {
    return 'سيتم إعادة إرسال الرمز خلال $n ثانية';
  }

  @override
  String get systemLanguage => 'اللغة';

  @override
  String get language => 'اللغة';

  @override
  String get systemTheme => 'المظهر';

  @override
  String get lightTheme => 'فاتح';

  @override
  String get darkTheme => 'داكن';

  @override
  String get theme => 'المظهر';

  @override
  String get refresh => 'تحديث';

  @override
  String get requiredValidation => 'هذا الحقل مطلوب';

  @override
  String get shareImage => 'شارك صورة';

  @override
  String get gallery => 'المعرض';

  @override
  String get takePicture => 'التقط صورة';

  @override
  String get home => 'الرئيسية';

  @override
  String get services => 'الخدمات';

  @override
  String get pleaseEnterYourFullName => 'يرجى ادخال الاسم بصورة كاملة';

  @override
  String get pleaseMakeSureThePhoneNumberIsCorrect =>
      'يرجى التئكد من صحة رقم الهاتف ';

  @override
  String get pleaseSelectTheServiceType => 'يرجى اختيار نوع الخدمة';

  @override
  String get pleaseMakeSureThatTheServiceNameIsCorrect =>
      'يرجى التئكد من صحة اسم الخدمة';

  @override
  String get pleaseSelectAGovernorate => 'يرجى اختيار المحافظة';

  @override
  String get pleaseSelectACity => 'يرجى اختيار المدينة ';

  @override
  String get profile => 'الملف الشخصي';

  @override
  String get otpSentSuccessfully => 'تم ارسال الرمز بنجاح';

  @override
  String get imagesCompressionError => 'فشل في معالجة الصور';

  @override
  String get pleaseCompleteYourProfile => 'يرجى اكمال الملف الشخصي';

  @override
  String get pleaseCompleteYourProfileDescription =>
      'يرجى اكمال الملف الشخصي لتتمكن من استخدام التطبيق';

  @override
  String get pressBackAgainToExit => 'اضغط مرة اخرى للخروج';

  @override
  String get myPosts => 'منشوراتي';

  @override
  String get logout => 'تسجيل الخروج';

  @override
  String get verify => 'تفعيل الحساب';

  @override
  String get weHaveSentA_6DigitOtpToYourPhone =>
      'ارسلنا لك رمز يتكون من ٦ احرف او ارقام';

  @override
  String get otpShouldBe_6Digits => 'يجب ان يتكون الرمز من ٦ احرف و ارقام';

  @override
  String get otp => 'الرمز';

  @override
  String get resend => 'اعادة ارسال';

  @override
  String get signUp => 'تسجيل';

  @override
  String get readMore => 'قرآة المزيد';

  @override
  String get search => 'بحث';

  @override
  String get deleteRoom => 'هل انت متأكد من حذف الدردشة ?';

  @override
  String get yes => 'نعم';

  @override
  String get no => 'كلا';

  @override
  String get sendAMessage => 'الرسالة';

  @override
  String get forgotPassword => 'هل نسيت كلمة المرور؟';

  @override
  String get passwordShouldBeAtLeast_6Digits =>
      'يجب ان تتكون كلمة المرور على الاقل من ٦ احرف او ارقام';

  @override
  String get newPassword => 'كلمة مرور جديدة';

  @override
  String get fullNameShouldNotBeEmpty => 'صيغة الاسم غير صحيحة';

  @override
  String get fullName => 'الاسم كامل';

  @override
  String get defaultErrorMessage => 'حدث خطأ, يرجى المحاولة مرة اخرى';

  @override
  String get registeredSuccessfully => 'تم التسجيل بنجاح';

  @override
  String get passwordResetSuccessfully => 'تم اعادة تعيين كلمة المرور بنجاح';

  @override
  String get notifications => 'الاشعارات';

  @override
  String get noItemsFoundIndicatorBuilderMessage => 'لا توجد بيانات';

  @override
  String get firstPageErrorIndicatorBuilderMessage =>
      'حدث خطأ, يرجى المحاولة مرة اخرى';

  @override
  String get newPageErrorIndicatorBuilderMessage =>
      'حدث خطأ, يرجى المحاولة مرة اخرى';

  @override
  String get phoneNumber => 'رقم الهاتف';

  @override
  String get phoneNumberShouldBeAtLeast_10Number =>
      'يجب ان يتكون رقم الهاتف على الاقل من ١٠ ارقام';

  @override
  String get password => 'كلمة المرور';

  @override
  String get passwordMustBeSameAsAbove =>
      'يجب ان يكون الرمز مطابق لكلمة المرور';

  @override
  String get confirmPassword => 'تأكيد كلمة المرور';

  @override
  String get customer => 'الزبون';

  @override
  String get serviceProvider => 'مزود الخدمة';

  @override
  String get welcomeTo => 'مرحبا\nبك';

  @override
  String get image => 'صورة';

  @override
  String get imageDeletedSuccessfully => 'تم حذف الصورة بنجاح';

  @override
  String get postDeletedSuccessfully => 'تم حذف المنشور بنجاح';

  @override
  String get field => 'النطاق';

  @override
  String get incorrectEmailFormat => 'صيغة البريد الالكتروني غير صحيحة';

  @override
  String get governorate => 'المحافظة';

  @override
  String get city => 'المدينة';

  @override
  String get address => 'العنوان';

  @override
  String get description => 'الوصف';

  @override
  String get deleteImg => 'هل انت متأكد من حذف الصورة؟';

  @override
  String get update => 'تحديث';

  @override
  String get uploadImages => 'رفع الصور';

  @override
  String get updateProfile => 'تحديث الملف الشخصي';

  @override
  String get selectServiceType => 'يرجى اختيار نوع الخدمة';

  @override
  String get selectBrand => 'يرجى التئكد من اختيار الماركه';

  @override
  String get selectModel => 'يرجى التئكد من اختيار موديل';

  @override
  String get selectGovernorate => 'يرجى اختيار المحافظة';

  @override
  String get serviceName => 'يرجى ادخال عنوان الخدمه';

  @override
  String get leaveAComment => 'اترك تعليق';

  @override
  String get commentEmpty => 'يجب ان يحتوي التعليق على حرف واحد على الاقل';

  @override
  String get getStarted => 'ابدأ';

  @override
  String get signIn => 'تسجيل الدخول';

  @override
  String get donTHaveAnAccount => 'ليس لديك حساب؟';

  @override
  String get registerNow => 'سجل الان';

  @override
  String get forgetPassword => 'نسيت كلمة المرور';

  @override
  String get login => 'تسجيل دخول';

  @override
  String get deletePost => 'حذف المنشور';

  @override
  String get whatDoYouWantToPost => 'ماذا تريد أن تنشر؟';

  @override
  String get writeABriefDescription => 'اكتب وصفًا موجزًا';

  @override
  String get price => 'السعر';

  @override
  String get hour => 'ساعة';

  @override
  String get day => 'يوم';

  @override
  String get week => 'اسبوع';

  @override
  String get month => 'شهر';

  @override
  String get year => 'سنة';

  @override
  String get details => 'تفاصيل';

  @override
  String get brand => 'ماركة';

  @override
  String get model => 'موديل';

  @override
  String get color => 'الون';

  @override
  String get post => 'نشر';

  @override
  String get errDescription => 'يرجى ادخال التفاصيل';

  @override
  String get errPrice => 'يرجى التئكد من ادخال السعر بصورة صحيحة';

  @override
  String get checkInput => 'يرجى التئكد من ادخال الحقول جميعها';

  @override
  String get imageUploadErr => 'يرجى التئكد من رفع صورة واحدة على الاقل';

  @override
  String get carDetails => 'تفاصيل السيارة';

  @override
  String get distanceKm => 'المسافة (كم)';

  @override
  String get spareItemDetails => 'تفاصيل قطع الغيار';

  @override
  String get itemStatus => 'حالة العنصر';

  @override
  String get old => 'قديم';

  @override
  String get new_ => 'جديد';

  @override
  String get yearFrom => 'من سنة';

  @override
  String get yearTo => 'الى سنة';

  @override
  String get settings => 'الاعدادات';

  @override
  String get languageSelect => 'اختر اللغة';

  @override
  String get guest => 'ضيف';

  @override
  String get alert => 'تنبيه';

  @override
  String get youMustBeLoggedInToContinue => 'يجب تسجيل دخول للاستمرار';

  @override
  String get confirm => 'موافق';

  @override
  String get cancel => 'الغاء';

  @override
  String get warning => 'تنبيه';

  @override
  String get pleaseSignInToContinueUsingThisFeature =>
      'الرجاء تسجيل الدخول اولا للاستمرار';

  @override
  String get all => 'الكل';

  @override
  String get carsForSale => 'سيارات للبيع';

  @override
  String get carsRental => 'سيارات للايجار';

  @override
  String get roadAssistance => 'خدمات الطريق';

  @override
  String get spareParts => 'قطع الغيار';

  @override
  String get workshops => 'ورش العمل';

  @override
  String get selectYear => 'اختر السنة';

  @override
  String get networkError => 'خطأ في الاتصال';

  @override
  String get error => 'خطأ';

  @override
  String get info => 'معلومات';

  @override
  String get logoutSuccessfully => 'تم تسجيل الخروج بنجاح';

  @override
  String get carsForRental => 'سيارات للايجار';

  @override
  String get carPerUnitOtp => 'دفع مرة واحدة';

  @override
  String get carPerUnit => 'مدة';

  @override
  String get uploadOneImageValidation => 'ارفق صورة واحدة على الاقل';

  @override
  String get deleteConfirmationMessage => 'هل انت متأكد من الحذف؟';

  @override
  String get profileUpdatedSuccessfully => 'تم تحديث الملف الشخصي بنجاح';

  @override
  String get forgotPasswordVerify => 'تحقق';

  @override
  String get privacyMessage1 => 'الموافقة على ';

  @override
  String get privacyMessage2 => 'سياسة الخصوصية';

  @override
  String get validationPrivacyAgreement => 'الرجاء الموافقة على سياسة الخصوصية';

  @override
  String get postAddedSuccessfully => 'تم اضافة المنشور بنجاح';

  @override
  String yearMustBeGreaterThan(Object n) {
    return 'يجب ان تكون السنة اكبر من $n';
  }

  @override
  String maxFilesValidation(Object n) {
    return 'لا يمكنك اختيار اكثر من $n صور';
  }

  @override
  String validationMaxLength(num n) {
    return 'يجب ان يكون $n على الاكثر';
  }

  @override
  String validationMinLength(num n) {
    return 'يجب ان يكون $n على الاقل';
  }

  @override
  String get validationRequired => 'هذا الحقل مطلوب';

  @override
  String get validationUrl => 'صيغة الرابط غير صحيحة';

  @override
  String get validationEmail => 'صيغة البريد الالكتروني غير صحيحة';

  @override
  String get validationPhoneNumberIQ => 'صيغة رقم الهاتف غير صحيحة';
}
