//
//  WeatherViewModel.swift
//  Weather
//
//  Created by yonezawanatsuko on 2025/11/09.
//

import Foundation
import SwiftUI
import Alamofire
import Combine
//Combine :SwiftUIやAPI通信、データの変更監視などでよく使われるフレームワーク
//データの流れを監視して、自動的に画面や処理を更新してくれる仕組み（以下３点のようなもの）
//・ネットからデータを取ってきたら画面を自動で更新したい
//・テキスト入力をリアルタイムでチェックしたい
//・FirestoreやAPIの結果を@ Published変数に反映したい


//APIレスポンスを保持するクラス
class WeatherViewModel: ObservableObject {
    let baseUrl = APIProperties().baseUrl
    let apiKey = APIProperties().myAPIKey
    
    //レスポンスの値を保持する変数
    @Published var forecast: Forecast?
    @Published var location: UserLocation?
    
    // 3日間予報リクエストする関数（引数は latが緯度、lonが経度）
    func request3DaysForecast(lat: Double, lon: Double) {
        
        // リクエストするためのURLを生成
        let url = URL(string:baseUrl + "/forecast.json")!//「！」強制アンラップ
        
        //　リクエストに含めるパラメータを用意
        let parameters: Parameters = [
            "key": apiKey,
            "q": "\(lat),\(lon)",
            "days": "3",
            "lang": "ja"
        ]
        
        // 実際のリクエスト→レスポンス部分
        AF.request(url, method: .get, parameters: parameters)
            //APIから返ってきたJSONデータを自動的に デコード
            .responseDecodable(of: WeatherInfo.self) { response in
            switch response.result {
            // 通信成功時
            case .success(let data):
                // レスポンスの値を保持する変数に渡す
                self.forecast = data.forecast
                self.location = data.location
                // ロケーション確認用
                print("LOCATION:",data.location.name)
            // 通信失敗時
            case .failure(let err):
                //エラーをコンソールに出力
                print("FAILED:", err)
            }
        }
    }
}
