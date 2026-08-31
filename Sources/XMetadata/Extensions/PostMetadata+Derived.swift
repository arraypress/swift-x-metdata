//
//  PostMetadata+Derived.swift
//  XMetadata
//
//  Created by David Sherlock on 2026.
//
//  The post's derived facts, each a delegation into Support.
//

import Foundation

extension PostMetadata {

    /// The like count formatted with locale-appropriate grouping separators.
    ///
    /// Returns `nil` if the like count is unavailable.
    public var formattedLikeCount: String? {
        likeCount.map { Formatting.count($0) }
    }

    /// The creation date formatted as a readable string.
    ///
    /// Returns `nil` if the creation date is unavailable.
    public var formattedDate: String? {
        createdAt.map { Formatting.date($0) }
    }
}
