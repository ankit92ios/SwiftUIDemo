//
//  CurrentTimeViewModelTests.swift
//  SwiftUIDemoTests
//
//  Created by Ankit on 05/05/26.
//


import XCTest
import Combine
@testable import SwiftUIDemo

class CurrentTimeViewModelTests: XCTestCase {

    var viewModel: CurrentTimeViewModel!
    var cancellables = Set<AnyCancellable>()

    override func setUp() {
        super.setUp()
        viewModel = CurrentTimeViewModel()
    }

    override func tearDown() {
        viewModel.stop()
        viewModel = nil
        cancellables.removeAll()
        super.tearDown()
    }

    func testInitialNowIsEmpty() {
        XCTAssertTrue(viewModel.now.isEmpty, "now should be empty before start() is called")
    }

    func testStartSetsNowString() {
        viewModel.start()
        XCTAssertFalse(viewModel.now.isEmpty, "now should be non-empty after start() is called")
    }

    func testNowMatchesHHmmssFormat() throws {
        viewModel.start()
        let regex = try NSRegularExpression(pattern: #"^\d{2}:\d{2}:\d{2}$"#)
        let range = NSRange(viewModel.now.startIndex..., in: viewModel.now)
        XCTAssertNotNil(
            regex.firstMatch(in: viewModel.now, range: range),
            "now '\(viewModel.now)' should match HH:mm:ss format"
        )
    }

    func testStartIsIdempotent() {
        viewModel.start()
        let firstValue = viewModel.now
        viewModel.start()
        XCTAssertEqual(viewModel.now, firstValue, "Calling start() twice should not reset the time value")
    }

    func testStopDoesNotClearNowValue() {
        viewModel.start()
        let valueAfterStart = viewModel.now
        viewModel.stop()
        XCTAssertEqual(viewModel.now, valueAfterStart, "stop() should not clear the now string")
    }

    func testNowUpdatesAfterOneSecond() {
        let expectation = expectation(description: "now should update within 3 seconds")
        viewModel.start()
        let initialValue = viewModel.now

        viewModel.$now
            .dropFirst()
            .sink { newValue in
                if newValue != initialValue {
                    expectation.fulfill()
                }
            }
            .store(in: &cancellables)

        wait(for: [expectation], timeout: 3.0)
    }

    func testTimerStopsPublishingAfterStop() {
        let expectation = expectation(description: "no further update after stop")
        expectation.isInverted = true

        viewModel.start()
        viewModel.stop()
        let frozenValue = viewModel.now

        viewModel.$now
            .dropFirst()
            .sink { newValue in
                if newValue != frozenValue {
                    expectation.fulfill()
                }
            }
            .store(in: &cancellables)

        wait(for: [expectation], timeout: 2.0)
    }
}
