//  MainViewController+Setup.swift
//  Mission PAWssible
//  Настройка subviews главного экрана: стили, иерархия view, обработчики.

import UIKit

extension MainViewController {

    // MARK: - Layout
    func setupSubviews() {
        setupHeaderSection()
        setupPetSection()
        setupNotificationsSection()
        setupDiarySection()
        setupGallerySection()
        installViewHierarchy()
    }

    private func setupHeaderSection() {
        MainScreenStyling.styleLogoShadow(logoContainerView)
        MainScreenStyling.styleAppLogo(logoImageView)
        appNameLabel.text = "\("main_app_name_line1".localized)\n\("main_app_name_line2".localized)"
        FormScreenStyling.styleAccentBrandTitle(appNameLabel)
        greetingLabel.text = makeGreetingText()
        FormScreenStyling.styleHeroTitle(greetingLabel)
        descriptionLabel.text = "main_description_label".localized
        FormScreenStyling.styleDescription(descriptionLabel)
    }

    private func setupPetSection() {
        MainScreenStyling.styleEmptyPetCard(addPetContainerView)

        dogImage.image = UIImage(systemName: "dog")
        dogImage.tintColor = .label

        addPetTitleLabel.text = "main_add_pet_title".localized
        FormScreenStyling.styleCardTitle(addPetTitleLabel)
        addPetSubTitleLabel.text = "main_add_pet_subtitle".localized
        FormScreenStyling.styleCaption(
            addPetSubTitleLabel,
            alignment: .center,
            color: ViewPalette.cardSubtitleGreen
        )

        addPetButton.setTitle("main_add_pet_button".localized, for: .normal)
        ButtonStyling.stylePrimary(addPetButton, cornerRadius: 14)
        addPetButton.titleLabel?.font = .systemFont(ofSize: 15, weight: .medium)
        addPetButton.addTarget(self, action: #selector(addPetTapped), for: .touchUpInside)

        addAnotherPetControl.isHidden = true
        addAnotherPetControl.addTarget(
            self,
            action: #selector(addAnotherPetTapped),
            for: .touchUpInside
        )

        savedPetsScrollView.showsHorizontalScrollIndicator = false
        savedPetsScrollView.alwaysBounceHorizontal = true
        savedPetsScrollView.isHidden = true

        savedPetsStackView.axis = .horizontal
        savedPetsStackView.spacing = 12
        savedPetsStackView.alignment = .fill
        savedPetsStackView.isLayoutMarginsRelativeArrangement = true
        savedPetsStackView.layoutMargins = UIEdgeInsets(top: 0, left: 16, bottom: 0, right: 16)
    }

    private func setupNotificationsSection() {
        MainScreenStyling.styleSoftBanner(notificationsContainerView)
        notificationsTitleLabel.text = "main_notifications".localized
        FormScreenStyling.styleCaption(notificationsTitleLabel, alignment: .center)
    }

    private func setupDiarySection() {
        diaryTitleLabel.text = "main_diary_title".localized
        FormScreenStyling.styleLargeSectionTitle(diaryTitleLabel)

        MainScreenStyling.styleOutlinedCard(addDiaryRecordContainerView)

        MainScreenStyling.styleSectionIcon(diaryImage, systemName: "highlighter", tintColor: ViewPalette.accentGreen)

        addDiaryRecordTitleLabel.text = "main_diary_subtitle".localized
        FormScreenStyling.styleCardActionTitle(addDiaryRecordTitleLabel)
        addDiaryRecordSubtitleLabel.text = "main_diary_description".localized
        FormScreenStyling.styleCaption(addDiaryRecordSubtitleLabel, alignment: .center)

        addDiaryRecordButton.setTitle("main_diary_add_record".localized, for: .normal)
        ButtonStyling.styleSecondary(addDiaryRecordButton, fontSize: 15, cornerRadius: 14)
        addDiaryRecordButton.addTarget(
            self,
            action: #selector(addDiaryRecordTapped),
            for: .touchUpInside
        )

        upcomingRemindersView.isHidden = true
        upcomingRemindersView.onHeaderTapped = { [weak self] in
            AnalyticsService.log("main_diary_open", parameters: ["source": "reminders_header"])
            self?.router.showDiary(.list)
        }
        upcomingRemindersView.onReminderTapped = { [weak self] event in
            AnalyticsService.log("main_diary_event_open", parameters: ["source": "reminder_row"])
            self?.router.showDiary(.event(event.id))
        }
        upcomingRemindersView.onReminderCompleteTapped = { [weak self] event in
            self?.completeReminder(id: event.id)
        }
    }

    private func setupGallerySection() {
        galleryTitleLabel.text = "main_galery_title".localized
        FormScreenStyling.styleLargeSectionTitle(galleryTitleLabel)

        ButtonStyling.styleAccentLink(gallerySeeAllButton)
        gallerySeeAllButton.setTitle("main_gallery_see_all".localized, for: .normal)
        gallerySeeAllButton.addTarget(
            self,
            action: #selector(seeAllGalleryTapped),
            for: .touchUpInside
        )
        gallerySeeAllButton.isHidden = true

        galleryPreviewView.isHidden = true
        galleryPreviewView.onPhotoTapped = { [weak self] index in
            let photos = SessionStorage.galleryImages()
            guard photos.indices.contains(index) else { return }
            self?.openGalleryPhoto(at: index)
        }

        MainScreenStyling.styleOutlinedCard(addPhotoContainerView)

        MainScreenStyling.styleSectionIcon(
            galleryImage,
            systemName: "camera.on.rectangle",
            tintColor: .systemOrange
        )

        addPhotoTitleLabel.text = "main_galery_subtitle".localized
        FormScreenStyling.styleCardActionTitle(addPhotoTitleLabel)
        addPhotoSubtitleLabel.text = "main_gallery_description".localized
        FormScreenStyling.styleCaption(addPhotoSubtitleLabel, alignment: .center)

        addPhotoButton.setTitle("main_gallery_add_photo_button".localized, for: .normal)
        ButtonStyling.styleSecondary(addPhotoButton, fontSize: 15, cornerRadius: 14)
        addPhotoButton.addTarget(
            self,
            action: #selector(addPhotoTapped),
            for: .touchUpInside
        )
    }

    private func installViewHierarchy() {
        view.addSubview(scrollView)
        scrollView.addSubview(contentView)

        [
            logoContainerView,
            appNameLabel,
            greetingLabel,
            descriptionLabel,
            petSectionView,
            notificationsContainerView,
            diaryTitleLabel,
            addDiaryRecordContainerView,
            upcomingRemindersView,
            galleryTitleLabel,
            gallerySeeAllButton,
            galleryPreviewView,
            addPhotoContainerView
        ]
        .forEach { contentView.addSubview($0) }

        logoContainerView.addSubview(logoImageView)

        [
            addPetContainerView,
            savedPetsScrollView,
            addAnotherPetControl
        ]
        .forEach { petSectionView.addSubview($0) }

        savedPetsScrollView.addSubview(savedPetsStackView)

        [
            dogImage,
            addPetTitleLabel,
            addPetSubTitleLabel,
            addPetButton
        ]
        .forEach { addPetContainerView.addSubview($0) }

        notificationsContainerView.addSubview(notificationsTitleLabel)

        [
            diaryImage,
            addDiaryRecordTitleLabel,
            addDiaryRecordSubtitleLabel,
            addDiaryRecordButton
        ]
        .forEach { addDiaryRecordContainerView.addSubview($0) }

        [
            galleryImage,
            addPhotoTitleLabel,
            addPhotoSubtitleLabel,
            addPhotoButton
        ]
        .forEach { addPhotoContainerView.addSubview($0) }
    }
}

