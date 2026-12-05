/// このアプリの著作権表示。iPhone / iPad と Mac の画面、Mac の「このアプリについて」パネルで同じ値を使う。
///
/// 決まった言い回しなので訳さない（画面では `Text(verbatim:)` で出す）。
public enum AppCopyright {
    /// 著作権表示。年はリポジトリの `LICENSE` の 1 行目と同じにし、
    /// App Store の著作権表示（`AppStore/metadata/shared.json` の `copyright`）ともそろえる。
    public static let notice = "© 2026 Takumi Muraishi"

    /// 権利をすべて留保することまで書いた表示。Mac の「このアプリについて」パネル
    /// （pbxproj の `INFOPLIST_KEY_NSHumanReadableCopyright`）と同じにする。
    public static let allRightsReserved = "\(notice). All rights reserved."
}
