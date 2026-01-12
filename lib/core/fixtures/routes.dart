import 'package:get/get_navigation/src/routes/get_route.dart';
import 'package:wildlife_welfare/features/binding/notification__binding.dart';
import 'package:wildlife_welfare/features/screens/notificationScreenContainer.dart';

import '../../features/binding/animal_entry_binding.dart';
import '../../features/binding/animal_list_binding.dart';
import '../../features/binding/code_verification_binding.dart';
import '../../features/binding/dashboardScreenBinding.dart';
import '../../features/binding/edir_profile_binding.dart';
import '../../features/binding/forestPanchnama_list_binding.dart';
import '../../features/binding/forest_panchnama_binding.dart';
import '../../features/binding/forget_password_binding.dart';
import '../../features/binding/languageBinding.dart';
import '../../features/binding/login_binding.dart';
import '../../features/binding/reptile_entry_binding.dart';
import '../../features/binding/reptile_list_binding.dart';
import '../../features/binding/reset_password_binding.dart';
import '../../features/binding/road_kills_binding.dart';
import '../../features/binding/signup_binding.dart';
import '../../features/binding/snakeBite_list_binding.dart';
import '../../features/binding/snake_bite_binding.dart';
import '../../features/screens/animal_entry_screen.dart';
import '../../features/screens/code_verification_screen.dart';
import '../../features/screens/dashboardScreen.dart';
import '../../features/screens/editProfileScreen.dart';
import '../../features/screens/fetch_animalList_screen.dart';
import '../../features/screens/fetch_forestPanchnama_screen.dart';
import '../../features/screens/fetch_reptileList_screen.dart';
import '../../features/screens/fetch_roadKillsList_screen.dart';
import '../../features/screens/fetch_snakeBite_screen.dart';
import '../../features/screens/first_aid_Screen.dart';
import '../../features/screens/forest_panchnama_screen.dart';
import '../../features/screens/forget_password_screen.dart';
import '../../features/screens/intruction_details_Screen.dart';
import '../../features/screens/login_screen.dart';
import '../../features/screens/reptile_entry_screen.dart';
import '../../features/screens/requestSendScreen.dart';
import '../../features/screens/reset_Password_screen.dart';
import '../../features/screens/road_kills_screen.dart';
import '../../features/screens/sign_up_screen.dart';
import '../../features/screens/snake_bite_screen.dart';
import '../../features/screens/veify_otp_screen.dart';
import '../../features/showcase/splash_page.dart';
import '../common_ui/commonStrings.dart';
import '../network_utility/binding/network_binding.dart';

class Routes {
  Routes._();

  static const String INITIAL = "/";
  static const String welcome = "/welcome";
  static const String confirm_otp = "/confirm_otp";
  static const String login = "/login";
  static const String signup = "/signup";
  static const String ForgetPasswordScreen = "/ForgetPasswordScreen";
  static const String CodeVerificationScreen = "/CodeVerificationScreen";
  static const String ResetPasswordScreen = "/ResetPasswordScreen";
  static const String Dashboard = "/Dashboard";
  static const String EditProfileScreen = "/EditProfileScreen";
  static const String NotificationListScreen = "/NotificationListScreen";
  static const String AnimalEntry = "/AnimalEntry";
  static const String FetchAnimalList = "/FetchAnimalList";
  static const String ReptileEntry = "/ReptileEntry";
  static const String FetchReptileList = "/FetchReptileList";
  static const String RequestSendScreen = "/RequestSendScreen";
  static const String IntructionDetailsScreen = "/IntructionDetailsScreen";
  static const String PanchnamaEntry = "/PanchnamaEntry";
  static const String FetchPanchnamaList = "/FetchPanchnamaList";
  static const String SnakeBiteEntry = "/SnakeBiteEntry";
  static const String RoadKillsEntry = "/RoadKillsEntry";
  static const String FetchRoadKillsList = "/FetchRoadKillsList";
  static const String FetchSnakeBiteList = "/FetchSnakeBiteList";
  static const String FirstAidScreen = "/FirstAidScreen";
}

