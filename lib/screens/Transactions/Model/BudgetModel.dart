class BudgetModel {
  Data? data;

  BudgetModel({this.data});

  BudgetModel.fromJson(Map<String, dynamic> json) {
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  int? httpStatusCode;
  String? status;
  int? totalRecords;
  List<Responses>? response;

  Data({this.httpStatusCode, this.status, this.totalRecords, this.response});

  Data.fromJson(Map<String, dynamic> json) {
    httpStatusCode = json['http_status_code'];
    status = json['status'];
    totalRecords = json['total_records'];
    if (json['response'] != null) {
      response = <Responses>[];
      json['response'].forEach((v) {
        response!.add(new Responses.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['http_status_code'] = this.httpStatusCode;
    data['status'] = this.status;
    data['total_records'] = this.totalRecords;
    if (this.response != null) {
      data['response'] = this.response!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Responses {
  String? name;
  String? budgetAgainst;
  String? company;
  String? costCenter;
  String? project;
  int? docstatus;
  String? fiscalYear;
  Null? monthlyDistribution;
  int? applicableOnMaterialRequest;
  String? actionIfAnnualBudgetExceededOnMr;
  String? actionIfAccumulatedMonthlyBudgetExceededOnMr;
  int? applicableOnPurchaseOrder;
  String? actionIfAnnualBudgetExceededOnPo;
  String? actionIfAccumulatedMonthlyBudgetExceededOnPo;
  int? applicableOnBookingActualExpenses;
  String? actionIfAnnualBudgetExceeded;
  String? actionIfAccumulatedMonthlyBudgetExceeded;
  Null? aboutUsSettings;
  String? address;

  Responses(
      {this.name,
        this.budgetAgainst,
        this.company,
        this.costCenter,
        this.project,
        this.docstatus,
        this.fiscalYear,
        this.monthlyDistribution,
        this.applicableOnMaterialRequest,
        this.actionIfAnnualBudgetExceededOnMr,
        this.actionIfAccumulatedMonthlyBudgetExceededOnMr,
        this.applicableOnPurchaseOrder,
        this.actionIfAnnualBudgetExceededOnPo,
        this.actionIfAccumulatedMonthlyBudgetExceededOnPo,
        this.applicableOnBookingActualExpenses,
        this.actionIfAnnualBudgetExceeded,
        this.actionIfAccumulatedMonthlyBudgetExceeded,
        this.aboutUsSettings,
        this.address});

  Responses.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    budgetAgainst = json['budget_against'];
    company = json['company'];
    costCenter = json['cost_center'];
    project = json['project'];
    docstatus = json['docstatus'];
    fiscalYear = json['fiscal_year'];
    monthlyDistribution = json['monthly_distribution'];
    applicableOnMaterialRequest = json['applicable_on_material_request'];
    actionIfAnnualBudgetExceededOnMr =
    json['action_if_annual_budget_exceeded_on_mr'];
    actionIfAccumulatedMonthlyBudgetExceededOnMr =
    json['action_if_accumulated_monthly_budget_exceeded_on_mr'];
    applicableOnPurchaseOrder = json['applicable_on_purchase_order'];
    actionIfAnnualBudgetExceededOnPo =
    json['action_if_annual_budget_exceeded_on_po'];
    actionIfAccumulatedMonthlyBudgetExceededOnPo =
    json['action_if_accumulated_monthly_budget_exceeded_on_po'];
    applicableOnBookingActualExpenses =
    json['applicable_on_booking_actual_expenses'];
    actionIfAnnualBudgetExceeded = json['action_if_annual_budget_exceeded'];
    actionIfAccumulatedMonthlyBudgetExceeded =
    json['action_if_accumulated_monthly_budget_exceeded'];
    aboutUsSettings = json['about_us_settings'];
    address = json['address'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name'] = this.name;
    data['budget_against'] = this.budgetAgainst;
    data['company'] = this.company;
    data['cost_center'] = this.costCenter;
    data['project'] = this.project;
    data['docstatus'] = this.docstatus;
    data['fiscal_year'] = this.fiscalYear;
    data['monthly_distribution'] = this.monthlyDistribution;
    data['applicable_on_material_request'] = this.applicableOnMaterialRequest;
    data['action_if_annual_budget_exceeded_on_mr'] =
        this.actionIfAnnualBudgetExceededOnMr;
    data['action_if_accumulated_monthly_budget_exceeded_on_mr'] =
        this.actionIfAccumulatedMonthlyBudgetExceededOnMr;
    data['applicable_on_purchase_order'] = this.applicableOnPurchaseOrder;
    data['action_if_annual_budget_exceeded_on_po'] =
        this.actionIfAnnualBudgetExceededOnPo;
    data['action_if_accumulated_monthly_budget_exceeded_on_po'] =
        this.actionIfAccumulatedMonthlyBudgetExceededOnPo;
    data['applicable_on_booking_actual_expenses'] =
        this.applicableOnBookingActualExpenses;
    data['action_if_annual_budget_exceeded'] =
        this.actionIfAnnualBudgetExceeded;
    data['action_if_accumulated_monthly_budget_exceeded'] =
        this.actionIfAccumulatedMonthlyBudgetExceeded;
    data['about_us_settings'] = this.aboutUsSettings;
    data['address'] = this.address;
    return data;
  }
}