import 'package:sharpsell/smartsell/models/network/meta_data.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/db/content/content_models.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/db/lookup/lookup_models.dart';
import 'package:sharpsell/smartsell/models/network/network_models.dart';

enum ImageElementShape { rectangle, circle }

extension DvcImageElementExtensions on DvcImageElement {
  ImageElementShape get imageShape => _getImageShape(shape);
}

extension PageImageElementExtensions on PageImageElement {
  ImageElementShape get imageShape => _getImageShape(shape);
}

extension PosterImageElementExtensions on PosterImageElement {
  ImageElementShape get imageShape => _getImageShape(shape);
}

extension CertificateImageElementExtensions on CertificateImageElements {
  ImageElementShape get imageShape => _getImageShape(shape);
}

ImageElementShape _getImageShape(String shape) {
  switch (shape) {
    case 'rectangle':
      return ImageElementShape.rectangle;
    case 'circle':
      return ImageElementShape.circle;
  }
  return ImageElementShape.rectangle;
}
