import 'package:sharpsell/smartsell/models/network/company_response.dart';
import 'package:sharpsell/smartsell/models/network/login_response_new.dart';

class CompanyWithPluginsResponseAdminPreview {
  CompanyWithPluginsResponseAdminPreview({
    required this.success,
    required this.message,
    required this.data,
    required this.plugins,
  });
  bool success;
  String message;
  CompanyInfo data;
  List<ActivePlugin> plugins;
  CompanyWithPluginsResponseAdminPreview copyWith({
    bool? success,
    String? message,
    CompanyInfo? data,
    List<ActivePlugin>? plugins,
  }) {
    return CompanyWithPluginsResponseAdminPreview(
      success: success ?? this.success,
      message: message ?? this.message,
      data: data ?? this.data,
      plugins: plugins ?? this.plugins,
    );
  }

  factory CompanyWithPluginsResponseAdminPreview.fromJson(Map<String, dynamic> json) {
    final Map<String, dynamic> dataJson =
        (json["data"] as Map?)?.cast<String, dynamic>() ?? <String, dynamic>{};
    final List<dynamic> rawPlugins = (json["data"]["plugins"] as List<dynamic>?) ??
        (json["data"]["active_plugins"] as List<dynamic>?) ??
        <dynamic>[];
    final List<ActivePlugin> plugins = rawPlugins
        .where((dynamic plugin) => plugin['is_enabled'] == true)
        .toList()
        .whereType<Map>()
        .map((Map plugin) => ActivePlugin.fromJson(plugin.cast<String, dynamic>()))
        .toList();
    return CompanyWithPluginsResponseAdminPreview(
      success: json["success"] as bool? ?? false,
      message: json["message"] as String? ?? "",
      data: CompanyInfo.fromJson(dataJson),
      plugins: plugins,
    );
  }
}