List<GetPage> AppPages() => [
      GetPage(
        name: Routes.INITIAL,
        page: () => const SplashScreen(),
        fullscreenDialog: true,
        binding: NetworkBinding(),
        transition: CommonStrings.transition,
        transitionDuration:
            const Duration(milliseconds: CommonStrings.transitionDuration),
      ),
      GetPage(
        name: Routes.NotificationListScreen,
        binding: NotificationScreenBinding(),
        page: () => NotificationScreen(),
        transition: CommonStrings.transition,
        fullscreenDialog: true,
        transitionDuration:
            const Duration(milliseconds: CommonStrings.transitionDuration),
      ),
      GetPage(
        name: Routes.login,
        page: () => LoginScreen(),
        transition: CommonStrings.transition,
        binding: LoginBinding(),
        fullscreenDialog: true,
        transitionDuration:
            const Duration(milliseconds: CommonStrings.transitionDuration),
      ),
      GetPage(
        name: Routes.signup,
        page: () => SignUpScreen(),
        binding: SignUpBinding(),
        transition: CommonStrings.transition,
        fullscreenDialog: true,
        transitionDuration:
            const Duration(milliseconds: CommonStrings.transitionDuration),
      ),
      GetPage(
        name: Routes.ForgetPasswordScreen,
        page: () => ForgetPasswordScreen(),
        transition: CommonStrings.transition,
        binding: ForgetPasswordBinding(),
        fullscreenDialog: true,
        transitionDuration:
            const Duration(milliseconds: CommonStrings.transitionDuration),
      ),
      GetPage(
        name: Routes.CodeVerificationScreen,
        page: () => CodeVerificationScreen(),
        binding: CodeVerificationBinding(),
        transition: CommonStrings.transition,
        fullscreenDialog: true,
        transitionDuration:
            const Duration(milliseconds: CommonStrings.transitionDuration),
      ),
      GetPage(
        name: Routes.ResetPasswordScreen,
        page: () => ResetPasswordScreen(),
        binding: ResetPasswordBinding(),
        transition: CommonStrings.transition,
        fullscreenDialog: true,
        transitionDuration:
            const Duration(milliseconds: CommonStrings.transitionDuration),
      ),
      GetPage(
        name: Routes.confirm_otp,
        page: () => const VerifyOtpScreen(),
        fullscreenDialog: true,
        transition: CommonStrings.transition,
        transitionDuration:
            const Duration(milliseconds: CommonStrings.transitionDuration),
      ),
      GetPage(
        name: Routes.Dashboard,
        page: () => const DashboardScreen(),
        binding: DashboardScreenBinding(),
        transition: CommonStrings.transition,
        fullscreenDialog: true,
        transitionDuration:
            const Duration(milliseconds: CommonStrings.transitionDuration),
      ),
      GetPage(
        name: Routes.AnimalEntry,
        page: () => AnimalEntryScreen(),
        binding: AnimalEntryBinding(),
        transition: CommonStrings.transition,
        fullscreenDialog: true,
        transitionDuration:
            const Duration(milliseconds: CommonStrings.transitionDuration),
      ),
      GetPage(
        name: Routes.FetchAnimalList,
        page: () => FetchAnimalListScreen(),
        binding: AnimalListBinding(),
        transition: CommonStrings.transition,
        fullscreenDialog: true,
        transitionDuration:
            const Duration(milliseconds: CommonStrings.transitionDuration),
      ),
      GetPage(
        name: Routes.ReptileEntry,
        page: () => ReptileEntryScreen(),
        binding: ReptileEntryBinding(),
        transition: CommonStrings.transition,
        fullscreenDialog: true,
        transitionDuration:
            const Duration(milliseconds: CommonStrings.transitionDuration),
      ),
      GetPage(
        name: Routes.FetchReptileList,
        page: () => FetchReptileListScreen(),
        binding: ReptileListBinding(),
        transition: CommonStrings.transition,
        fullscreenDialog: true,
        transitionDuration:
            const Duration(milliseconds: CommonStrings.transitionDuration),
      ),
      GetPage(
        name: Routes.RequestSendScreen,
        page: () => const RequestSendScreen(),
        transition: CommonStrings.transition,
        fullscreenDialog: true,
        transitionDuration:
            const Duration(milliseconds: CommonStrings.transitionDuration),
      ),
      GetPage(
        name: Routes.IntructionDetailsScreen,
        page: () => const InstructionDetailsScreen(),
        binding: LanguageBinding(),
        transition: CommonStrings.transition,
        fullscreenDialog: true,
        transitionDuration:
            const Duration(milliseconds: CommonStrings.transitionDuration),
      ),
      GetPage(
        name: Routes.PanchnamaEntry,
        page: () => ForestPanchnamaScreen(),
        binding: ForestPanchnamaBinding(),
        transition: CommonStrings.transition,
        fullscreenDialog: true,
        transitionDuration:
            const Duration(milliseconds: CommonStrings.transitionDuration),
      ),
      GetPage(
        name: Routes.SnakeBiteEntry,
        page: () => SnakeBiteScreen(),
        binding: SnakeBiteBinding(),
        transition: CommonStrings.transition,
        fullscreenDialog: true,
        transitionDuration:
            const Duration(milliseconds: CommonStrings.transitionDuration),
      ),
      GetPage(
        name: Routes.RoadKillsEntry,
        page: () => RoadKillsScreen(),
        binding: RoadKillsBinding(),
        transition: CommonStrings.transition,
        fullscreenDialog: true,
        transitionDuration:
            const Duration(milliseconds: CommonStrings.transitionDuration),
      ),
      GetPage(
        name: Routes.FetchRoadKillsList,
        page: () => FetchRoadKillsScreen(),
        binding: RoadKillsBinding(),
        transition: CommonStrings.transition,
        fullscreenDialog: true,
        transitionDuration:
            const Duration(milliseconds: CommonStrings.transitionDuration),
      ),
      GetPage(
        name: Routes.FetchSnakeBiteList,
        page: () => FetchSnakeBiteScreen(),
        binding: SnakeBiteListBinding(),
        transition: CommonStrings.transition,
        fullscreenDialog: true,
        transitionDuration:
            const Duration(milliseconds: CommonStrings.transitionDuration),
      ),
      GetPage(
        name: Routes.FetchPanchnamaList,
        page: () => FetchForestPanchnamaScreen(),
        binding: ForestPanchnamaListBinding(),
        transition: CommonStrings.transition,
        fullscreenDialog: true,
        transitionDuration:
            const Duration(milliseconds: CommonStrings.transitionDuration),
      ),
      GetPage(
        name: Routes.FirstAidScreen,
        page: () => const FirstAidScreen(),
        transition: CommonStrings.transition,
        fullscreenDialog: true,
        transitionDuration:
            const Duration(milliseconds: CommonStrings.transitionDuration),
      ),
      GetPage(
        name: Routes.EditProfileScreen,
        page: () => const EditProfileScreen(),
        transition: CommonStrings.transition,
        binding: EditProfileBinding(),
        fullscreenDialog: true,
        transitionDuration:
            const Duration(milliseconds: CommonStrings.transitionDuration),
      ),
    ];
