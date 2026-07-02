//  ProfileStyling.swift
//  Mission PAWssible
//  Стили экрана профиля и его ячеек.

import UIKit

enum ProfileStyling {

    // MARK: - Table configuration

    static func configureProfileTable(
        _ tableView: UITableView,
        dataSource: UITableViewDataSource & UITableViewDelegate
    ) {
        tableView.configureWithViewController(dataSource, estimatedRowHeight: 72)
        tableView.registerCells(
            ProfileOwnerInfoTableViewCell.self,
            ProfileContactInfoTableViewCell.self,
            ProfileSwitchTableViewCell.self,
            ProfileNavigationTableViewCell.self
        )
    }

    static func configureNotificationHistoryTable(
        _ tableView: UITableView,
        dataSource: UITableViewDataSource & UITableViewDelegate
    ) {
        tableView.configureWithViewController(dataSource, estimatedRowHeight: 88)
        tableView.registerCells(NotificationHistoryTableViewCell.self)
    }

    // MARK: - Screen header

    static func styleLogoutButton(_ button: UIButton, title: String) {
        button.setTitle(title, for: .normal)
        button.titleLabel?.font = .systemFont(ofSize: 16, weight: .regular)
        button.setTitleColor(.systemRed, for: .normal)
        button.layer.cornerRadius = 14
        button.layer.borderWidth = 1
        button.layer.borderColor = UIColor.systemRed.cgColor
    }

    // MARK: - Owner cell

    static func styleOwnerAvatarContainer(_ view: UIView) {
        view.backgroundColor = ViewPalette.addPetIconBackground
        view.layer.cornerRadius = 28
        view.clipsToBounds = true
    }

    static func styleOwnerAvatarImage(_ imageView: UIImageView) {
        imageView.contentMode = .scaleAspectFill
        imageView.clipsToBounds = true
    }

    static func styleOwnerLetterLabel(_ label: UILabel) {
        label.font = .systemFont(ofSize: 22, weight: .semibold)
        label.textColor = ViewPalette.titleGreen
        label.textAlignment = .center
    }

    static func styleOwnerNameLabel(_ label: UILabel) {
        label.font = .systemFont(ofSize: 18, weight: .bold)
        label.textColor = .label
        label.numberOfLines = 2
    }

    // MARK: - Contact cell

    static func styleContactIconBackground(_ view: UIView) {
        view.layer.cornerRadius = 18
        view.clipsToBounds = true
    }

    static func styleContactIcon(_ imageView: UIImageView) {
        let config = UIImage.SymbolConfiguration(pointSize: 15, weight: .semibold)
        imageView.preferredSymbolConfiguration = config
        imageView.contentMode = .scaleAspectFit
        imageView.tintColor = .white
    }

    // MARK: - Switch cell

    static func styleSwitchTitleLabel(_ label: UILabel) {
        label.font = .systemFont(ofSize: 16, weight: .semibold)
        label.textColor = .label
    }

    static func styleAccentSwitch(_ toggle: UISwitch) {
        toggle.onTintColor = ViewPalette.accentGreen
    }
}
