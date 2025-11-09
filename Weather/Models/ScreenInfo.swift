//
//  ScreenInfo.swift
//  Weather
//
//  Created by yonezawanatsuko on 2025/11/09.
//

import SwiftUI

// スクリーンサイズ取得
struct ScreenInfo {
    // 画面を取得
    //static var:静的変数。全てのプログラムを終了するまで一貫してその値を保持し続ける変数
    //var:動的変数。関数内で何度でも初期化することができ、関数が終了するとその存在もメモリ上から消滅する
    private static var window: UIWindowScene? {
        return UIApplication.shared.connectedScenes.first as? UIWindowScene
    }
    // 画面のbounds(座標、高さ、横幅を含んだもの)
    static var bounds: CGRect {
        return window?.screen.bounds ?? CGRect.zero
    }
    // 画面の横幅
    static var width: CGFloat {
        return bounds.width
    }
    // 画面の高さ
    static var height: CGFloat {
        return bounds.height
    }
}
