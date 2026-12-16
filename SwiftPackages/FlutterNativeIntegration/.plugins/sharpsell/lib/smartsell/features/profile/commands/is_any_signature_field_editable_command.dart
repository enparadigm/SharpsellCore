import 'package:sharpsell/smartsell/app/sharpsell_preference.dart';
import 'package:sharpsell/smartsell/models/network/user_signature.dart';

class IsAnySignatureFieldEditableCommand {
  bool run() {
    final UserSignature? signature = SharpsellPreference().getSignature();
    if (signature != null) {
      for (final field in signature.signatureFieldMap.values) {
        if (field.isVisible && field.isEditable) {
          return true;
        }
      }
    }
    return false;
  }
}
