class DashboardResponse {
  bool? success;
  String? message;
  Data? data;

  DashboardResponse({this.success, this.message, this.data});

  DashboardResponse.fromJson(Map<String, dynamic> json) {
    success = json['success'] as bool;
    message = json['message'] as String;
    data = json['data'] != null ? Data.fromJson(json['data'] as Map<String,dynamic>) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['success'] = success;
    data['message'] = message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  List<AppDashboards>? appDashboards;

  Data({this.appDashboards});

  Data.fromJson(Map<String, dynamic> json) {
    if (json['app_dashboards'] != null) {
      appDashboards = <AppDashboards>[];
      json['app_dashboards'].forEach((v) {
        appDashboards!.add(AppDashboards.fromJson(v as Map<String,dynamic>));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    if (appDashboards != null) {
      data['app_dashboards'] =
          appDashboards!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class AppDashboards {
  String? id;
  String? name;
  List<SubDashboards>? subDashboards;

  AppDashboards({this.id, this.name, this.subDashboards});

  AppDashboards.fromJson(Map<String, dynamic> json) {
    id = json['id'] as String;
    name = json['name'] as String;
    if (json['sub_dashboards'] != null) {
      subDashboards = <SubDashboards>[];
      json['sub_dashboards'].forEach((v) {
        subDashboards!.add(SubDashboards.fromJson(v as Map<String,dynamic>));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['id'] = id;
    data['name'] = name;
    if (subDashboards != null) {
      data['sub_dashboards'] =
          subDashboards!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class SubDashboards {
  String? embedUrl;
  int? id;
  String? title;

  SubDashboards({this.embedUrl, this.id, this.title});

  SubDashboards.fromJson(Map<String, dynamic> json) {
    embedUrl = json['embed_url'] as String;
    id = json['id'] as int;
    title = json['title'] as String;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['embed_url'] = embedUrl;
    data['id'] = id;
    data['title'] = title;
    return data;
  }
}
