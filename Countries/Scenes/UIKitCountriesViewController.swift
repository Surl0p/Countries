//
//  UIKitCountriesViewController.swift
//  Countries
//
//  Created by Ivan Pavlov on 06.03.2026.
//

import UIKit

final class UIKitCountriesViewController: UIViewController {

    private static let sectionFooterReuseID = "SectionFooterReusableView"

    // MARK: Data
    private let sections = CountriesRepository.sections

    // MARK: Views
    private lazy var collectionView: UICollectionView = {
        let layout = UICollectionViewFlowLayout()
        layout.minimumLineSpacing = CountriesUIStyle.gridSpacing
        layout.minimumInteritemSpacing = CountriesUIStyle.gridSpacing

        let collection = UICollectionView(frame: .zero, collectionViewLayout: layout)
        collection.backgroundColor = .clear
        collection.showsVerticalScrollIndicator = false
        collection.contentInset = UIEdgeInsets(
            top: CountriesUIStyle.verticalPadding,
            left: CountriesUIStyle.horizontalPadding,
            bottom: CountriesUIStyle.verticalPadding,
            right: CountriesUIStyle.horizontalPadding
        )
        collection.dataSource = self
        collection.delegate = self
        collection.register(CountryCell.self, forCellWithReuseIdentifier: CountryCell.reuseID)
        collection.register(
            CountrySectionHeaderView.self,
            forSupplementaryViewOfKind: UICollectionView.elementKindSectionHeader,
            withReuseIdentifier: CountrySectionHeaderView.reuseID
        )
        collection.register(
            UICollectionReusableView.self,
            forSupplementaryViewOfKind: UICollectionView.elementKindSectionFooter,
            withReuseIdentifier: Self.sectionFooterReuseID
        )
        collection.translatesAutoresizingMaskIntoConstraints = false
        return collection
    }()

    // MARK: Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        title = "UI kit"
        view.backgroundColor = UIColor(
            red: 242.0 / 255.0,
            green: 242.0 / 255.0,
            blue: 247.0 / 255.0,
            alpha: 1.0
        )
        view.addSubview(collectionView)

        NSLayoutConstraint.activate([
            collectionView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            collectionView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            collectionView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            collectionView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
    }
}

// MARK: UICollectionViewDataSource
extension UIKitCountriesViewController: UICollectionViewDataSource {

    func numberOfSections(in collectionView: UICollectionView) -> Int {
        sections.count
    }

    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        sections[section].countries.count
    }

    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        guard let cell = collectionView.dequeueReusableCell(
            withReuseIdentifier: CountryCell.reuseID,
            for: indexPath
        ) as? CountryCell else {
            return UICollectionViewCell()
        }

        cell.configure(with: sections[indexPath.section].countries[indexPath.item])
        return cell
    }

    func collectionView(
        _ collectionView: UICollectionView,
        viewForSupplementaryElementOfKind kind: String,
        at indexPath: IndexPath
    ) -> UICollectionReusableView {
        if kind == UICollectionView.elementKindSectionHeader {
            guard let header = collectionView.dequeueReusableSupplementaryView(
                ofKind: kind,
                withReuseIdentifier: CountrySectionHeaderView.reuseID,
                for: indexPath
            ) as? CountrySectionHeaderView else {
                return UICollectionReusableView()
            }
            header.configure(title: sections[indexPath.section].title)
            return header
        }

        if kind == UICollectionView.elementKindSectionFooter {
            let footer = collectionView.dequeueReusableSupplementaryView(
                ofKind: kind,
                withReuseIdentifier: Self.sectionFooterReuseID,
                for: indexPath
            )
            return footer
        }

        return UICollectionReusableView()
    }
}

