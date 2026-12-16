import 'package:flutter/material.dart';
import 'package:sharpsell/smartsell/models/network/meta_data.dart';
import 'package:sharpsell/smartsell/app/extensions/string_extensions.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/db/content/content_models.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/db/lookup/lookup_models.dart';
import 'package:sharpsell/smartsell/models/network/network_models.dart';

extension DvcTextElementExtensions on DvcTextElement {
  TextAlign get textAlign => _getTextAlign(textAlignment);

  FontStyle get style => _getFontStyle(fontStyle);

  FontWeight get weight => fontWeight.fontWeight;

  Color get color => _getFontColor(fontColor);
}

extension CertificateTextElementExtensions on CertificateTextElements {
  TextAlign get textAlign => _getTextAlign(textAlignment);

  FontStyle get style => _getFontStyle(fontStyle);

  FontWeight get weight => fontWeight.fontWeight;

  Color get color => _getFontColor(fontColor);
}

extension PageTextElementExtensions on PageTextElement {
  TextAlign get textAlign => _getTextAlign(textAlignment);

  Color get color => _getFontColor(fontColor);
}

extension PosterTextElementExtensions on PosterTextElement {
  TextAlign get textAlign => _getTextAlign(textAlignment);

  EdgeInsets get signaturePadding => EdgeInsets.only(left: leftMargin.toDouble(), top: topMargin.toDouble());

  Color get color => _getFontColor(fontColor);

  MainAxisAlignment get signatureAlignment {
    switch (textAlignment) {
      case 'left':
        return MainAxisAlignment.start;
      case 'right':
        return MainAxisAlignment.end;
      case 'center':
        return MainAxisAlignment.center;
    }
    return MainAxisAlignment.start;
  }
}

TextAlign _getTextAlign(String textAlignment) {
  switch (textAlignment) {
    case 'left':
      return TextAlign.start;
    case 'right':
      return TextAlign.right;
    case 'center':
      return TextAlign.center;
  }
  return TextAlign.start;
}

FontStyle _getFontStyle(String fontStyle) {
  switch (fontStyle) {
    case 'normal':
      return FontStyle.normal;
    case 'italic':
      return FontStyle.italic;
  }
  return FontStyle.normal;
}

Color _getFontColor(String fontColor) {
  return fontColor.color;
}
