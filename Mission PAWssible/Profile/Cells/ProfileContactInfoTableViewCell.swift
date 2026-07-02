//  ProfileContactInfoTableViewCell.swift
//  Mission PAWssible
//  Ячейка профиля: поле контакта (телефон, адрес).

import UIKit
import SnapKit

final class ProfileContactInfoTableViewCell: UITableViewCell {

    // MARK: - Subviews
    private let iconBackground = UIView()
    private let iconView = UIImageView()
    private let titleLabel = UILabel()
    private let valueLabel = UILabel()

    // MARK: - Init
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        setupViewProperties()
        setupSubviews()
        setupConstraints()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    // MARK: - Layout
    private func setupViewProperties() {
        selectionStyle = .none
    }

    private func setupSubviews() {
        ProfileStyling.styleContactIconBackground(iconBackground)
        ProfileStyling.styleContactIcon(iconView)

        FormScreenStyling.styleFieldTitleLabel(titleLabel)
        FormScreenStyling.styleFieldValueLabel(valueLabel)

        [
            iconBackground,
            titleLabel,
            valueLabel
        ]
        .forEach { contentView.addSubview($0) }
        iconBackground.addSubview(iconView)
    }

    private func setupConstraints() {
        iconBackground.snp.makeConstraints {
            $0.leading.equalToSuperview().inset(16)
            $0.centerY.equalToSuperview()
            $0.size.equalTo(36)
        }

        iconView.snp.makeConstraints {
            $0.center.equalToSuperview()
        }

        titleLabel.snp.makeConstraints {
            $0.top.equalToSuperview().inset(12)
            $0.leading.equalTo(iconBackground.snp.trailing).offset(12)
            $0.trailing.equalToSuperview().inset(16)
        }

        valueLabel.snp.makeConstraints {
            $0.top.equalTo(titleLabel.snp.bottom).offset(4)
            $0.leading.trailing.equalTo(titleLabel)
            $0.bottom.equalToSuperview().inset(12)
        }
    }

    // MARK: - Configure
    func configure(field: ProfileContactField, value: String) {
        iconBackground.backgroundColor = ViewPalette.profileContactIconBackground
        iconView.image = UIImage(systemName: field.iconName)?.withRenderingMode(.alwaysTemplate)
        titleLabel.text = field.titleKey.localized
        valueLabel.setFormValueDisplay(value, emptyPlaceholder: field.titleKey.localized)

        selectionStyle = field.isEditable ? .default : .none
        accessoryType = field.isEditable ? .disclosureIndicator : .none
    }
}

extension ProfileContactInfoTableViewCell: MissionReusableCell {}
