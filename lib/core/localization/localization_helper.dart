import 'package:flutter/material.dart';
import 'package:shartflix/generated/l10n/app_localizations.dart';

class LocalizationHelper {
  static AppLocalizations of(BuildContext context) {
    return AppLocalizations.of(context)!;
  }
  
  static String getAppName(BuildContext context) {
    return of(context).appName;
  }
  
  static String getHome(BuildContext context) {
    return of(context).home;
  }
  
  static String getProfile(BuildContext context) {
    return of(context).profile;
  }
  
  static String getLogin(BuildContext context) {
    return of(context).login;
  }
  
  static String getRegister(BuildContext context) {
    return of(context).register;
  }
  
  static String getEmail(BuildContext context) {
    return of(context).email;
  }
  
  static String getPassword(BuildContext context) {
    return of(context).password;
  }
  
  static String getName(BuildContext context) {
    return of(context).name;
  }
  
  static String getPasswordAgain(BuildContext context) {
    return of(context).passwordAgain;
  }
  
  static String getForgotPassword(BuildContext context) {
    return of(context).forgotPassword;
  }
  
  static String getDontHaveAccount(BuildContext context) {
    return of(context).dontHaveAccount;
  }
  
  static String getHaveAccount(BuildContext context) {
    return of(context).haveAccount;
  }
  
  static String getSignUp(BuildContext context) {
    return of(context).signUp;
  }
  
  static String getSignIn(BuildContext context) {
    return of(context).signIn;
  }
  
  static String getLoginWithCredentials(BuildContext context) {
    return of(context).loginWithCredentials;
  }
  
  static String getCreateAccount(BuildContext context) {
    return of(context).createAccount;
  }
  
  static String getEnterCredentialsToRegister(BuildContext context) {
    return of(context).enterCredentialsToRegister;
  }
  
  static String getEmailRequired(BuildContext context) {
    return of(context).emailRequired;
  }
  
  static String getValidEmailRequired(BuildContext context) {
    return of(context).validEmailRequired;
  }
  
  static String getPasswordRequired(BuildContext context) {
    return of(context).passwordRequired;
  }
  
  static String getPasswordMinLength(BuildContext context) {
    return of(context).passwordMinLength;
  }
  
  static String getNameRequired(BuildContext context) {
    return of(context).nameRequired;
  }
  
  static String getValidNameRequired(BuildContext context) {
    return of(context).validNameRequired;
  }
  
  static String getPasswordAgainRequired(BuildContext context) {
    return of(context).passwordAgainRequired;
  }
  
  static String getPasswordsDoNotMatch(BuildContext context) {
    return of(context).passwordsDoNotMatch;
  }
  
  static String getAcceptTerms(BuildContext context) {
    return of(context).acceptTerms;
  }
  
  static String getTermsAndConditions(BuildContext context) {
    return of(context).termsAndConditions;
  }
  
  static String getPleaseReadTerms(BuildContext context) {
    return of(context).pleaseReadTerms;
  }
  
  static String getAcceptTermsError(BuildContext context) {
    return of(context).acceptTermsError;
  }
  
  static String getUploadPhoto(BuildContext context) {
    return of(context).uploadPhoto;
  }
  
  static String getUploadPhotoDescription(BuildContext context) {
    return of(context).uploadPhotoDescription;
  }
  
  static String getContinue(BuildContext context) {
    return of(context).continueText;
  }
  
  static String getSkip(BuildContext context) {
    return of(context).skip;
  }
  
  static String getImageSelectedSuccessfully(BuildContext context) {
    return of(context).imageSelectedSuccessfully;
  }
  
  static String getImageSelectionError(BuildContext context, String error) {
    return of(context).imageSelectionError(error);
  }
  
  static String getAddPhoto(BuildContext context) {
    return of(context).addPhoto;
  }
  
  static String getFavorites(BuildContext context) {
    return of(context).favorites;
  }
  
  static String getNoFavoriteMovies(BuildContext context) {
    return of(context).noFavoriteMovies;
  }
  
  static String getTryAgain(BuildContext context) {
    return of(context).tryAgain;
  }
  
  static String getNoMoviesFound(BuildContext context) {
    return of(context).noMoviesFound;
  }
  
  static String getReadMore(BuildContext context) {
    return of(context).readMore;
  }
  
  static String getReadLess(BuildContext context) {
    return of(context).readLess;
  }
  
  static String getLimitedOffer(BuildContext context) {
    return of(context).limitedOffer;
  }
  
  static String getBonusesYouWillReceive(BuildContext context) {
    return of(context).bonusesYouWillReceive;
  }
  
  static String getSelectJetonPackage(BuildContext context) {
    return of(context).selectJetonPackage;
  }
  
  static String getViewAllJeton(BuildContext context) {
    return of(context).viewAllJeton;
  }
  
  static String getJetonPackageDescription(BuildContext context) {
    return of(context).jetonPackageDescription;
  }
  
  static String getPageNotFound(BuildContext context) {
    return of(context).pageNotFound;
  }
  
  static String getJeton(BuildContext context) {
    return of(context).jeton;
  }
  
  static String getWeekly(BuildContext context) {
    return of(context).weekly;
  }
}
