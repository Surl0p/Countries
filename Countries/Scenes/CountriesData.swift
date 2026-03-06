//
//  CountriesData.swift
//  Countries
//
//  Created by Ivan Pavlov on 06.03.2026.
//

import CoreGraphics

// MARK: Models
struct Country: Identifiable, Hashable {
    let id: Int
    let name: String
    let flagEmoji: String
}

struct CountrySection: Identifiable, Hashable {
    let id: String
    let title: String
    let countries: [Country]
}

// MARK: Data
enum CountriesRepository {
    static let all: [Country] = [
        Country(id: 1, name: "Германия", flagEmoji: "🇩🇪"),
        Country(id: 2, name: "Франция", flagEmoji: "🇫🇷"),
        Country(id: 3, name: "Италия", flagEmoji: "🇮🇹"),
        Country(id: 4, name: "Испания", flagEmoji: "🇪🇸"),
        Country(id: 5, name: "Португалия", flagEmoji: "🇵🇹"),
        Country(id: 6, name: "Нидерланды", flagEmoji: "🇳🇱"),
        Country(id: 7, name: "Бельгия", flagEmoji: "🇧🇪"),
        Country(id: 8, name: "Швейцария", flagEmoji: "🇨🇭"),
        Country(id: 9, name: "Австрия", flagEmoji: "🇦🇹"),
        Country(id: 10, name: "Польша", flagEmoji: "🇵🇱"),
        Country(id: 11, name: "Россия", flagEmoji: "🇷🇺"),
        Country(id: 12, name: "США", flagEmoji: "🇺🇸"),
        Country(id: 13, name: "Канада", flagEmoji: "🇨🇦"),
        Country(id: 14, name: "Бразилия", flagEmoji: "🇧🇷"),
        Country(id: 15, name: "Аргентина", flagEmoji: "🇦🇷"),
        Country(id: 16, name: "Япония", flagEmoji: "🇯🇵"),
        Country(id: 17, name: "Китай", flagEmoji: "🇨🇳"),
        Country(id: 18, name: "Южная Корея", flagEmoji: "🇰🇷"),
        Country(id: 19, name: "Индия", flagEmoji: "🇮🇳"),
        Country(id: 20, name: "Сербия", flagEmoji: "🇷🇸"),
        Country(id: 21, name: "Зимбабве", flagEmoji: "🇿🇼"),
        Country(id: 22, name: "Египет", flagEmoji: "🇪🇬"),
        Country(id: 23, name: "Нигерия", flagEmoji: "🇳🇬"),
        Country(id: 24, name: "Кения", flagEmoji: "🇰🇪"),
        Country(id: 25, name: "ЮАР", flagEmoji: "🇿🇦")
    ]

    static let sections: [CountrySection] = [
        CountrySection(
            id: "europe",
            title: "Европа",
            countries: [
                all[0], all[1], all[2], all[3], all[4], all[5], all[6], all[7], all[8], all[9], all[10], all[19]
            ]
        ),
        CountrySection(
            id: "asia",
            title: "Азия",
            countries: [
                all[15], all[16], all[17], all[18]
            ]
        ),
        CountrySection(
            id: "africa",
            title: "Африка",
            countries: [
                all[20], all[21], all[22], all[23], all[24]
            ]
        ),
        CountrySection(
            id: "america",
            title: "Америка",
            countries: [
                all[11], all[12], all[13], all[14]
            ]
        )
    ]
}

// MARK: UI Constants
enum CountriesUIStyle {
    static let columns = 3
    static let horizontalPadding: CGFloat = 16
    static let verticalPadding: CGFloat = 16
    static let gridSpacing: CGFloat = 12
    static let cardCornerRadius: CGFloat = 16
    static let cardHeight: CGFloat = 118
    static let popupCornerRadius: CGFloat = 20
}
