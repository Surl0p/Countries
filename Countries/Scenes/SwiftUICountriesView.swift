//
//  SwiftUICountriesView.swift
//  Countries
//
//  Created by Ivan Pavlov on 06.03.2026.
//

import SwiftUI

// MARK: Root View
struct SwiftUICountriesView: View {

    // MARK: Data
    private let sections = CountriesRepository.sections

    // MARK: State
    @State private var selectedCountry: Country?

    // MARK: Layout
    private let columns = Array(
        repeating: GridItem(.flexible(), spacing: CountriesUIStyle.gridSpacing, alignment: .top),
        count: CountriesUIStyle.columns
    )

    // MARK: Body
    var body: some View {
        ZStack {
            Color(
                red: 242.0 / 255.0,
                green: 242.0 / 255.0,
                blue: 247.0 / 255.0
            )
                .ignoresSafeArea()

            ScrollView {
                LazyVStack(alignment: .leading, spacing: 14) {
                    ForEach(sections) { section in
                        Text(section.title)
                            .font(.system(size: 20, weight: .bold))
                            .padding(.top, 4)

                        LazyVGrid(columns: columns, spacing: CountriesUIStyle.gridSpacing) {
                            ForEach(section.countries) { country in
                                SwiftUICountryCard(country: country)
                                    .onTapGesture {
                                        selectedCountry = country
                                    }
                            }
                        }
                    }
                }
                .padding(.horizontal, CountriesUIStyle.horizontalPadding)
                .padding(.vertical, CountriesUIStyle.verticalPadding)
            }

            if let selectedCountry {
                SwiftUICountryPopup(country: selectedCountry) {
                    self.selectedCountry = nil
                }
                .transition(.opacity)
                .zIndex(2)
            }
        }
        .navigationTitle("Swift UI")
        .navigationBarTitleDisplayMode(.inline)
        .animation(.easeInOut(duration: 0.2), value: selectedCountry)
    }
}

// MARK: Card View
private struct SwiftUICountryCard: View {

    let country: Country

    var body: some View {
        VStack {
            Text(country.flagEmoji)
                .font(.system(size: 42))
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .frame(maxWidth: .infinity, minHeight: CountriesUIStyle.cardHeight)
        .background(Color.white)
        .clipShape(RoundedRectangle(cornerRadius: CountriesUIStyle.cardCornerRadius, style: .continuous))
        .shadow(color: .black.opacity(0.12), radius: 10, x: 0, y: 4)
    }
}

// MARK: Popup View
private struct SwiftUICountryPopup: View {

    let country: Country
    let onClose: () -> Void

    var body: some View {
        ZStack {
            Color.black.opacity(0.44)
                .ignoresSafeArea()
                .onTapGesture(perform: onClose)

            VStack(spacing: 0) {
                Text("Выбрана страна")
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundStyle(.secondary)
                    .padding(.top, 24)

                Text(country.name)
                    .font(.system(size: 30, weight: .bold))
                    .foregroundStyle(Color.primary)
                    .multilineTextAlignment(.center)
                    .padding(.top, 10)
                    .padding(.horizontal, 20)

                Button(action: onClose) {
                    Text("Закрыть")
                        .font(.system(size: 17, weight: .semibold))
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity, minHeight: 48)
                        .background(Color.blue)
                        .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                }
                .padding(.top, 22)
                .padding(.horizontal, 20)
                .padding(.bottom, 20)
            }
            .frame(maxWidth: 340)
            .background(Color.white)
            .clipShape(RoundedRectangle(cornerRadius: CountriesUIStyle.popupCornerRadius, style: .continuous))
            .shadow(color: .black.opacity(0.18), radius: 22, x: 0, y: 12)
            .padding(.horizontal, 30)
        }
    }
}
