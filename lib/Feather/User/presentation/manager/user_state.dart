
abstract class UserState{}

class AppInitialState extends UserState{}

class AnyUserState extends UserState{}

class LoadingLoginState extends UserState{}
class SuccessLoginState extends UserState{}
class FailedLoginState extends UserState{
  String? msg;
  FailedLoginState(this.msg);
}
class ErrorLoginState extends UserState{}


//logout
class LoadingLogoutState extends UserState{}
class SuccessLogoutState extends UserState{
  String? msg;
  SuccessLogoutState({this.msg});
}
class ErrorLogoutState extends UserState{}

//--------------------SETTING-------------------

class LoadingGetPolicyState extends UserState{}
class SuccessGetPolicyState extends UserState{}
class ErrorGetPolicyState extends UserState{}

class LoadingAddPolicyState extends UserState{}
class SuccessAddPolicyState extends UserState{}
class ErrorAddPolicyState extends UserState{}

class LoadingEditPolicyState extends UserState{}
class SuccessEditPolicyState extends UserState{}
class ErrorEditPolicyState extends UserState{}

class LoadingDeletePolicyState extends UserState{}
class SuccessDeletePolicyState extends UserState{}
class ErrorDeletePolicyState extends UserState{}

class LoadingGetSocialMediaState extends UserState{}
class SuccessGetSocialMediaState extends UserState{}
class ErrorGetSocialMediaState extends UserState{}

class LoadingAddSocialMediaState extends UserState{}
class SuccessAddSocialMediaState extends UserState{}
class ErrorAddSocialMediaState extends UserState{}

class LoadingEditSocialMediaState extends UserState{}
class SuccessEditSocialMediaState extends UserState{}
class ErrorEditSocialMediaState extends UserState{}

class LoadingDeleteSocialMediaState extends UserState{}
class SuccessDeleteSocialMediaState extends UserState{}
class ErrorDeleteSocialMediaState extends UserState{}

class LoadingGetTimesState extends UserState{}
class SuccessGetTimesState extends UserState{}
class ErrorGetTimesState extends UserState{}

class LoadingAddTimesState extends UserState{}
class SuccessAddTimesState extends UserState{}
class ErrorAddTimesState extends UserState{}

class LoadingEditTimesState extends UserState{}
class SuccessEditTimesState extends UserState{}
class ErrorEditTimesState extends UserState{}

class LoadingDeleteTimesState extends UserState{}
class SuccessDeleteTimesState extends UserState{}
class ErrorDeleteTimesState extends UserState{}
