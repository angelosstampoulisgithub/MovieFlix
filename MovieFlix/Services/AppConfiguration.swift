//
//  AppConfiguration.swift
//  MovieFlix
//
//  Created by Angelos Staboulis on 24/12/26.
//

import Foundation
enum AppConfiguration {

    static var apikey: String {
        guard let key = Bundle.main.object(
            forInfoDictionaryKey: "Apikey"
        ) as? String else {
            fatalError("api key not configured")
        }
        return key
    }
}
