//
//  DailyWeatherView.swift
//  Weather
//
//  Created by yonezawanatsuko on 2025/11/09.
//

import SwiftUI

struct DailyWeatherView: View {
    @ObservedObject var weatherVM: WeatherViewModel

    var body: some View {
        ScrollView(.horizontal) {
            if let forecastsDay = weatherVM.forecast?.forecastsDay {

                HStack {
                    //0...2 → 0, 1, 2  0..<2 → 0, 1
                    //\.self :「その値自身をIDとして使う」
                    //_ :「使わない引数」
                    ForEach(forecastsDay, id: \.self) { forecastDay in
                        //MARK:
                        //各部品の間隔を５に設定
                        VStack(spacing: 5) {

                            //日付
                            Text(forecastDay.toDisplayDate(forecastDay.date))
                                .font(.callout)

                            //天気アイコン
                            AsyncImageView(urlStr: "https:\(forecastDay.day.condition.icon)")
                                .padding()
                                .scaledToFit()
                                .scaleEffect(2.0)

                            //天気の説明(晴れ、曇り等)
                            Text("晴れのち曇り")
                            Text(forecastDay.day.condition.text)
                                .font(.headline)

                            //最高気温℃/最低気温℃
                            HStack {
                                Text(forecastDay.day.maxTemp,format: .number)
                                    .foregroundStyle(.red)
                                Text("℃")
                                    .foregroundStyle(.red)
                                Text("/")
                                Text(forecastDay.day.minTemp,format: .number)
                                    .foregroundStyle(.blue)
                                Text("℃")
                                    .foregroundStyle(.blue)
                            }

                            //降水確率
                            HStack {
                                Text("降水確率:")
                                Text(forecastDay.day.dailyChanceOfRain,format: .number)
                                Text("%")
                            }
                            
                            //【平日課題】月の満ち欠け
                            Image(forecastDay.astro.moonPhase)           .resizable()
                                .scaledToFit()
                                .scaleEffect(0.5)//画像の中心を基準に拡大・縮小
                        }
                        .padding()
                        .frame(
                            width: ScreenInfo.width / 2,
                            height: ScreenInfo.height / 3
                        )
                        .background(.yellow.opacity(0.3))
                        .clipShape(.rect(cornerRadius: 10))
                    }
                }
            } else {
                HStack {
                    //0...2 → 0, 1, 2  0..<2 → 0, 1
                    //\.self :「その値自身をIDとして使う」
                    //_ :「使わない引数」
                    ForEach(0...2, id: \.self) { _ in
                        //MARK:
                        //各部品の間隔を５に設定
                        VStack(spacing: 5) {

                            //日付
                            Text("----年--月--日")

                            //天気アイコン
                            Image(systemName: "cloud.sun")
                                .resizable()
                                .scaledToFit()
                                .frame(width: 64, height: 64)

                            //天気の説明(晴れ、曇り等)
                            Text("晴れのち曇り")

                            //最高気温℃/最低気温℃
                            HStack {
                                Text("最高")
                                Text("℃/")
                                Text("最低")
                                Text("%")
                            }

                            //降水確率
                            HStack {
                                Text("降水確率:")
                                Text("〇〇")
                                Text("%")
                            }
                        }
                        .padding()
                        .frame(
                            width: ScreenInfo.width / 2,
                            height: ScreenInfo.height / 3
                        )
                        .background(.blue.opacity(0.3))
                        .clipShape(.rect(cornerRadius: 10))
                    }
                }
            }
        }
    }
}

#Preview {
    @Previewable @StateObject var weatherVM = WeatherViewModel()
    // 八幡平市大更の緯度・経度
    let lat: Double = 39.91167
    let lon: Double = 141.093459

    DailyWeatherView(weatherVM: weatherVM)
        .onAppear {
            weatherVM.request3DaysForecast(lat: lat, lon: lon)
        }
}
