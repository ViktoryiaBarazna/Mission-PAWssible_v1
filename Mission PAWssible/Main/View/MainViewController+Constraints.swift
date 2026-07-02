//  MainViewController+Constraints.swift
//  Mission PAWssible
//  SnapKit-констрейнты главного экрана и переключаемые layout-группы.

import UIKit
import SnapKit

extension MainViewController {

    // MARK: - Layout
    struct SwitchableLayout {
        var descriptionLabel: [Constraint] = []
        var petSectionTopFromDescription: [Constraint] = []
        var petSectionTopWhenSavedOnly: [Constraint] = []
        var emptyPetSection: [Constraint] = []
        var savedPetsScroll: [Constraint] = []
        var savedPetsStackFullWidth: [Constraint] = []
        var addAnotherPet: [Constraint] = []
        var emptyPetCard: [Constraint] = []
        var diaryEmptySection: [Constraint] = []
        var upcomingReminders: [Constraint] = []
        var galleryTopFromDiaryEmpty: [Constraint] = []
        var galleryTopFromReminders: [Constraint] = []
        var galleryEmptyBottom: [Constraint] = []
        var galleryPreviewLayout: [Constraint] = []
        var galleryPreviewBottom: [Constraint] = []
    }

    func setupConstraints() {
        setupScrollConstraints()
        setupHeaderConstraints()
        setupPetSectionConstraints()
        setupNotificationsConstraints()
        setupDiarySectionConstraints()
        setupGallerySectionConstraints()
    }

    private func setupScrollConstraints() {
        scrollView.snp.makeConstraints {
            $0.edges.equalTo(view.safeAreaLayoutGuide)
        }
        contentView.snp.makeConstraints {
            $0.edges.equalTo(scrollView.contentLayoutGuide)
            $0.width.equalTo(scrollView.frameLayoutGuide)
        }
    }

    private func setupHeaderConstraints() {
        logoContainerView.snp.makeConstraints {
            $0.top.equalToSuperview().offset(10)
            $0.centerX.equalToSuperview()
            $0.width.equalToSuperview().multipliedBy(0.713)
            $0.height.equalTo(logoContainerView.snp.width).multipliedBy(0.85)
        }
        logoImageView.snp.makeConstraints {
            $0.center.equalToSuperview()
            $0.width.height.equalToSuperview()
        }

        appNameLabel.snp.makeConstraints {
            $0.top.equalTo(logoContainerView.snp.bottom).offset(12)
            $0.leading.trailing.equalToSuperview().inset(24)
        }
        greetingLabel.snp.makeConstraints {
            $0.top.equalTo(appNameLabel.snp.bottom).offset(20)
            $0.leading.trailing.equalToSuperview().inset(24)
        }

        switchableLayout.descriptionLabel = descriptionLabel.snp.prepareConstraints {
            $0.top.equalTo(greetingLabel.snp.bottom).offset(8)
            $0.leading.trailing.equalToSuperview().inset(24)
        }
    }

    private func setupPetSectionConstraints() {
        switchableLayout.petSectionTopFromDescription = petSectionView.snp.prepareConstraints {
            $0.top.equalTo(descriptionLabel.snp.bottom).offset(40)
        }
        switchableLayout.petSectionTopWhenSavedOnly = petSectionView.snp.prepareConstraints {
            $0.top.equalTo(greetingLabel.snp.bottom).offset(24)
        }

        petSectionView.snp.makeConstraints {
            $0.leading.trailing.equalToSuperview()
        }

        switchableLayout.emptyPetSection = addPetContainerView.snp.prepareConstraints {
            $0.top.bottom.equalToSuperview()
            $0.leading.trailing.equalToSuperview().inset(24)
        }

        switchableLayout.savedPetsScroll = savedPetsScrollView.snp.prepareConstraints {
            $0.top.leading.trailing.equalToSuperview()
            $0.height.equalTo(76)
        }

        switchableLayout.addAnotherPet = addAnotherPetControl.snp.prepareConstraints {
            $0.top.equalTo(savedPetsScrollView.snp.bottom).offset(16)
            $0.centerX.equalToSuperview()
            $0.bottom.equalToSuperview()
        }

        savedPetsStackView.snp.makeConstraints {
            $0.edges.equalToSuperview()
            $0.height.equalToSuperview()
        }

        switchableLayout.savedPetsStackFullWidth = savedPetsStackView.snp.prepareConstraints {
            $0.width.equalTo(savedPetsScrollView.frameLayoutGuide)
        }

        switchableLayout.emptyPetCard =
            dogImage.snp.prepareConstraints {
                $0.top.equalToSuperview().offset(20)
                $0.centerX.equalToSuperview()
                $0.size.equalTo(CGSize(width: 50, height: 40))
            }
            + addPetTitleLabel.snp.prepareConstraints {
                $0.top.equalTo(dogImage.snp.bottom).offset(20)
                $0.leading.trailing.equalToSuperview().inset(16)
            }
            + addPetSubTitleLabel.snp.prepareConstraints {
                $0.top.equalTo(addPetTitleLabel.snp.bottom).offset(10)
                $0.leading.trailing.equalToSuperview().inset(16)
            }
            + addPetButton.snp.prepareConstraints {
                $0.top.equalTo(addPetSubTitleLabel.snp.bottom).offset(15)
                $0.leading.trailing.equalToSuperview().inset(32)
                $0.height.equalTo(50)
                $0.bottom.equalToSuperview().offset(-20)
            }
    }

