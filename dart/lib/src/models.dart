/// Response models for the WHOIS Lookup API.

/// API Response wrapper.
class WhoislookupResponse {
  final String status;
  final dynamic error;
  final WhoislookupData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  WhoislookupResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory WhoislookupResponse.fromJson(Map<String, dynamic> json) => WhoislookupResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? WhoislookupData.fromJson(json['data']) : null,
    premium: json['premium'] != null ? PremiumInfo.fromJson(json['premium']) : null,
  );

  Map<String, dynamic> toJson() => {
    'status': status,
    if (error != null) 'error': error,
    if (data != null) 'data': data,
    if (premium != null) 'premium': premium!.toJson(),
  };
}

/// Describes fields the current plan does not unlock. Locked fields arrive as null
/// in [data], and [lockedFields] names them (nested ones use dot paths).
class PremiumInfo {
  final String? message;
  final String? upgradeUrl;
  final List<String>? lockedFields;

  PremiumInfo({this.message, this.upgradeUrl, this.lockedFields});

  factory PremiumInfo.fromJson(Map<String, dynamic> json) => PremiumInfo(
    message: json['message'] as String?,
    upgradeUrl: json['upgrade_url'] as String?,
    lockedFields: (json['locked_fields'] as List?)?.map((e) => e.toString()).toList(),
  );

  Map<String, dynamic> toJson() => {
    if (message != null) 'message': message,
    if (upgradeUrl != null) 'upgrade_url': upgradeUrl,
    if (lockedFields != null) 'locked_fields': lockedFields,
  };
}

/// Response data for the WHOIS Lookup API.

class WhoislookupData {
  String? domainName;
  String? registryDomainID;
  String? createdDate;
  String? expiryDate;
  String? updatedDate;
  List<String>? domainStatus;
  String? dNSSEC;
  String? registrar;
  String? registrarIANAID;
  String? registrarURL;
  String? registrarAbuseContactEmail;
  String? registrarAbuseContactPhone;
  List<String>? nameServers;
  String? domain;
  String? registrableDomain;
  String? tld;
  String? status;
  List<WhoislookupDataStatusdetailsItem>? statusDetails;
  bool? isTransferLocked;
  bool? isOnHold;
  bool? isPendingDelete;
  num? domainAgeDays;
  num? domainAgeYears;
  bool? isRecentlyRegistered;
  num? trustScore;
  String? trustLevel;
  String? createdDateISO;
  String? expiryDateISO;
  String? updatedDateISO;
  dynamic registrantContact;
  String? fetchedAtUTC;

  WhoislookupData({
    this.domainName,
    this.registryDomainID,
    this.createdDate,
    this.expiryDate,
    this.updatedDate,
    this.domainStatus,
    this.dNSSEC,
    this.registrar,
    this.registrarIANAID,
    this.registrarURL,
    this.registrarAbuseContactEmail,
    this.registrarAbuseContactPhone,
    this.nameServers,
    this.domain,
    this.registrableDomain,
    this.tld,
    this.status,
    this.statusDetails,
    this.isTransferLocked,
    this.isOnHold,
    this.isPendingDelete,
    this.domainAgeDays,
    this.domainAgeYears,
    this.isRecentlyRegistered,
    this.trustScore,
    this.trustLevel,
    this.createdDateISO,
    this.expiryDateISO,
    this.updatedDateISO,
    this.registrantContact,
    this.fetchedAtUTC,
  });

  factory WhoislookupData.fromJson(Map<String, dynamic> json) => WhoislookupData(
      domainName: json['domainName'],
      registryDomainID: json['registryDomainID'],
      createdDate: json['createdDate'],
      expiryDate: json['expiryDate'],
      updatedDate: json['updatedDate'],
      domainStatus: (json['domainStatus'] as List?)?.cast<String>(),
      dNSSEC: json['dNSSEC'],
      registrar: json['registrar'],
      registrarIANAID: json['registrarIANAID'],
      registrarURL: json['registrarURL'],
      registrarAbuseContactEmail: json['registrarAbuseContactEmail'],
      registrarAbuseContactPhone: json['registrarAbuseContactPhone'],
      nameServers: (json['nameServers'] as List?)?.cast<String>(),
      domain: json['domain'],
      registrableDomain: json['registrableDomain'],
      tld: json['tld'],
      status: json['status'],
      statusDetails: (json['statusDetails'] as List?)?.map((e) => WhoislookupDataStatusdetailsItem.fromJson(e)).toList(),
      isTransferLocked: json['isTransferLocked'],
      isOnHold: json['isOnHold'],
      isPendingDelete: json['isPendingDelete'],
      domainAgeDays: json['domainAgeDays'],
      domainAgeYears: json['domainAgeYears'],
      isRecentlyRegistered: json['isRecentlyRegistered'],
      trustScore: json['trustScore'],
      trustLevel: json['trustLevel'],
      createdDateISO: json['createdDateISO'],
      expiryDateISO: json['expiryDateISO'],
      updatedDateISO: json['updatedDateISO'],
      registrantContact: json['registrantContact'],
      fetchedAtUTC: json['fetchedAtUTC'],
    );
}

class WhoislookupDataStatusdetailsItem {
  String? code;
  String? setBy;
  String? description;

  WhoislookupDataStatusdetailsItem({
    this.code,
    this.setBy,
    this.description,
  });

  factory WhoislookupDataStatusdetailsItem.fromJson(Map<String, dynamic> json) => WhoislookupDataStatusdetailsItem(
      code: json['code'],
      setBy: json['setBy'],
      description: json['description'],
    );
}

class WhoislookupRequest {
  String domain;

  WhoislookupRequest({
    required this.domain,
  });

  Map<String, dynamic> toJson() => {
      'domain': domain,
    };
}
