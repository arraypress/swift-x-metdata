//
//  SupportTests.swift
//  XMetadataTests
//
//  Created by David Sherlock on 2026.
//
//  The extracted rules pinned directly — no model constructed.
//

import XCTest
@testable import XMetadata

final class SupportTests: XCTestCase {

    func testDurationFormatting() {
        XCTAssertEqual(Formatting.duration(seconds: 0), "0:00")
        XCTAssertEqual(Formatting.duration(seconds: 3599), "59:59")
        XCTAssertEqual(Formatting.duration(seconds: 3600), "1:00:00")
    }

    func testCountFormattingWithPinnedLocale() {
        XCTAssertEqual(Formatting.count(1234567, locale: Locale(identifier: "en_US")), "1,234,567")
    }

    func testPostIDFromTrackedURL() throws {
        XCTAssertEqual(try PostID.extract(from: "https://twitter.com/someone/status/1234567890123?s=20"), "1234567890123")
        XCTAssertEqual(PostID.extractHandle(from: "https://x.com/someone/status/1234567890123"), "someone")
    }
}
