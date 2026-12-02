/// Holds information about a user's profile picture.
///
/// [path] is either a local file path or a remote URL, distinguished by
/// [isLocalPath]. [profilePicExists] indicates whether the image actually
/// exists at that path.
class ProfilePicInfo {
  String path;
  bool isLocalPath;
  bool profilePicExists;

  ProfilePicInfo({required this.path, required this.isLocalPath, required this.profilePicExists});
}
