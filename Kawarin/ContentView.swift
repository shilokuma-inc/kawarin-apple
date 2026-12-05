//
//  ContentView.swift
//  Kawarin
//
//  Created by 村石 拓海 on 2024/05/12.
//

import AppInfo
import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack {
            Image(systemName: "globe")
                .imageScale(.large)
                .foregroundStyle(.tint)
            Text("Hello, world!")
        }
        .padding()
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .safeAreaInset(edge: .bottom) {
            // 設定やアプリ情報の画面ができるまでは、最初の画面のいちばん下に小さく出す
            AppCopyrightFooter()
        }
    }
}

/// このアプリの著作権表示と、無断で複製・改変・再配布できないことの説明
struct AppCopyrightFooter: View {
    var body: some View {
        VStack(spacing: 2) {
            Text(verbatim: AppCopyright.notice)
                .accessibilityIdentifier("app_copyright")
            // swiftlint:disable:next line_length
            Text("The programs, artwork, and text in this app are protected by copyright. They may not be copied, modified, or redistributed without permission.")
                .accessibilityIdentifier("app_copyright_description")
        }
        .font(.footnote)
        .foregroundStyle(.secondary)
        .multilineTextAlignment(.center)
        .frame(maxWidth: .infinity)
        .padding(.horizontal)
        .padding(.bottom, 8)
    }
}

#Preview {
    ContentView()
}
