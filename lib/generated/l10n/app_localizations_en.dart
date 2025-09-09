// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'ShartFlix';

  @override
  String get home => 'Home';

  @override
  String get profile => 'Profile';

  @override
  String get login => 'Login';

  @override
  String get register => 'Register';

  @override
  String get email => 'Email';

  @override
  String get password => 'Password';

  @override
  String get name => 'Name';

  @override
  String get passwordAgain => 'Password Again';

  @override
  String get forgotPassword => 'Forgot Password?';

  @override
  String get dontHaveAccount => 'Don\'t have an account?';

  @override
  String get haveAccount => 'Already have an account?';

  @override
  String get signUp => 'Sign Up';

  @override
  String get signIn => 'Sign In';

  @override
  String get loginWithCredentials => 'Login with your credentials';

  @override
  String get createAccount => 'Create Account';

  @override
  String get enterCredentialsToRegister => 'Enter your credentials to register';

  @override
  String get emailRequired => 'Email is required';

  @override
  String get validEmailRequired => 'Please enter a valid email';

  @override
  String get passwordRequired => 'Password is required';

  @override
  String get passwordMinLength => 'Password must be at least 6 characters';

  @override
  String get nameRequired => 'Name is required';

  @override
  String get validNameRequired => 'Please enter a valid name';

  @override
  String get passwordAgainRequired => 'Password again is required';

  @override
  String get passwordsDoNotMatch => 'Passwords do not match';

  @override
  String get acceptTerms => 'I have read and accept the';

  @override
  String get termsAndConditions => 'terms and conditions';

  @override
  String get pleaseReadTerms =>
      'Please read the terms and conditions to continue.';

  @override
  String get acceptTermsError => 'Please accept the terms and conditions';

  @override
  String get uploadPhoto => 'Upload Photo';

  @override
  String get uploadPhotoDescription =>
      'You can upload an image for your profile photo';

  @override
  String get continueText => 'Continue';

  @override
  String get skip => 'Skip';

  @override
  String get imageSelectedSuccessfully => 'Image selected successfully!';

  @override
  String imageSelectionError(String error) {
    return 'Error occurred while selecting image: $error';
  }

  @override
  String get addPhoto => 'Add Photo';

  @override
  String get favorites => 'Favorites';

  @override
  String get noFavoriteMovies => 'No favorite movies found';

  @override
  String get tryAgain => 'Try Again';

  @override
  String get noMoviesFound => 'No movies found';

  @override
  String get readMore => 'Read More';

  @override
  String get readLess => 'Read Less';

  @override
  String get limitedOffer => 'Limited Offer';

  @override
  String get bonusesYouWillReceive => 'Bonuses You Will Receive';

  @override
  String get selectJetonPackage => 'Select a jeton package to unlock';

  @override
  String get viewAllJeton => 'View All Jeton';

  @override
  String get jetonPackageDescription =>
      'Choose your jeton package to earn bonuses and unlock new episodes!';

  @override
  String get pageNotFound => 'Page not found';

  @override
  String get jeton => 'Jeton';

  @override
  String get weekly => 'Weekly';
}
