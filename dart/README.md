# WHOIS Lookup API - Dart/Flutter Client

WHOIS Lookup is a domain WHOIS API that reads the registry's RDAP or WHOIS record for any domain and returns the registrar, creation and expiry dates, nameservers, EPP status codes explained in plain English, transfer-lock and privacy flags, the registrant country where it is published, and domain age in days and years. Paid plans add DNSSEC status, registrar abuse contacts, a trust score and the registrant's contact email or web form where the record publishes one.

[![pub package](https://img.shields.io/pub/v/apiverve_whoislookup.svg)](https://pub.dev/packages/apiverve_whoislookup)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

This is the Dart/Flutter client for the [WHOIS Lookup API](https://apiverve.com/marketplace/whoislookup?utm_source=dart&utm_medium=referral&utm_content=readme).

## Installation

Add this to your `pubspec.yaml`:

```yaml
dependencies:
  apiverve_whoislookup: ^1.2.8
```

Then run:

```bash
dart pub get
# or for Flutter
flutter pub get
```

## Usage

```dart
import 'package:apiverve_whoislookup/apiverve_whoislookup.dart';

void main() async {
  final client = WhoislookupClient('YOUR_API_KEY');

  try {
    final response = await client.execute({
      'domain': 'myspace.com'
    });

    print('Status: ${response.status}');
    print('Data: ${response.data}');
  } catch (e) {
    print('Error: $e');
  }
}
```

## Response

```json
{
  "status": "ok",
  "error": null,
  "data": {
    "domainName": "MYSPACE.COM",
    "registryDomainID": "3877095_DOMAIN_COM-VRSN",
    "createdDate": "1996-02-22T05:00:00Z",
    "expiryDate": "2029-02-23T05:00:00Z",
    "updatedDate": "2023-01-17T00:16:21Z",
    "domainStatus": [
      "client delete prohibited https://icann.org/epp#clientDeleteProhibited",
      "client renew prohibited https://icann.org/epp#clientRenewProhibited",
      "client transfer prohibited https://icann.org/epp#clientTransferProhibited",
      "client update prohibited https://icann.org/epp#clientUpdateProhibited"
    ],
    "dNSSEC": "unsigned",
    "registrar": "GoDaddy.com, LLC",
    "registrarIANAID": "146",
    "registrarURL": "http://www.godaddy.com",
    "registrarAbuseContactEmail": "abuse@godaddy.com",
    "registrarAbuseContactPhone": "tel:480-624-2505",
    "nameServers": [
      "ns-cloud-a4.googledomains.com",
      "ns-cloud-a1.googledomains.com",
      "ns-cloud-a2.googledomains.com",
      "ns-cloud-a3.googledomains.com"
    ],
    "domain": "myspace.com",
    "registrableDomain": "myspace.com",
    "tld": "com",
    "status": "active",
    "statusDetails": [
      {
        "code": "clientDeleteProhibited",
        "setBy": "registrar",
        "description": "The registrar blocks deletion"
      },
      {
        "code": "clientRenewProhibited",
        "setBy": "registrar",
        "description": "The registrar blocks renewal"
      },
      {
        "code": "clientTransferProhibited",
        "setBy": "registrar",
        "description": "The registrar blocks transfer to another registrar"
      },
      {
        "code": "clientUpdateProhibited",
        "setBy": "registrar",
        "description": "The registrar blocks changes to the record"
      }
    ],
    "isTransferLocked": true,
    "isOnHold": false,
    "isPendingDelete": false,
    "domainAgeDays": 11247,
    "domainAgeYears": 30.8,
    "isRecentlyRegistered": false,
    "trustScore": 93,
    "trustLevel": "high",
    "createdDateISO": "1996-02-22T05:00:00Z",
    "expiryDateISO": "2029-02-23T05:00:00Z",
    "updatedDateISO": "2023-01-17T00:16:21Z",
    "registrantContact": null,
    "fetchedAtUTC": "2026-12-08T22:02:48.580Z"
  }
}
```

## API Reference

- **API Home:** [WHOIS Lookup API](https://apiverve.com/marketplace/whoislookup?utm_source=dart&utm_medium=referral&utm_content=readme)
- **Documentation:** [docs.apiverve.com/ref/whoislookup](https://docs.apiverve.com/ref/whoislookup?utm_source=dart&utm_medium=referral&utm_content=readme)

## Authentication

All requests require an API key. Get yours at [apiverve.com](https://apiverve.com?utm_source=dart&utm_medium=referral&utm_content=readme).

## License

MIT License - see [LICENSE](LICENSE) for details.

---

Built with Dart for [APIVerve](https://apiverve.com?utm_source=dart&utm_medium=referral&utm_content=readme)
