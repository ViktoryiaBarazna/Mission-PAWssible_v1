//  PetCardStyling.swift
//  Mission PAWssible
//  Стили экрана и ячеек карточки питомца.

import UIKit

enum PetCardStyling {

    // MARK: - Table configuration

    static func configurePetCardTable(
        _ tableView: UITableView,
        dataSource: UITableViewDataSource & UITableViewDelegate
    ) {
        tableView.configureWithViewController(dataSource, estimatedRowHeight: 72)
        tableView.registerCells(
            PetCardTitleTableViewCell.self,
            PetCardInfoTableViewCell.self,
            PetCardGenderTableViewCell.self,
            PetCardAnimalTypeTableViewCell.self
        )
    }

    // MARK: - Screen header

    static func styleDeleteButton(_ button: UIButton, title: String) {
        button.setTitle(title, for: .normal)
        button.titleLabel?.font = .systemFont(ofSize: 16, weight: .medium)
        button.setTitleColor(.systemRed, for: .normal)
    }

    // MARK: - Title cell

    static func stylePhotoContainer(_ view: UIView) {
        view.backgroundColor = ViewPalette.addPetIconBackground
        view.layer.cornerRadius = 12
        view.clipsToBounds = true
    }

    static func stylePhotoImage(_ imageView: UIImageView) {
        imageView.contentMode = .scaleAspectFill
        imageView.clipsToBounds = true
    }

    static func stylePhotoTitleLabel(_ label: UILabel, text: String) {
        label.text = text
        label.font = .systemFont(ofSize: 15, weight: .medium)
        label.textColor = ViewPalette.titleGreen
        label.textAlignment = .center
        label.numberOfLines = 0
    }

    // MARK: - Gender cell

    static func prepareGenderOptionButton(_ button: UIButton, tag: Int) {
        button.tag = tag
        button.layer.cornerRadius = 10
        button.layer.borderWidth = 1
        button.layer.borderColor = ViewPalette.accentGreen.cgColor
    }

    static func applyGenderOptionStyle(to button: UIButton, title: String, isSelected: Bool) {
        let symbolName = isSelected ? "checkmark.circle.fill" : "circle"
        let symbol = UIImage(systemName: symbolName)?
            .withConfiguration(UIImage.SymbolConfiguration(pointSize: 15, weight: .medium))

        var config = UIButton.Configuration.plain()
        config.image = symbol
        config.title = title
        config.imagePadding = 6
        config.baseForegroundColor = isSelected ? ViewPalette.titleGreen : .label
        config.background.backgroundColor = isSelected
            ? ViewPalette.addPetIconBackground
            : .clear
        config.background.cornerRadius = 10
        config.contentInsets = NSDirectionalEdgeInsets(top: 8, leading: 10, bottom: 8, trailing: 10)
        config.titleTextAttributesTransformer = UIConfigurationTextAttributesTransformer { incoming in
            var outgoing = incoming
            outgoing.font = .systemFont(ofSize: 13, weight: .regular)
            return outgoing
        }
        button.configuration = config
    }

    // MARK: - Animal type cell

    static func stylePickerRowLabel(_ label: UILabel, text: String) {
        label.text = text
        label.font = .systemFont(ofSize: 14, weight: .regular)
        label.textColor = .label
        label.textAlignment = .center
    }
}
