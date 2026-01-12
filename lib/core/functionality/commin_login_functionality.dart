import '../../features/model/login_response_model.dart';
import '../common_ui/commonStrings.dart';
import '../common_ui/local_storage.dart';

class CommonLoginFunctionality {
  Future saveToLocalStorage(LoginResponseModel? loginResponse) async {
    Prefs.write(Prefs.loginType, "login");

    Prefs.write(Prefs.TOKEN, "Bearer ${loginResponse?.data?.token}");
    Prefs.write(Prefs.UserId, loginResponse?.data?.id);
    Prefs.write(Prefs.Name, loginResponse?.data?.name ?? "");
    Prefs.write(Prefs.UserEmail, loginResponse?.data?.email.toString());
    Prefs.write(Prefs.UserPhone, loginResponse?.data?.phone ?? "");
    Prefs.write(Prefs.DOB, loginResponse?.data?.dob ?? "");
    Prefs.write(Prefs.Address, loginResponse?.data?.address ?? "");
    Prefs.write(Prefs.City, loginResponse?.data?.city ?? "");
    Prefs.write(Prefs.State, loginResponse?.data?.state ?? "");
    Prefs.write(Prefs.Qualification, loginResponse?.data?.qualification ?? "");
    Prefs.write(Prefs.Gender, loginResponse?.data?.gender ?? "");
    Prefs.write(Prefs.ProfilePhoto, loginResponse?.data?.profilePhoto ?? "");
    Prefs.write(
        Prefs.AadharPhotoFront, loginResponse?.data?.aadharPhotoFront ?? "");
    Prefs.write(
        Prefs.AadharPhotoBack, loginResponse?.data?.aadharPhotoBack ?? "");

    print("Check Store Value ${loginResponse?.data?.email.toString()}");

    CommonStrings.token = loginResponse?.data?.token ?? "";

    //save obj
    Prefs.writeObj(Prefs.USER_DATA, loginResponse);

    Prefs.write(Prefs.isVerified, loginResponse?.data?.verified ?? 0);


  }
}
