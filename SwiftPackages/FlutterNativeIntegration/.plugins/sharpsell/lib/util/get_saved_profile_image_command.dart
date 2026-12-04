import 'dart:io';

import 'package:sharpsell/smartsell/models/profile_pic_info.dart';
import 'package:sharpsell/smartsell/app/common_tasks/file_store/file_store.dart';
import 'package:sharpsell/smartsell/models/network/user_signature.dart';

/// Resolves the user's saved profile image from the given [UserSignature].
///
/// Returns a [ProfilePicInfo] describing whether the profile picture exists
/// and whether it is a local file or a remote URL. Returns `null` when no
/// profile picture is available.
class GetSavedProfileImageCommand {
  Future<ProfilePicInfo?> run(final UserSignature? userSignature) async {
    final String? profilePic = userSignature?.profilePicFileName;
    if (profilePic != null && profilePic.isNotEmpty) {
      if (profilePic.startsWith('http')) {
        return ProfilePicInfo(path: profilePic, isLocalPath: false, profilePicExists: true);
      } else {
        // local profile is needed only for backward compatibility
        // once user sets a new profile pic in the updated app
        // userSignature?.profilePicFileName will only hold the s3 url
        final String localPath = await FileStore.getProfilePicturePath(fileName: profilePic, deleteOlderFiles: false);
        final File localFile = File(localPath);
        final bool localFileExists = await localFile.exists();
        if (localFileExists) {
          return ProfilePicInfo(path: localPath, isLocalPath: true, profilePicExists: true);
        }
      }
    }
    return null;
  }
}
