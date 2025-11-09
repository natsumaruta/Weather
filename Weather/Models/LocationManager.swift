//
//  LocationManager.swift
//  Weather
//
//  Created by yonezawanatsuko on 2025/11/09.
//

import Combine
import MapKit
import SwiftUI

//NSObject :「クラスとしての基本機能」を提供
class LocationManager: NSObject, ObservableObject {

    @Published var location: CLLocation?  //位置情報
    @Published var address: String = ""  //住所

    private let locationManager = CLLocationManager()  //ロケーションマネージャーをインスタンス化
    //初期化時の設定(お決まりの書き方)
    override init() {
        super.init()
        locationManager.desiredAccuracy = kCLLocationAccuracyBest  // 位置情報の精度を最高に
        locationManager.distanceFilter = 100.0  // 更新する間隔(100メートルごと)
        locationManager.requestWhenInUseAuthorization()  // 位置情報の使用許可の要求
        locationManager.startUpdatingLocation()  // 位置情報の更新の開始
        //デリゲートとは、「仕事をお願いする相手（代理人）」を決めて、何かが起きたときにその人に知らせる仕組み。
        locationManager.delegate = self
    }
    // 位置情報の取得の要求の関数
    func requestLocation() {
        locationManager.requestLocation()
    }
}

//extension:「すでにある型（クラス・構造体・列挙型など）に、あとから機能を追加する」ための仕組み
extension LocationManager: CLLocationManagerDelegate {
    //位置情報がされたときにこの関数が処理される
    func locationManager(
        _ manager: CLLocationManager,
        didUpdateLocations locations: [CLLocation]
    ) {
        guard let location = locations.last else { return }  // locationsの中に最新の位置情報があるかチェック→無ければ処理を抜ける
        self.location = location  // @Published変数のlocationに最新の位置情報を渡す
        getAddressFromLocation(location: location)  // 最新の位置情報から住所を取得
    }
    //位置情報の取得に失敗したとき
    func locationManager(_ manager: CLLocationManager,didFailWithError error: Error) {
        print("Error: \(error.localizedDescription)")
    }

    // 位置情報から住所を取得する関数
    private func getAddressFromLocation(location: CLLocation) {
        let geocoder = CLGeocoder()  // ジオコーダーを用意

        // ここから逆ジオコーディング(位置情報→住所)
        geocoder.reverseGeocodeLocation(location) { (placemarks, error) in
            
            // エラーが無いかチェック
            if let error = error {
                print("Geocoding error: \(error.localizedDescription)")
                return
            }
            
            // 場所の名前や住所等の情報があるかチェック
            //guard let:値がなかったら早めに処理を抜ける」ための構文
            guard let placemark = placemarks?.first else {
                print("No placemark found")
                return
            }
            
            // 場所の名前や住所等をカンマ区切りで1つのStringに
            let address = [
                //  placemark.country
                //  placemark.postalCode,
                placemark.administrativeArea,
                placemark.locality,
                placemark.subLocality /*,*/,
                // placemark.thoroughfare,
                // placemark.subThoroughfare,
                //compactMap { value in return value} = compactMap { $0 }
                //カンマ区切りでくっつける
            ].compactMap { $0 }.joined(separator: ", ")

            // @Published変数のaddressに場所の名前等のStringを渡す
            DispatchQueue.main.async {
                self.address = address
                print(address)
            }
        }
    }
}
