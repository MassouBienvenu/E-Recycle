import '../data/model/response/language_model.dart';

class AppConstants {
  static const String APP_NAME = 'E-Recycle';

  static const String BASE_URL = 'https://ewaste.nikelauto.com/api';
  static const String LOGIN_URI = '/auth/login';
  static const String FORGET_PASSWORD_URI = '/auth/forgot-password';
  static const String REGISTER_URI = '/auth/register';
  static const String CUSTOMER_INFO_URI = '/auth/me';
  static const String UPDATE_PROFILE_URI = '/auth/user/update';
  static const String SEND_QRCODE_URI = '/depots';

  // Shared Key
  static const String THEME = 'erecyle_theme';
  static const String TOKEN = 'erecyle_token';
  static const String INTRO = 'erecyle_intro';
  static const String USER_DATA = 'userData';
  static const String hide_disc = 'hide_disclamer';

  static const String USER_NUMBER = 'user_number';

  static List<LanguageModel> languages = [
    LanguageModel(
        imageUrl: "",
        languageName: 'Francais',
        countryCode: 'FR',
        languageCode: 'fr'),
  ];
}
