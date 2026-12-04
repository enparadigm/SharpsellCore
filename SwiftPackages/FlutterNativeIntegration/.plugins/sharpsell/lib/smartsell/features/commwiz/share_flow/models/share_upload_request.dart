/// Body for `POST /pyapi/commwiz/share/uploads`.
class ShareUploadRequest {
  const ShareUploadRequest({
    required this.fileName,
    required this.fileType,
    this.plugin,
  });

  final String fileName;
  final String fileType;
  final String? plugin;

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'file_name': fileName,
      'file_type': fileType,
      if (plugin != null && plugin!.trim().isNotEmpty) 'plugin': plugin,
    };
  }
}
