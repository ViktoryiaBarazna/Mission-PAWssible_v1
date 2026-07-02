//  SavedPetCardView.swift
//  Mission PAWssible
//  Карточка сохранённого питомца в горизонтальной карусели на главном экране.

import UIKit
import SnapKit

final class SavedPetCardView: UIView {

    // MARK: - Callbacks
    var onEditTapped: (() -> Void)?

    // MARK: - Subviews
    private let avatarBorderView = UIView()
    private let avatarImageView = UIImageView()
    private let editButton = UIButton(type: .system)
    private let infoStack = UIStackView()
    private let nameLabel = UILabel()
    private let breedLabel = UILabel()
    private let ageLabel = UILabel()

    // MARK: - Init
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupViewProperties()
        setupSubviews()
        setupConstraints()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    // MARK: - Configure
    func configure(with pet: PetCardData) {
        nameLabel.text = pet.name.trimmingCharacters(in: .whitespacesAndNewlines)

        let breed = pet.breed.trimmingCharacters(in: .whitespacesAndNewlines)
        breedLabel.text = breed.isEmpty ? "main_saved_pet_breed_placeholder".localized : breed
        breedLabel.isHidden = false

        let age = pet.age.trimmingCharacters(in: .whitespacesAndNewlines)
        if age.isEmpty {
            ageLabel.isHidden = true
        } else {
            ageLabel.isHidden = false
            ageLabel.text = "main_saved_pet_age_years".localized(age)
        }

        if let avatarData = pet.avatarImageData, let image = UIImage(data: avatarData) {
            avatarImageView.image = image
            avatarImageView.tintColor = nil
        } else {
            let pawConfig = UIImage.SymbolConfiguration(pointSize: 18, weight: .medium)
            avatarImageView.image = UIImage(systemName: "pawprint.fill", withConfiguration: pawConfig)
            avatarImageView.tintColor = ViewPalette.titleGreen
        }
    }

    // MARK: - Layout

    private func setupViewProperties() {
        MainScreenStyling.styleSavedPetCardContainer(self)
    }

    private func setupSubviews() {
        MainScreenStyling.styleSavedPetAvatarBorder(avatarBorderView)
        MainScreenStyling.styleSavedPetAvatarImage(avatarImageView)
        MainScreenStyling.styleSavedPetEditButton(editButton)
        editButton.addTarget(self, action: #selector(editTapped), for: .touchUpInside)

        FormScreenStyling.stylePetNameLabel(nameLabel)
        FormScreenStyling.styleCaption(breedLabel, lines: 1)
        breedLabel.lineBreakMode = .byTruncatingTail
        FormScreenStyling.stylePetAgeLabel(ageLabel)

        infoStack.axis = .vertical
        infoStack.spacing = 2
        infoStack.alignment = .leading

        applyAppearance(for: traitCollection)

        registerForTraitChanges([UITraitUserInterfaceStyle.self]) { (self: SavedPetCardView, _) in
            self.applyAppearance(for: self.traitCollection)
        }

        infoStack.addArrangedSubview(nameLabel)
        infoStack.addArrangedSubview(breedLabel)
        infoStack.addArrangedSubview(ageLabel)
        [
            avatarBorderView,
            editButton,
            infoStack
        ]
        .forEach { addSubview($0) }
        avatarBorderView.addSubview(avatarImageView)
    }

    private func setupConstraints() {
        avatarBorderView.snp.makeConstraints {
            $0.leading.equalToSuperview().inset(10)
            $0.centerY.equalTo(infoStack)
            $0.size.equalTo(44)
        }
        avatarImageView.snp.makeConstraints {
            $0.edges.equalToSuperview()
        }
        editButton.snp.makeConstraints {
            $0.top.trailing.equalToSuperview().inset(10)
            $0.size.equalTo(20)
        }
        infoStack.snp.makeConstraints {
            $0.leading.equalTo(avatarBorderView.snp.trailing).offset(8)
            $0.trailing.equalToSuperview().inset(28)
            $0.top.equalToSuperview().inset(10)
            $0.bottom.equalToSuperview().inset(10)
        }
    }

    // MARK: - Appearance
    func applyAppearance(for traitCollection: UITraitCollection) {
        backgroundColor = ViewPalette.savedPetCardBackground

        let isDark = traitCollection.userInterfaceStyle == .dark
        if isDark {
            layer.borderWidth = 1
            layer.borderColor = UIColor.separator.resolvedColor(with: traitCollection).cgColor
        } else {
            layer.borderWidth = 0
            layer.borderColor = nil
        }

        avatarBorderView.layer.borderColor = ViewPalette.accentGreen
            .withAlphaComponent(0.45)
            .resolvedColor(with: traitCollection).cgColor
    }

    // MARK: - Actions
    @objc private func editTapped() {
        onEditTapped?()
    }
}
