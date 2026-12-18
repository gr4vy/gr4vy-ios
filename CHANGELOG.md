# Changelog

What changed in each release of the Gr4vy Embed SDK for iOS. The Release workflow publishes a version's section as its GitHub release notes, and the [docs](https://docs.gr4vy.com/updates/ios) show them. Add the section in the PR that bumps the version: see [RELEASE.md](RELEASE.md).

Each section uses some of these headings, in this order: `Breaking changes`, `Added`, `Changed`, `Fixed`. Every entry is a list item, written for a merchant's developer. Links may only go to `github.com/gr4vy` or `docs.gr4vy.com`.

## 2.11.1 - 2026-12-04

### Added

- You can install the SDK with Swift Package Manager. Add `https://github.com/gr4vy/gr4vy-ios` as a package dependency and add the `gr4vy-ios` library to your target. The module is `gr4vy_ios`, the same as with CocoaPods, so `import gr4vy_ios` doesn't change.

### Changed

- New versions no longer go to CocoaPods, because CocoaPods trunk is now read-only. Versions up to 2.10.0 stay available there. To get 2.11.1 or later, move to Swift Package Manager.

## 2.11.0 - 2026-12-04

### Breaking changes

- The minimum iOS version is now 15.0, up from 14.0, so the SDK builds with Xcode 27. If your app targets iOS 14, raise its deployment target to 15.0 before you upgrade.

### Changed

- This version isn't on CocoaPods and can't be installed with Swift Package Manager. Use 2.11.1 or later instead.

## 2.10.0 - 2026-07-20

### Added

- `Gr4vy.init` takes an optional `approvalExpiresAt`, a date and time string such as `2026-07-20T09:35:00Z`. It sets when the approval for a transaction expires, for example for a bank transfer.

## 2.9.0 - 2026-06-01

### Added

- `Gr4vy.init` takes an optional `excludedMethods`, a list of payment methods that the checkout doesn't show.

## 2.8.0 - 2026-01-26

### Added

- `Gr4vy.init` takes an optional `installmentCount`, the number of installments the buyer pays in.

## 2.7.0 - 2025-07-10

### Breaking changes

- `Gr4vyEvent` has a new case, `cardDetailsChanged(bin:cardType:scheme:)`. If your `onEvent` handler switches over `Gr4vyEvent` without a `default`, add a branch for it, or the app won't compile.

### Added

- The `cardDetailsChanged` event tells you when the card BIN in the form changes. It gives the BIN, the card type and, when known, the scheme.

## 2.6.0 - 2025-04-03

### Breaking changes

- `Gr4vyEvent.transactionFailed` has a fourth value, `responseCode`. If your `onEvent` handler matches `.transactionFailed(let transactionID, let status, let paymentMethodID)`, add `let responseCode` to the pattern, or the app won't compile.

### Added

- The `transactionFailed` event gives the transaction's `responseCode`, when there is one, so you can see why the transaction failed.

## 2.5.0 - 2025-03-26

### Changed

- The Apple Pay sheet now shows only the card networks that your Apple Pay setup in Gr4vy supports. Before, it allowed every network that Apple Pay supports.

## 2.4.4 - 2025-03-12

### Added

- `Gr4vyCartItem` takes an optional `sellerCountry`, the country of the seller of the item.

## 2.4.3 - 2025-02-17

### Added

- `Gr4vyStore` has a new value, `preselect`. Use it to show the option to store the payment method as selected by default. It requires `buyerId` or `buyerExternalIdentifier`.

## Older releases

Older releases are on [GitHub](https://github.com/gr4vy/gr4vy-ios/releases).
