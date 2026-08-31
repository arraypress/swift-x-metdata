//
//  VariantSelection.swift
//  XMetadata
//
//  Created by David Sherlock on 2026.
//
//  Which of a post's video variants to hand the caller: MP4 only —
//  the HLS playlist is no use for a download — highest bitrate wins.
//

import Foundation

/// Choosing among a video's format variants.
enum VariantSelection {

    /// The highest-bitrate direct MP4 URL, or `nil` if none is MP4.
    static func bestMp4Url(variants: [VideoVariant]) -> URL? {
        variants
            .filter { $0.contentType == "video/mp4" }
            .sorted { ($0.bitrate ?? 0) > ($1.bitrate ?? 0) }
            .first
            .flatMap { URL(string: $0.url) }
    }
}
