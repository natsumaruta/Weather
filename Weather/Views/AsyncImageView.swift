//
//  AsyncImageView.swift
//  Weather
//
//  Created by yonezawanatsuko on 2025/11/09.
//

import SwiftUI

struct AsyncImageView: View {
    //画像URLの文字列
    let urlStr: String

    var body: some View {
        if let url = URL(string: urlStr) {
            //AsyncImage:インターネットの画像を、待たずに（＝非同期で）表示してくれるSwiftUIの画像表示パーツ
            AsyncImage(url: url) { image in
                image
                    .resizable()
            }
            //placeholder :クロージャで読み込み中の表示を指定できる
            placeholder: {
                // ProgressView():読み込み中のクルクルするやつ
                ProgressView()
                    .scaledToFit()
            }
        } else {
            Text("No Image")
        }
    }
}

#Preview {
    let urlStr = "https://www.city.hachimantai.lg.jp/img/common/top_logo.png"
    AsyncImageView(urlStr: urlStr)
}
