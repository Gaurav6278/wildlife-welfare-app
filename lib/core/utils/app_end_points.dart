class EndPoints {
  static const String BASE_URL = "https://wildlifewelfaresociety.org/api/";
  static const String PDF_LAWS_REGULATION =
      "https://wildlifewelfaresociety.org/api/pdf-english"; //UAT

  static const String BASE_IMAGE_URL =
      "https://wildlifewelfaresociety.org/public/";

  static const String LOGIN = "login";
  static const String REGISTER = "register";
  static String VERIFY_OTP = "verify-otp";
  static String RESEND_OTP = "resend-otp";
  static String FORGOT_PASSWARD_OTP = "forgot-password";
  static const String RESET_PASSWORD = "reset-password";
  static const String GET_NOTIFICATION = "notifications";

  static const String PROFILE_UPDATE = "profile-update/";
  static const String UPDATE_EMAIL_MOBILE = "update-email-mobile/";
  static const String VERIFY_EMAIL_MOBILE_OTP = "profile/verify-otp/";
  static const String CHANGE_PASSWORD = "auth/change-password";

  static String ANIMAL_ENTRY = "animal-entry";
  static String ANIMAL_LIST = "animal-list";
  static String FETCH_ANIMAL_LIST = "animal-data";
  static String FETCH_ANIMAL_PDF = "animal-data/export-pdf";
  static String REPTILE_ENTRY = "reptile-entry";
  static String REPTILE_LIST = "reptile-list";
  static String FETCH_REPTILE_LIST = "reptile-data";
  static String FETCH_REPTILE_PDF = "reptile-data/export-pdf";
  static String PANCHNAMA_ENTRY = "panchnama-entry";
  static String FETCH_PANCHNAMA_LIST = "panchnama-data";
  static String FETCH_PANCHNAMA_PDF = "panchnama-data/export-pdf";
  static String SNAKE_BITE_ENTRY = "snakebite-entry";
  static String ADD_DISCHARGE_DATE = "add-discharge-date/";
  static String SNAKE_SPECIES_LIST = "snakeSpecies-list";
  static String FETCH_SNAKE_BITE_LIST = "snakebite-data";
  static String FETCH_SNAKE_BITE_PDF = "snakebite-data/export-pdf";
  static String ROAD_KILLS_ENTRY = "roadkill-entry";
  static String FETCH_ROAD_KILLS_LIST = "roadkill-data";
  static String FETCH_ROAD_KILLS_PDF = "roadkill-data/export-pdf";
  static const String GETP_ROFILE = "userdata";
  static const String LOGOUT = "logout";
  static const String STATES = "states";
  static const String DISTRICTS_BY_STATE = "states";
}
