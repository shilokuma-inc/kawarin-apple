@testable import AppInfo
import Foundation
import Testing

struct AppCopyrightTests {
    /// リポジトリの直下。このファイル（KawarinKit/Tests/AppInfoTests/）から 4 つ上
    private static let repositoryRoot = URL(fileURLWithPath: #filePath)
        .deletingLastPathComponent()
        .deletingLastPathComponent()
        .deletingLastPathComponent()
        .deletingLastPathComponent()

    @Test func noticeIsYearAndHolder() {
        #expect(AppCopyright.notice == "© 2026 Takumi Muraishi")
        #expect(AppCopyright.allRightsReserved == "© 2026 Takumi Muraishi. All rights reserved.")
    }

    /// App Store の著作権表示（`AppStore/metadata/shared.json` の `copyright`）と同じであること
    @Test func noticeMatchesAppStoreMetadata() throws {
        let url = Self.repositoryRoot.appendingPathComponent("AppStore/metadata/shared.json")
        let object = try JSONSerialization.jsonObject(with: Data(contentsOf: url))
        let metadata = try #require(object as? [String: Any])
        #expect(metadata["copyright"] as? String == AppCopyright.notice)
    }

    /// 年が `LICENSE` の 1 行目（「Copyright (c) <年> Takumi Muraishi. …」）の年と同じであること
    @Test func yearMatchesLicense() throws {
        let url = Self.repositoryRoot.appendingPathComponent("LICENSE")
        let firstLine = try #require(String(contentsOf: url, encoding: .utf8).split(separator: "\n").first)
        #expect(firstLine.hasPrefix("Copyright (c) \(AppCopyright.notice.dropFirst(2)). "))
    }

    /// Mac の「このアプリについて」パネルの表示（pbxproj の `INFOPLIST_KEY_NSHumanReadableCopyright`）が、
    /// Debug・Release のどちらでも画面の表示とずれていないこと。Mac のテストターゲットが無いため、pbxproj の値を読んで確かめる
    @Test func aboutPanelCopyrightMatchesNotice() throws {
        let url = Self.repositoryRoot.appendingPathComponent("Kawarin.xcodeproj/project.pbxproj")
        let lines = try String(contentsOf: url, encoding: .utf8)
            .split(separator: "\n")
            .map { $0.trimmingCharacters(in: .whitespaces) }
            .filter { $0.hasPrefix("INFOPLIST_KEY_NSHumanReadableCopyright = ") }
        #expect(lines.count == 2)
        for line in lines {
            #expect(line == "INFOPLIST_KEY_NSHumanReadableCopyright = \"\(AppCopyright.allRightsReserved)\";")
        }
    }
}
