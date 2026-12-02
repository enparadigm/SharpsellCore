# Video Player — Component Spec

Product validates the **behavior matrices** below. Update this doc when behavior changes.

**Files:** `s3_video_player/`, `web_youtube_video_player.dart`, `youtube_video_player.dart`
**Consumers:** `fullscreen_popup.dart`, Launchpad `subtopic_screen.dart`
**Out of scope:** Pitchwiz `video_seek_bar_player.dart`

---

## Purpose

Play S3 (`.mp4` / `.m3u8`) and YouTube videos in dialogs/popups. **Seek-lock** (`disableVideoSeeking`) blocks scrub until first watch; pause/play and app fullscreen must always work.

## URL routing

- `.mp4` / `.m3u8` → `S3VideoPlayer`
- `shorts` → reject
- else → YouTube (widget depends on entry point)

## Entry points

| Entry                               | S3              | YouTube                                      |
| ----------------------------------- | --------------- | -------------------------------------------- |
| `FullScreenPopup` (Launchpad, etc.) | `S3VideoPlayer` | `WebYoutubeVideoPlayer` on **all platforms** |
| `showVideoPlayerDialog` — web       | `S3VideoPlayer` | `WebYoutubeVideoPlayer`                      |
| `showVideoPlayerDialog` — mobile    | `S3VideoPlayer` | `YoutubeVideoPlayer` (native)                |

Launchpad passes `disableVideoSeeking: model.shouldDisableYoutubeSeekbar(index)` and on end calls `updateWatchedVideoIds(index)`.

## Seek-lock (`disableVideoSeeking`)

**Server:** `enable_videoscroll_bar` → `AppConfig.shouldEnableVideoscrollBar`

**True when** (`ShouldDisableSeekInLaunchpadVideoCommand`): video unit + parent incomplete + not in `watchedVideoIds` + scroll bar disabled on server.

**Unlock:** video ends → `updateWatchedVideoIds` → seek allowed on replay.

**Product rule:** seek-lock never disables pause, play, replay, or our fullscreen toggle.

---

## Behavior matrix

### S3 (`S3VideoPlayer`)

| Control                   | S3 — Seek enabled | S3 — Seek disabled    |
| ------------------------- | ----------------- | --------------------- |
| Play / pause / replay     | Yes               | Yes                   |
| Mute / unmute             | Yes               | Yes                   |
| Seek bar (scrub)          | Yes               | Yes (not interactive) |
| Double-tap seek           | Yes               | No                    |
| Time display              | Yes               | Yes                   |
| Fullscreen (mobile)       | Yes               | Yes                   |
| Close button              | Yes               | Yes                   |
| Keyboard M (web)          | Yes               | Yes                   |
| Keyboard arrow seek (web) | Yes               | No                    |

**Overlay rule:** seek-lock overlay uses `Positioned(bottom: 48)` or `88` (share FAB) — must match bottom bar height so play + fullscreen stay tappable. Only **one** center `PlayToggle` when seek locked (not the default Flick layer + overlay). Close button stacks **above** the seek-lock overlay.

### Web YouTube (`WebYoutubeVideoPlayer`)

| Control          | YouTube Web — Seek enabled | YouTube Web — Seek disabled |
| ---------------- | -------------------------- | --------------------------- |
| Play / pause     | Yes                        | Yes                         |
| Mute / unmute    | Yes                        | Yes                         |
| Seek bar (scrub) | Yes                        | No                          |
| Fullscreen       | Yes                        | Yes                         |
| Close button     | Yes                        | Yes                         |

### Native YouTube (`YoutubeVideoPlayer`, mobile dialog only)

| Control          | YouTube Native — Seek enabled | YouTube Native — Seek disabled |
| ---------------- | ----------------------------- | ------------------------------ |
| Play / pause     | Yes                           | Yes                            |
| Mute / unmute    | Yes                           | Yes                            |
| Seek bar (scrub) | Yes                           | Yes (not interactive)          |
| Fullscreen       | Yes                           | Yes                            |
| Time display     | Yes                           | Yes                            |

---

## Key implementation notes

- **S3 POC:** `S3VideoPlayer` uses Chewie + `s3_chewie_player_controls.dart` (overlay fullscreen, not Chewie’s route). Flick `S3PlayerControls` is unchanged for Insights Details.
- **Native YouTube POC:** `YoutubeVideoPlayer` uses `youtube_player_iframe` + `YoutubePlayerScaffold`. `WebYoutubeVideoPlayer` / Launchpad routing unchanged.
- **Web YouTube seek-lock:** `Stack` with video-area overlay (`bottom: 48`) + custom bottom bar (play/pause, mute, fullscreen). Iframe `showControls: false` and `enableKeyboard: false` when seek locked.
- **Do not** enable YouTube iframe `showFullscreenButton` when seek locked; use custom fullscreen via `toggleFullScreen` + `YoutubePlayerScaffold` (mobile).
- **Launchpad YouTube** must use `WebYoutubeVideoPlayer`, not native `YoutubeVideoPlayer`.

---
