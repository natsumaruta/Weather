//
//  HourlyWeatherView.swift
//  Weather
//
//  Created by yonezawanatsuko on 2025/11/09.
//

import SwiftUI

struct HourlyWeatherView: View {

    let defaultDateStr = "----年--月--日"
    @ObservedObject var weatherVM: WeatherViewModel

    var body: some View {
        // 予報が取れているか確認
        if let forecastsDay = weatherVM.forecast?.forecastsDay {
        
        ForEach(forecastsDay, id: \.self) { forecastDay in
            //compactMap:配列の中の要素を1つずつ取り出して、変換して、新しい配列を作る
            // compactMapを使って[HourlyForecast] → [HourlyDisplayForecast] に変換
            let hourlyDisplayForecasts = forecastDay.hour.compactMap { hourlyDisplayForecast in hourlyDisplayForecast.toDisplayFormat(hourlyForecast: hourlyDisplayForecast) }
            VStack {
                Divider()
                //hourlyDisplayForecasts にデータがあれば最初の date を使う。なければ defaultDateStr を使う
                Text(hourlyDisplayForecasts.first?.date ?? defaultDateStr)
                    .padding(.vertical, 5)  //垂直方法に余白を５とる
                HStack(spacing: 5) {
                    HourlyWeatherHeader()
                    ScrollView(.horizontal) {
                        HStack {
                            ForEach(hourlyDisplayForecasts) { hourlyDisplayForecast in
                                //MARK:1時間分の表示
                                VStack {
                                    //時刻
                                    Text(hourlyDisplayForecast.time)
                                        .font(.subheadline)
                                        .scaledToFit()
                                    
                                    AsyncImageView(urlStr: "https:\(hourlyDisplayForecast.weatherIcon)")
                                        .scaledToFit()
                                        .frame(maxWidth: 64, maxHeight: 64)
                                    
                                    Text(hourlyDisplayForecast.temperature, format: .number)
                                        .font(.subheadline)
                                    
                                    Text(hourlyDisplayForecast.chanceOfRain, format: .number)
                                        .font(.subheadline)
                                    
                                }
                                .frame(width: ScreenInfo.width / 9)
                            }
                        }
                        .padding()
                        .frame(height: 180)
                        .background(Color.gray.opacity(0.2))
                        .clipShape(.rect(cornerRadius: 10))
                    }
                }
            }
        }
    }
    }
}
//MARK: 時間毎の予報のヘッダー
struct HourlyWeatherHeader: View {
    var body: some View {
        VStack(alignment: .center, spacing: 12) {
            Text("時刻（時）")
                .font(.caption)
            Text("天気")
                .font(.caption)
                .frame(maxHeight: 40)
            Text("気温(℃)")
                .font(.caption)
            Text("降水確率(％)")
                .font(.caption2)
        }

        .frame(width: 65, height: 180)
        .background(Color.blue.opacity(0.1))
        .clipShape(.rect(cornerRadius: 10))
    }
}

#Preview {
    @Previewable @StateObject var weatherVM = WeatherViewModel()
    let lat:Double = 39.91167
    let lon:Double = 141.093459
    
    HourlyWeatherView(weatherVM:weatherVM)
       //「表示されたタイミング」で何かしたいときに使うのが .onAppear
        .onAppear{
            weatherVM.request3DaysForecast(lat: lat, lon: lon)
        }
}

#Preview("ContentView") {
    ContentView()
}
