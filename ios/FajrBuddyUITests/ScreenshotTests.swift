import XCTest

/// Takes the README's screenshots on a real iPhone, with the app's demo data
/// (a sample streak in Lahore). Your own settings and alarms aren't touched.
///
///     xcodebuild test -project FajrBuddy.xcodeproj -scheme FajrBuddy \
///       -destination 'id=<your iPhone>' -resultBundlePath Screenshots.xcresult
///     xcrun xcresulttool export attachments --path Screenshots.xcresult --output-path Screenshots
@MainActor
final class ScreenshotTests: XCTestCase {
    override func setUp() {
        continueAfterFailure = false
    }

    func testHomeStreakAndSettings() {
        let app = launch()
        snap("1-home", after: 2.5)

        app.staticTexts["day streak"].firstMatch.tap()
        snap("2-streak", after: 2)

        app.navigationBars.buttons.firstMatch.tap()
        app.buttons["More"].tap()
        snap("7-settings", after: 1.5)
    }

    /// The Clear All Data sheet, before and after its button appears. Nothing is cleared.
    func testClearDataWaits() {
        let app = launch()
        app.buttons["More"].tap()
        app.swipeUp()
        app.buttons["Clear All Data"].tap()
        snap("8-clear-waiting", after: 1)
        XCTAssertFalse(app.buttons["confirmClear"].exists)
        XCTAssertTrue(app.buttons["confirmClear"].waitForExistence(timeout: 6))
        snap("9-clear-ready", after: 0.5)
    }

    func testChallenge() {
        launch(screen: "challenge")
        snap("3-challenge", after: 2)
    }

    func testInshaAllah() {
        launch(screen: "done")
        snap("4-inshaallah", after: 3)
    }

    func testPrayed() {
        launch(screen: "prayed")
        snap("5-prayed", after: 1.6)
    }

    func testMissed() {
        launch(screen: "missed")
        snap("6-missed", after: 2)
    }

    @discardableResult
    private func launch(screen: String? = nil) -> XCUIApplication {
        let app = XCUIApplication()
        app.launchArguments = ["-demo"] + (screen.map { ["-demoScreen", $0] } ?? [])
        app.launch()
        return app
    }

    /// Waits for the animations to settle, then keeps a screenshot named [name].
    private func snap(_ name: String, after seconds: TimeInterval) {
        Thread.sleep(forTimeInterval: seconds)
        let attachment = XCTAttachment(screenshot: XCUIScreen.main.screenshot())
        attachment.name = name
        attachment.lifetime = .keepAlways
        add(attachment)
    }
}
