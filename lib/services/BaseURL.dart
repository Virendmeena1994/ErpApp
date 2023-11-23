class BaseURL {

  static final String _baseUrl = "http://101.53.144.83:801/Zapurse2_o";
  static final String _baseUrl_recharge = "http://101.53.144.83:801/Zapurse2_o";
  static final String verificaitonURL = "https://kyc-api.aadhaarkyc.io/api/v1";
  static var token = 'SalesAppFd454fF45tadfl464ak4wkjprjwesd33';
  static var getServiceList = "$_baseUrl/User/GetCategoryAllInformation";
  static var addPartner = "$_baseUrl/User/AddPartnerDetails";
  static var addUserInformation = "$_baseUrl/User/Add";
  static var savePurchaseData = "$_baseUrl/User/SavePurchaseData";
  static var getUserTypes = "$_baseUrl/User/GetUserType";
  static var getRoles = "$_baseUrl/User/GetUserType";
  static var getOperators = "$_baseUrl/User/GetData";
  static var getAepsBanks = "$_baseUrl/AEPS/GetAEPSBank";
  static var addSystemUser = "$_baseUrl/User/AddSystemUserDetails";
  static var userLogin = "$_baseUrl/User/Login";
  static var walletBalance = "$_baseUrl_recharge/Rolemaster/WalletBalanceShow";
  static var checkUser = "$_baseUrl/User/Reset";
  static var addBeneficiary = "$_baseUrl_recharge/CommissionMaster/ADMIN_DMT_Beneficiary_Save";
  static var beneficiaryList = "$_baseUrl_recharge/CommissionMaster/ADMIN_DMT_Beneficiary_List";
  static var addRemitter = "$_baseUrl_recharge/CommissionMaster/Admin_DMT_Remitter_Save";
  static var remitterLogin = "$_baseUrl_recharge/CommissionMaster/ADMIN_DMT_Remitter_LOGIN";
  static var getMobilePlans = "$_baseUrl_recharge/MobileRecharge/GetMobilePlans";
  static var rechargeRequest = "$_baseUrl_recharge/MobileRecharge/RechargeRequest";
  static var getRoleseGroup = "$_baseUrl_recharge/RoleMaster/FillDepartmentandGroupMaster?";
  static var getApproveRejectRecharge = "$_baseUrl_recharge/Client/GetClientDetails";
  static var getHistoryRecharge = "$_baseUrl_recharge/Client/WalletRechargeHistory";
  static var rechargeApproveReject = "$_baseUrl_recharge/Client/AcceptRejectRequest";
  static var getBankList = "$_baseUrl_recharge/Client/GetCompanyBankDetForDropDown";
  static var walletRechargeRequest = "$_baseUrl_recharge/Client/ClientWalletRequest";
  static var uploadPan = "$_baseUrl/User/UploadPan";
  static var uploadAadhar = "$_baseUrl/User/UploadAadhar";
  static var mobileVerify = "$_baseUrl/User/VerifyMobile";
  static var panVerify = "$verificaitonURL/pan/pan";
  static var aadharOTP = "$verificaitonURL/aadhaar-v2/generate-otp";
  static var verifiyAadhar = "$verificaitonURL/aadhaar-v2/submit-otp";


}