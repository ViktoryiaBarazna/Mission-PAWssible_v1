//  MainScreenStyling.swift
//  Mission PAWssible
//  Контейнеры, иконки и элементы главного экрана (не типографика).

import UIKit

enum MainScreenStyling {

    // MARK: - Containers

    static func styleEmptyPetCard(_ view: UIView) {
        view.backgroundColor = ViewPalette.addPetCardBackground
        view.layer.cornerRadius = 16
        view.clipsToBounds = true
        view.layer.borderWidth = 0
        view.layer.borderColor = nil
        view.layer.shadowOpacity = 0
        view.layer.shadowPath = nil
    }

    static func styleOutlinedCard(_ view: UIView) {
        view.layer.cornerRadius = 16
        view.clipsToBounds = true
        view.backgroundColor = ViewPalette.groupedCardBackground
        updateOutlinedCardBorder(view)

        view.registerForTraitChanges([UITraitUserInterfaceStyle.self]) { (view: UIView, _) in
            updateOutlinedCardBorder(view)
        }
    }

    static func styleSoftBanner(_ view: UIView) {
        view.backgroundColor = ViewPalette.rulesBackground
        view.layer.cornerRadius = 16
        view.clipsToBounds = true
    }

    static func styleUpcomingRemindersCard(_ view: UIView) {
        view.backgroundColor = ViewPalette.groupedCardBackground
        view.layer.cornerRadius = 16
        view.clipsToBounds = true
    }

    static func styleLogoShadow(_ view: UIView) {
        view.backgroundColor = .clear
        view.clipsToBounds = false
        view.layer.shadowColor = UIColor.black.cgColor
        view.layer.shadowOpacity = 0.1
        view.layer.shadowOffset = CGSize(width: 0, height: 4)
        view.layer.shadowRadius = 10
    }

    static func styleAppLogo(_ imageView: UIImageView) {
        imageView.image = UIImage(named: "app-logo")
        imageView.contentMode = .scaleAspectFill
        imageView.clipsToBounds = true
        imageView.layer.cornerRadius = 18
        imageView.layer.contentsGravity = .resizeAspectFill
    }

    // MARK: - Add another pet

    static func styleAddAnotherPetCircle(_ circleView: UIView, plusImageView: UIImageView) {
        circleView.isUserInteractionEnabled = false
        circleView.backgroundColor = .clear
        circleView.layer.cornerRadius = 18
        circleView.layer.borderWidth = 1.2
        circleView.layer.borderColor = ViewPalette.addAnotherPetAccent.cgColor

        let plusConfig = UIImage.SymbolConfiguration(pointSize: 14, weight: .light)
        plusImageView.image = UIImage(systemName: "plus", withConfiguration: plusConfig)
        plusImageView.tintColor = ViewPalette.addAnotherPetAccent
        plusImageView.contentMode = .scaleAspectFit
    }

    // MARK: - Saved pet card

    static func styleSavedPetCardContainer(_ view: UIView) {
        view.layer.cornerRadius = 16
        view.clipsToBounds = true
    }

    static func styleSavedPetAvatarBorder(_ view: UIView) {
        view.backgroundColor = ViewPalette.addPetIconBackground
        view.layer.cornerRadius = 22
        view.layer.borderWidth = 1.5
        view.clipsToBounds = true
    }

    static func styleSavedPetAvatarImage(_ imageView: UIImageView) {
        imageView.contentMode = .scaleAspectFill
        imageView.clipsToBounds = true
    }

    static func styleSavedPetEditButton(_ button: UIButton) {
        let editConfig = UIImage.SymbolConfiguration(pointSize: 14, weight: .regular)
        button.setImage(
            UIImage(systemName: "pencil", withConfiguration: editConfig),
            for: .normal
        )
        button.tintColor = ViewPalette.secondaryText
    }

    // MARK: - Upcoming reminders

    static func styleUpcomingRemindersHeaderIcon(_ imageView: UIImageView) {
        let iconConfig = UIImage.SymbolConfiguration(pointSize: 18, weight: .medium)
        imageView.image = UIImage(systemName: "calendar", withConfiguration: iconConfig)
        imageView.tintColor = ViewPalette.accentGreen
        imageView.contentMode = .scaleAspectFit
    }

    static func styleReminderRowAccentBar(_ view: UIView) {
        view.layer.cornerRadius = 2
        view.clipsToBounds = true
    }

    static func styleReminderRowCompleteButton(_ button: UIButton) {
        let checkConfig = UIImage.SymbolConfiguration(pointSize: 20, weight: .regular)
        button.setImage(
            UIImage(systemName: "square", withConfiguration: checkConfig),
            for: .normal
        )
        button.tintColor = ViewPalette.secondaryText
    }

    static func styleReminderRowCategoryIcon(_ imageView: UIImageView) {
        imageView.tintColor = ViewPalette.secondaryText
        imageView.contentMode = .scaleAspectFit
        imageView.setContentHuggingPriority(.required, for: .horizontal)
        imageView.setContentCompressionResistancePriority(.required, for: .horizontal)
    }

    static func styleReminderRowChevron(_ imageView: UIImageView) {
        let chevronConfig = UIImage.SymbolConfiguration(pointSize: 13, weight: .semibold)
        imageView.image = UIImage(systemName: "chevron.right", withConfiguration: chevronConfig)
        imageView.tintColor = ViewPalette.secondaryText
        imageView.contentMode = .scaleAspectFit
    }

    static func styleReminderRowSeparator(_ view: UIView) {
        view.backgroundColor = ViewPalette.secondaryButtonBackground
    }

    // MARK: - Gallery preview

    static func styleGalleryPreviewPhotoSlot(_ imageView: UIImageView) {
        imageView.clipsToBounds = true
        imageView.layer.cornerRadius = 12
        imageView.backgroundColor = ViewPalette.secondaryButtonBackground
    }

    // MARK: - Section icon

    static func styleSectionIcon(_ imageView: UIImageView, systemName: String, tintColor: UIColor) {
        imageView.image = UIImage(systemName: systemName)
        imageView.tintColor = tintColor
    }

    // MARK: - Private

    private static func updateOutlinedCardBorder(_ view: UIView) {
        view.layer.setDynamicBorderColor(
            ViewPalette.accentGreen,
            width: 1,
            traitCollection: view.traitCollection
        )
    }
}
