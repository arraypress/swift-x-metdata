//
//  VideoInfo+Derived.swift
//  XMetadata
//
//  Created by David Sherlock on 2026.
//
//  The video's derived facts. Variant choice and formatting delegate
//  into Support; the unit conversion is stated here in full.
//

import Foundation

extension VideoInfo {

    /// The highest-bitrate direct MP4 download URL.
    ///
    /// This is the URL you want for downloading/transcribing — not the HLS `.m3u8`.
    /// Returns `nil` if no MP4 variants are available.
    public var bestMp4Url: URL? {
        VariantSelection.bestMp4Url(variants: variants)
    }

    /// Video duration in seconds.
    public var durationSeconds: Double {
        Double(durationMs) / 1000.0
    }

    /// The duration formatted as `"M:SS"` or `"H:MM:SS"`.
    public var formattedDuration: String {
        Formatting.duration(seconds: Int(durationSeconds))
    }
}
