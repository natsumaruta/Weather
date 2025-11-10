//
//  WeatherAPIModels.swift
//  Weather
//
//  Created by yonezawanatsuko on 2025/11/09.
//

import Foundation

struct WeatherInfo: Codable{
    let location:UserLocation
    let forecast:Forecast
}

// MARK:- ユーザーの位置とそれに関連した情報
struct UserLocation: Codable{
    let name: String
    let region: String
    let country: String
    let timezoneID: String
    let localTime: String
    
    //キャメルケース⇔スネークケースの相互変換するための記述
    enum CodingKeys: String, CodingKey {
        case name // 変換不要なものは `case プロパティ名` のみでOK
        case region
        case country
        case timezoneID = "tz_id"
        case localTime = "localtime"
    }
}

// MARK:
struct Forecast: Codable{
    //Forecastdayはデータ型[]になっていて数日分のデータが入る予定なので、
    //Forecastsにして複数形にして、かつ、データ型が入るように[ForecastDay]を定義する
    let forecastsDay: [ForecastDay]

    //キャメルケース⇔スネークケースの相互変換するための記述
    enum CodingKeys: String, CodingKey {
        case forecastsDay = "forecastday"
    }
}


// 1日分の予報（1日と時間毎）
//Hashable:その型の値を一意に識別できる“ハッシュ値”を作れるようにする
struct ForecastDay: Codable,Hashable{
    let date: String
    let day: DailyForecast //DailyForecastは自分で作った構造体名。WeatherAPIのResponse Bodyでは”day”と”hour”でさらに階層化させている
    let astro: MoonPhase
    let hour: [HourlyForecast] // [HourlyForecast] も自分で作った構造体名。WeatherAPIのResponse Bodyでデータ型になっているので[]で囲っている
    
    
    //「2024-12-23」 →「2024年12月23日」
    func toDisplayDate(_ date:String)->String{
        //DateFormatterのインスタンスを作成
        let formatter = DateFormatter()
        //日付の形式を指定
        formatter.dateFormat = "yyyy-MM-dd"
        //guard let : 値がなかったら処理を抜ける
        guard let date = formatter.date(from: date) else {return ""}
        //日付の形式を再度指定
        formatter.dateFormat = "yyyy年MM月dd日"
        //Date型から指定した形式にしてString型に変換して返す
        return formatter.string(from: date)
    }
}

struct DailyForecast: Codable,Hashable{
    let maxTemp: Double
    let minTemp: Double
    let dailyChanceOfRain: Double
    let condition: Condition
    
    enum CodingKeys: String, CodingKey {
        case maxTemp = "maxtemp_c"
        case minTemp = "mintemp_c"
        case dailyChanceOfRain = "daily_chance_of_rain"
        case condition
    }
}

struct MoonPhase: Codable,Hashable{
    let moonPhase: String
    
    enum CodingKeys: String, CodingKey {
        case moonPhase = "moon_phase"
    }
}

struct HourlyForecast: Codable,Hashable{
    let time: String
    let temperature: Double
    let condition: Condition
    let chanceOfRain: Double
    
    enum CodingKeys: String, CodingKey {
        case time
        case temperature = "temp_c"
        case condition
        case chanceOfRain = "chance_of_rain"
    }
    // 時間毎の予報を表示用の構造体の形に変換
    func toDisplayFormat(hourlyForecast: HourlyForecast) -> HourlyDisplayForecast{
        
        let dateAndTime: (String, String) = splitTime(timeString: hourlyForecast.time)
        
        let displayWeather = HourlyDisplayForecast(
            date: dateAndTime.0,
            time: dateAndTime.1,
            weatherIcon: hourlyForecast.condition.icon,
            temperature: hourlyForecast.temperature,
            chanceOfRain: hourlyForecast.chanceOfRain
        )
        return displayWeather
    }
        
        
    // timeに入っている「日時」の文字列→「日付」、「時間」に分割して(日付、時間)の文字列のタプルで返す。
    func splitTime(timeString: String) -> (String, String)  {
    
        var dateAndTimeString: (String, String) = ("----年--月--日", "--:--")
        // 日付と時刻のフォーマットを指定
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "yyyy-MM-dd HH:mm"
    
        // 文字列をDate型に変換
        if let date = dateFormatter.date(from: timeString) {
            // Calendarを使って日付と時刻を抽出
            let calendar = Calendar.current // ユーザーの現在の暦を取得
            //date（日時データ）から、年・月・日・時・分をバラバラに取り出して、components にまとめる
            let components = calendar.dateComponents([.year, .month, .day, .hour, .minute], from: date)
    
            // 日付と時刻の文字列を作成
            let dateString = "\(components.year!)年\(components.month!)月\(components.day!)日"
            let timeString = "\(components.hour!)" // 何時だけを表示(例: 11)
    
            // print(dateString) // 出力形式: 2024年10月20日
            // print(timeString) // 出力形式: 11
            dateAndTimeString = (dateString, timeString)
            return dateAndTimeString
        } else {
            print("日付の変換に失敗しました")
            return dateAndTimeString
        }
    }
    
}

struct Condition: Codable,Hashable{
    let text: String
    let icon: String
}

//新しい構造体HourlyDisplayForecastのdateとtimeに入れるように作る
// 毎時予報の表示用の構造体
struct HourlyDisplayForecast: Identifiable {
    var id = UUID()
    let date: String
    let time: String
    let weatherIcon: String
    let temperature: Double
    let chanceOfRain: Double
}
