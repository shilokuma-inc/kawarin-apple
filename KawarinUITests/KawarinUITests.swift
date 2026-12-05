//
//  KawarinUITests.swift
//  KawarinUITests
//
//  Created by 村石 拓海 on 2024/05/12.
//

import XCTest

final class KawarinUITests: XCTestCase {
    override func setUpWithError() throws {
        // UI テストでは失敗した時点で即座に止める
        continueAfterFailure = false
    }

    @MainActor
    func testLaunchShowsContentView() throws {
        let app = XCUIApplication()
        app.launch()

        XCTAssertTrue(app.staticTexts["Hello, world!"].waitForExistence(timeout: 5))
    }

    /// 最初の画面の下に、アプリの著作権表示と説明が出ること
    @MainActor
    func testLaunchShowsCopyright() throws {
        let app = XCUIApplication()
        app.launch()

        let notice = app.staticTexts["app_copyright"]
        XCTAssertTrue(notice.waitForExistence(timeout: 5))
        XCTAssertEqual(notice.label, "© 2026 Takumi Muraishi")
        XCTAssertTrue(app.staticTexts["app_copyright_description"].exists)
    }
}
