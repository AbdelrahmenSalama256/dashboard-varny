
abstract class AccountsState{}

class AccountsInitialState extends AccountsState{}

class AnyAccountsState extends AccountsState{}

//--------------VENDOR------------------

class LeadingGetVendorState extends AccountsState{}
class SuccessGetVendorState extends AccountsState{}
class ErrorGetVendorState extends AccountsState{}

class LeadingAddVendorState extends AccountsState{}
class SuccessAddVendorState extends AccountsState{}
class ErrorAddVendorState extends AccountsState{}

class LeadingEditVendorState extends AccountsState{}
class SuccessEditVendorState extends AccountsState{}
class ErrorEditVendorState extends AccountsState{}

class LeadingDeleteVendorState extends AccountsState{}
class SuccessDeleteVendorState extends AccountsState{}
class ErrorDeleteVendorState extends AccountsState{}

//--------------REPORTS------------------

class LeadingGetInventoryReportsState extends AccountsState{}
class SuccessGetInventoryReportsState extends AccountsState{}
class ErrorGetInventoryReportsState extends AccountsState{}

class LeadingGetPdfInventoryState extends AccountsState{}
class SuccessGetPdfInventoryState extends AccountsState{}
class ErrorGetPdfInventoryState extends AccountsState{}

class LeadingGetSalesReportsState extends AccountsState{}
class SuccessGetSalesReportsState extends AccountsState{}
class ErrorGetSalesReportsState extends AccountsState{}

class LeadingGetPdfSalesState extends AccountsState{}
class SuccessGetPdfSalesState extends AccountsState{}
class ErrorGetPdfSalesState extends AccountsState{}

class LeadingGetCashReportsState extends AccountsState{}
class SuccessGetCashReportsState extends AccountsState{}
class ErrorGetCashReportsState extends AccountsState{}

class LeadingGetPurchasesReportsState extends AccountsState{}
class SuccessGetPurchasesReportsState extends AccountsState{}
class ErrorGetPurchasesReportsState extends AccountsState{}

class LeadingGetPdfPurchasesState extends AccountsState{}
class SuccessGetPdfPurchasesState extends AccountsState{}
class ErrorGetPdfPurchasesState extends AccountsState{}

//--------------------BILL---------------------------

class LeadingGetBillsState extends AccountsState{}
class SuccessGetBillsState extends AccountsState{}
class ErrorGetBillsState extends AccountsState{}

class LeadingDeleteBillsState extends AccountsState{}
class SuccessDeleteBillsState extends AccountsState{}
class ErrorDeleteBillsState extends AccountsState{}

class LeadingAddBillState extends AccountsState{}
class SuccessAddBillState extends AccountsState{
  String ? pdfLink;
  SuccessAddBillState(this.pdfLink);

}
class ErrorAddBillState extends AccountsState{}

class LeadingEditBillState extends AccountsState{}
class SuccessEditBillState extends AccountsState{}
class ErrorEditBillState extends AccountsState{}

class LeadingGetProductsBillState extends AccountsState{}
class SuccessProductsBillState extends AccountsState{}
class ErrorProductsBillState extends AccountsState{}

//--------------------ORDER---------------------------

class LeadingGetOrdersState extends AccountsState{}
class SuccessGetOrdersState extends AccountsState{}
class ErrorGetOrdersState extends AccountsState{}

class LeadingGetOrdersPdfState extends AccountsState{}
class SuccessGetOrdersPdfState extends AccountsState{}
class ErrorGetOrdersPdfState extends AccountsState{}

class LeadingChangeStatusOrdersState extends AccountsState{}
class SuccessChangeStatusOrderState extends AccountsState{}
class ErrorChangeStatusOrderState extends AccountsState{}

class LeadingEditOrdersState extends AccountsState{}
class SuccessEditOrdersState extends AccountsState{}
class FiledEditOrdersState extends AccountsState{
  String ? msg;
  FiledEditOrdersState({this.msg});
}
class ErrorEditOrdersState extends AccountsState{}

class LeadingDeleteOrdersState extends AccountsState{}
class SuccessDeleteOrdersState extends AccountsState{}
class ErrorDeleteOrdersState extends AccountsState{}