// MARK: UICollectionViewDelegate
extension UIKitCountriesViewController: UICollectionViewDelegate {

    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        let selectedCountry = sections[indexPath.section].countries[indexPath.item]
        let popup = CountryPopupViewController(countryName: selectedCountry.name) {
            collectionView.deselectItem(at: indexPath, animated: true)
        }
        present(popup, animated: false)
    }
}

// MARK: UICollectionViewDelegateFlowLayout
extension UIKitCountriesViewController: UICollectionViewDelegateFlowLayout {

    func collectionView(
        _ collectionView: UICollectionView,
        layout collectionViewLayout: UICollectionViewLayout,
        sizeForItemAt indexPath: IndexPath
    ) -> CGSize {
        let totalHorizontalInsets = collectionView.contentInset.left + collectionView.contentInset.right
        let columns = CGFloat(CountriesUIStyle.columns)
        let totalSpacing = CountriesUIStyle.gridSpacing * (columns - 1)
        let availableWidth = collectionView.bounds.width - totalHorizontalInsets - totalSpacing
        let cellWidth = floor(availableWidth / columns)
        return CGSize(width: cellWidth, height: CountriesUIStyle.cardHeight)
    }

    func collectionView(
        _ collectionView: UICollectionView,
        layout collectionViewLayout: UICollectionViewLayout,
        referenceSizeForHeaderInSection section: Int
    ) -> CGSize {
        let width = collectionView.bounds.width - collectionView.contentInset.left - collectionView.contentInset.right
        return CGSize(width: width, height: 42)
    }

    func collectionView(
        _ collectionView: UICollectionView,
        layout collectionViewLayout: UICollectionViewLayout,
        referenceSizeForFooterInSection section: Int
    ) -> CGSize {
        let width = collectionView.bounds.width - collectionView.contentInset.left - collectionView.contentInset.right
        let isLastSection = section == sections.count - 1
        return CGSize(width: width, height: isLastSection ? 0 : 14)
    }
}

// MARK: Country Cell
private final class CountryCell: UICollectionViewCell {

    static let reuseID = "CountryCell"

    private let cardView: UIView = {
        let view = UIView()
        view.backgroundColor = .white
        view.layer.cornerRadius = CountriesUIStyle.cardCornerRadius
        view.layer.shadowColor = UIColor.black.cgColor
        view.layer.shadowOpacity = 0.12
        view.layer.shadowRadius = 10
        view.layer.shadowOffset = CGSize(width: 0, height: 4)
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()

    private let flagLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 42)
        label.textAlignment = .center
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        contentView.backgroundColor = .clear

        contentView.addSubview(cardView)
        cardView.addSubview(flagLabel)

        NSLayoutConstraint.activate([
            cardView.topAnchor.constraint(equalTo: contentView.topAnchor),
            cardView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            cardView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            cardView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor),

            flagLabel.centerXAnchor.constraint(equalTo: cardView.centerXAnchor),
            flagLabel.centerYAnchor.constraint(equalTo: cardView.centerYAnchor)
        ])
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override var isHighlighted: Bool {
        didSet {
            let scale: CGFloat = isHighlighted ? 0.96 : 1
            UIView.animate(withDuration: 0.15) {
                self.cardView.transform = CGAffineTransform(scaleX: scale, y: scale)
            }
        }
    }

    func configure(with country: Country) {
        flagLabel.text = country.flagEmoji
    }
}

// MARK: Section Header
private final class CountrySectionHeaderView: UICollectionReusableView {

    static let reuseID = "CountrySectionHeaderView"

    private let titleLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 20, weight: .bold)
        label.textColor = .label
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        addSubview(titleLabel)

        NSLayoutConstraint.activate([
            titleLabel.leadingAnchor.constraint(equalTo: leadingAnchor),
            titleLabel.trailingAnchor.constraint(equalTo: trailingAnchor),
            titleLabel.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -14),
            titleLabel.topAnchor.constraint(equalTo: topAnchor, constant: 4)
        ])
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    func configure(title: String) {
        titleLabel.text = title
    }
}
