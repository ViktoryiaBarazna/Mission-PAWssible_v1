//  ProfileContactInfoTableViewCell.swift
//  Mission PAWssible
//  Ячейка текстового поля карточки питомца (кличка, порода и т.д.).

import UIKit
import SnapKit

final class PetCardInfoTableViewCell: UITableViewCell {

    // MARK: - Subviews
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
        FormScreenStyling.styleFieldTitleLabel(titleLabel)
        FormScreenStyling.styleFieldValueLabel(valueLabel)

        [titleLabel, valueLabel].forEach { contentView.addSubview($0) }
    }

    private func setupConstraints() {
        titleLabel.snp.makeConstraints {
            $0.top.equalToSuperview().inset(12)
            $0.leading.equalToSuperview().inset(16)
            $0.trailing.equalToSuperview().inset(16)
        }

        valueLabel.snp.makeConstraints {
            $0.top.equalTo(titleLabel.snp.bottom).offset(4)
            $0.leading.trailing.equalTo(titleLabel)
            $0.bottom.equalToSuperview().inset(12)
        }
    }

    // MARK: - Configure
    func configure(field: PetCardInfoField, value: String) {
        titleLabel.text = field.titleKey.localized
        valueLabel.setFormValueDisplay(value, emptyPlaceholder: field.titleKey.localized)

        selectionStyle = field.usesTextInputAlert ? .default : .none
        accessoryType = field.usesTextInputAlert ? .disclosureIndicator : .none
    }
}

extension PetCardInfoTableViewCell: MissionReusableCell {}
