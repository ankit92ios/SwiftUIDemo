//
//  PlayerTests.swift
//  SwiftUIDemoTests
//
//  Created by Ankit on 05/05/26.
//

import XCTest
@testable import SwiftUIDemo

class PlayerTests: XCTestCase {

    func testPlayerInitialization() {
        let player = Player(name: "Roger Federer", headline: "Switzerland", bio: "Swiss tennis player")
        XCTAssertEqual(player.name, "Roger Federer")
        XCTAssertEqual(player.headline, "Switzerland")
        XCTAssertEqual(player.bio, "Swiss tennis player")
    }

    func testPlayerImageNameMatchesName() {
        let player = Player(name: "Rafael Nadal", headline: "Spain", bio: "Spanish player")
        XCTAssertEqual(player.imageName, player.name)
    }

    func testPlayerIdentifiableUniqueness() {
        let player1 = Player(name: "Player A", headline: "Country A", bio: "Bio A")
        let player2 = Player(name: "Player B", headline: "Country B", bio: "Bio B")
        XCTAssertNotEqual(player1.id, player2.id)
    }

    func testPlayerCustomIDIsPreserved() {
        let customID = UUID()
        let player = Player(id: customID, name: "Test", headline: "Headline", bio: "Bio")
        XCTAssertEqual(player.id, customID)
    }

    func testTestDataIsNotEmpty() {
        XCTAssertFalse(testData.isEmpty)
    }

    func testTestDataCount() {
        XCTAssertEqual(testData.count, 8)
    }

    func testTestDataPlayersHaveNonEmptyFields() {
        for player in testData {
            XCTAssertFalse(player.name.isEmpty, "Player name should not be empty")
            XCTAssertFalse(player.headline.isEmpty, "Player headline should not be empty")
            XCTAssertFalse(player.bio.isEmpty, "Player bio should not be empty")
        }
    }

    func testTestDataPlayersHaveUniqueIDs() {
        let ids = testData.map { $0.id }
        let uniqueIDs = Set(ids)
        XCTAssertEqual(ids.count, uniqueIDs.count, "All player IDs should be unique")
    }

    func testTestDataContainsRafaelNadal() {
        let names = testData.map { $0.name }
        XCTAssertTrue(names.contains("Rafael Nadal"))
    }
}