    private func setupNotificationsConstraints() {
        notificationsContainerView.snp.makeConstraints {
            $0.top.equalTo(petSectionView.snp.bottom).offset(20)
            $0.leading.trailing.equalToSuperview().inset(24)
        }
        notificationsTitleLabel.snp.makeConstraints {
            $0.top.equalToSuperview().offset(20)
            $0.leading.trailing.equalToSuperview().inset(16)
            $0.bottom.equalToSuperview().offset(-20)
        }
    }

    private func setupDiarySectionConstraints() {
        switchableLayout.diaryEmptySection =
            diaryTitleLabel.snp.prepareConstraints {
                $0.top.equalTo(notificationsContainerView.snp.bottom).offset(40)
                $0.leading.trailing.equalToSuperview().inset(24)
            }
            + addDiaryRecordContainerView.snp.prepareConstraints {
                $0.top.equalTo(diaryTitleLabel.snp.bottom).offset(20)
                $0.leading.trailing.equalToSuperview().inset(24)
            }

        MainScreenLayout.layoutActionCard(
            icon: diaryImage,
            iconSize: CGSize(width: 30, height: 30),
            title: addDiaryRecordTitleLabel,
            subtitle: addDiaryRecordSubtitleLabel,
            button: addDiaryRecordButton,
            buttonHorizontalInset: 40,
            buttonHeight: 40
        )

        switchableLayout.upcomingReminders = upcomingRemindersView.snp.prepareConstraints {
            $0.top.equalTo(notificationsContainerView.snp.bottom).offset(40)
            $0.leading.trailing.equalToSuperview().inset(24)
        }
    }

    private func setupGallerySectionConstraints() {
        switchableLayout.galleryTopFromDiaryEmpty = galleryTitleLabel.snp.prepareConstraints {
            $0.top.equalTo(addDiaryRecordContainerView.snp.bottom).offset(40)
        }
        switchableLayout.galleryTopFromReminders = galleryTitleLabel.snp.prepareConstraints {
            $0.top.equalTo(upcomingRemindersView.snp.bottom).offset(40)
        }

        galleryTitleLabel.snp.makeConstraints {
            $0.leading.equalToSuperview().inset(24)
        }
        gallerySeeAllButton.snp.makeConstraints {
            $0.centerY.equalTo(galleryTitleLabel)
            $0.trailing.equalToSuperview().inset(24)
            $0.leading.greaterThanOrEqualTo(galleryTitleLabel.snp.trailing).offset(8)
        }

        addPhotoContainerView.snp.makeConstraints {
            $0.top.equalTo(galleryTitleLabel.snp.bottom).offset(20)
            $0.leading.trailing.equalToSuperview().inset(24)
        }

        switchableLayout.galleryEmptyBottom = addPhotoContainerView.snp.prepareConstraints {
            $0.bottom.equalToSuperview().offset(-24)
        }
        switchableLayout.galleryPreviewLayout = galleryPreviewView.snp.prepareConstraints {
            $0.top.equalTo(galleryTitleLabel.snp.bottom).offset(12)
            $0.leading.trailing.equalToSuperview().inset(24)
        }
        switchableLayout.galleryPreviewBottom = galleryPreviewView.snp.prepareConstraints {
            $0.bottom.equalToSuperview().offset(-24)
        }

        MainScreenLayout.layoutActionCard(
            icon: galleryImage,
            iconSize: CGSize(width: 40, height: 30),
            title: addPhotoTitleLabel,
            subtitle: addPhotoSubtitleLabel,
            button: addPhotoButton,
            buttonHorizontalInset: 40,
            buttonHeight: 40
        )
    }
}
