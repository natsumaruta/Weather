//
//  ContentView.swift
//  Weather
//
//  Created by yonezawanatsuko on 2025/11/09.
//

import SwiftUI

struct ContentView: View {
    
    @StateObject private var weatherVM = WeatherViewModel()
    
    var lat: Double = 21.024
    var lon: Double = 105.841
    
    var body: some View {
        NavigationStack{
            ScrollView{
                
            }
            .navigationTitle("ここが現在地かどこか表示")
            .navigationBarTitleDisplayMode(.inline)
        }
        .padding()
        //.onAppear:SwiftUIで 画面やViewが表示されたタイミング に自動で呼ばれる イベント修飾子（modifier）
        //.onAppear{}:このVStackが表示されたときにこの中の処理が実行されますよ
        .onAppear{
            weatherVM.request3DaysForecast(lat: lat, lon: lon)
        }
    }
        
}

#Preview {
    ContentView()
}
