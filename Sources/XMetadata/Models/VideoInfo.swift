//
//  VideoInfo.swift
//  XMetadata
//
//  Created by David Sherlock on 3/15/26.
//

import Foundation

/// Metadata about a video attached to an X post.
public struct VideoInfo: Sendable {

    /// The video's content ID on X's platform.
    public let contentId: String

    /// Video duration in milliseconds.
    public let durationMs: Int

    /// The HLS playback URL (`.m3u8`).
    public let playbackUrl: String

    /// View count as a formatted string (e.g., `"91.1K"`).
    ///
    /// X returns this pre-formatted rather than as a raw number.
    public let viewCount: String?

    /// Whether the video should loop on playback.
    public let shouldLoop: Bool

    /// Available video format variants (MP4s at different bitrates, HLS).
    ///
    /// Extracted from the syndication response's `mediaDetails.video_info.variants`.
    /// Use ``bestMp4Url`` for the highest quality direct download.
    public let variants: [VideoVariant]

}
