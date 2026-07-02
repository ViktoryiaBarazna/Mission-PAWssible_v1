//  PetCardGenderTableViewCell.swift
//  Mission PAWssible
//  Ячейка выбора пола питомца.

import UIKit
import SnapKit

final class PetCardGenderTableViewCell: UITableViewCell {

    // MARK: - Subviews
    private let titleLabel = UILabel()
    private let optionsStack = UIStackView()
    private let maleButton = UIButton(type: .system)
    private let femaleButton = UIButton(type: .system)

    // MARK: - Properties
    var onGenderSelected: ((PetGender) -> Void)?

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

    override func prepareForReuse() {
        super.prepareForReuse()
        onGenderSelected = nil
    }

    // MARK: - Layout
    private func setupViewProperties() {
        selectionStyle = .none
    }

    private func setupSubviews() {
        titleLabel.text = "pet_profile_row_gender".localized
        FormScreenStyling.styleFieldTitleLabel(titleLabel)

        optionsStack.axis = .horizontal
        optionsStack.spacing = 12
        optionsStack.distribution = .fillEqually

        PetCardStyling.prepareGenderOptionButton(maleButton, tag: 0)
        maleButton.addTarget(self, action: #selector(genderTapped(_:)), for: .touchUpInside)
        PetCardStyling.prepareGenderOptionButton(femaleButton, tag: 1)
        femaleButton.addTarget(self, action: #selector(genderTapped(_:)), for: .touchUpInside)

        [titleLabel, optionsStack].forEach { contentView.addSubview($0) }
        [maleButton, femaleButton].forEach { optionsStack.addArrangedSubview($0) }
    }

    private func setupConstraints() {
        titleLabel.snp.makeConstraints {
            $0.top.equalToSuperview().inset(12)
            $0.leading.trailing.equalToSuperview().inset(16)
        }

        optionsStack.snp.makeConstraints {
            $0.top.equalTo(titleLabel.snp.bottom).offset(10)
            $0.leading.trailing.equalToSuperview().inset(16)
            $0.bottom.equalToSuperview().inset(12)
            $0.height.equalTo(40)
        }
    }

    // MARK: - Configure
    func configure(selectedGender: PetGender?) {
        PetCardStyling.applyGenderOptionStyle(
            to: maleButton,
            title: PetGender.male.localizedTitle,
            isSelected: selectedGender == .male
        )
        PetCardStyling.applyGenderOptionStyle(
            to: femaleButton,
            title: PetGender.female.localizedTitle,
            isSelected: selectedGender == .female
        )
    }

    // MARK: - Actions
    @objc private func genderTapped(_ sender: UIButton) {
        let gender: PetGender = sender.tag == 0 ? .male : .female
        onGenderSelected?(gender)
    }
}

extension PetCardGenderTableViewCell: MissionReusableCell {}
