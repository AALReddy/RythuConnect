// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Rythu Connect';

  @override
  String get homeGreeting => 'Namaste! Empowering farmers with direct market access.';

  @override
  String get languageToggle => 'Switch to Telugu';

  @override
  String get listings => 'Listings';

  @override
  String get storage => 'Storage';

  @override
  String get schemes => 'Schemes';

  @override
  String get start => 'Get Started';

  @override
  String get onboardingTitle => 'Welcome';

  @override
  String get nameLabel => 'Name';

  @override
  String get selectRoleLabel => 'Select your role';

  @override
  String get roleFarmer => 'Farmer';

  @override
  String get roleBuyer => 'Buyer';

  @override
  String get continueCta => 'Continue';

  @override
  String get fillAllFields => 'Please fill all fields';

  @override
  String get createListingTitle => 'Create Listing';

  @override
  String get cropTypeLabel => 'Crop type';

  @override
  String get quantityKgLabel => 'Quantity (kg)';

  @override
  String get expectedPricePerKgLabel => 'Expected price (₹/kg)';

  @override
  String get saveListingCta => 'Save Listing';

  @override
  String get listingCreated => 'Listing created';

  @override
  String get storageLocatorTitle => 'Storage Locator';

  @override
  String get storageComingSoon => 'Nearby storage discovery is coming soon.';

  @override
  String get storageLocatorHint => 'Enable location to discover cold storages and warehouses near you.';
}
