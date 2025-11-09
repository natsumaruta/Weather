//
//  ContentView.swift
//  Weather
//
//  Created by yonezawanatsuko on 2025/11/09.
//

import MapKit
import SwiftUI

struct ContentView: View {

    @StateObject private var weatherVM = WeatherViewModel()
    @StateObject var locationManager = LocationManager()  //位置情報管理のオブジェクト

    //    var lat: Double = 21.024
    //    var lon: Double = 105.841

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {
                    DailyWeatherView(weatherVM: weatherVM)
                    HourlyWeatherView(weatherVM: weatherVM)
                }
                .padding()

            }
            .navigationTitle("現在地:\(locationManager.address)")
            .navigationBarTitleDisplayMode(.inline)
        }
        .padding()
        //.onAppear:SwiftUIで 画面やViewが表示されたタイミング に自動で呼ばれる イベント修飾子（modifier）
        //.onAppear{}:このVStackが表示されたときにこの中の処理が実行されますよ
        .onAppear {
            getWeatherForecast()
        }
        // スクロールビューを下に引っ張って実行
        .refreshable {
            getWeatherForecast()
        }
    }

    // 現在地の天気予報取得、順番に処理したいのでDispatchQueue.main.async使用
    func getWeatherForecast() {
        //DispatchQueue.main.async:上の処理が終わってから、中の処理を順番に行う
        DispatchQueue.main.async {
            if let location = locationManager.location {
                let latitude = location.coordinate.latitude  // 緯度
                let longitude = location.coordinate.longitude  // 軽度
                weatherVM.request3DaysForecast(lat: latitude, lon: longitude)  // 天気リクエスト
                print("LAT:", latitude, "LON:", longitude)
            } else {
                print("getting weather is failed")
            }
        }
    }

}

#Preview {
    ContentView()
}
