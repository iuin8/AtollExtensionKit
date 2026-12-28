import XCTest
@testable import AtollExtensionKit

final class NotchAdaptiveHeightTests: XCTestCase {
    private typealias Tab = AtollNotchExperienceDescriptor.TabConfiguration

    func testTabAcceptsAnyPositiveFinitePreferredHeight() {
        for height: CGFloat in [1, 40, 159, 160, 420, 421, 622, 760, 2000] {
            let tab = Tab(title: "Dashboard", preferredHeight: height, contentLayout: .contentOnly)
            XCTAssertTrue(tab.isValid, "expected positive finite height \(height) to be valid")
        }
    }

    func testTabRejectsNonPositiveOrNonFinitePreferredHeight() {
        for height: CGFloat in [0, -1, -420, .infinity, -.infinity, .nan] {
            let tab = Tab(title: "Dashboard", preferredHeight: height, contentLayout: .contentOnly)
            XCTAssertFalse(tab.isValid, "expected invalid height \(height) to be rejected")
        }
    }

    func testWebContentInitDoesNotCapHeightOrWidth() {
        let content = AtollWidgetWebContentDescriptor(
            html: "<p>dashboard</p>",
            preferredHeight: 700,
            maximumContentWidth: 900
        )
        XCTAssertEqual(content.preferredHeight, 700)
        XCTAssertEqual(content.maximumContentWidth, 900)
    }

    func testWebContentInitUsesSafeFallbacksForInvalidDimensions() {
        let content = AtollWidgetWebContentDescriptor(
            html: "<p>dashboard</p>",
            preferredHeight: .infinity,
            maximumContentWidth: .nan
        )
        XCTAssertEqual(content.preferredHeight, 140)
        XCTAssertNil(content.maximumContentWidth)
    }
}
