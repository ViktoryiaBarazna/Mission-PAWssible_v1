//  MainViewController.swift
//  Mission PAWssible
//  Главный экран вкладки «Главная»: секции питомцев, дневника и галереи, обновление контента и переходы.

import UIKit
import SnapKit

final class MainViewController: UIViewController {

    // MARK: - Router
    let router: MainRouting

    // MARK: - Subviews
    let scrollView = UIScrollView()
    let contentView = UIView()

    let logoContainerView = UIView()
    let logoImageView = UIImageView()

    let appNameLabel = UILabel()
    let greetingLabel = UILabel()
    let descriptionLabel = UILabel()

    let addAnotherPetControl = AddAnotherPetControl()

    let petSectionView = UIView()
    let addPetContainerView = UIView()
    let savedPetsScrollView = UIScrollView()
    let savedPetsStackView = UIStackView()

    let dogImage = UIImageView()
    let addPetTitleLabel = UILabel()
    let addPetSubTitleLabel = UILabel()
    let addPetButton = UIButton(type: .system)

    var switchableLayout = SwitchableLayout()

    let notificationsContainerView = UIView()
    let notificationsTitleLabel = UILabel()

    let diaryTitleLabel = UILabel()
    let diaryImage = UIImageView()
    let addDiaryRecordContainerView = UIView()
    let addDiaryRecordTitleLabel = UILabel()
    let addDiaryRecordSubtitleLabel = UILabel()
    let addDiaryRecordButton = UIButton(type: .system)
    let upcomingRemindersView = UpcomingRemindersView()

    let galleryTitleLabel = UILabel()
    let gallerySeeAllButton = UIButton(type: .system)
    let galleryPreviewView = GalleryPreviewView()
    let galleryImage = UIImageView()
    let addPhotoContainerView = UIView()
    let addPhotoTitleLabel = UILabel()
    let addPhotoSubtitleLabel = UILabel()
    let addPhotoButton = UIButton(type: .system)

    // MARK: - Properties
    private let galleryPhotoService = GalleryPhotoService()

    // MARK: - Init
    init(router: MainRouting) {
        self.router = router
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        setupViewProperties()
        setupSubviews()
        setupConstraints()
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.setNavigationBarHidden(false, animated: animated)
        refreshContent()
    }

    // MARK: - Layout

    private func setupViewProperties() {
        view.backgroundColor = ViewPalette.mainThemeBackground
    }

    // MARK: - Refresh

    func refreshVisibleContent() {
        refreshContent()
    }

    private func refreshContent() {
        greetingLabel.text = makeGreetingText()
        refreshPetCardSection()
        refreshDiarySection()
        refreshGallerySection()
    }

    func makeGreetingText() -> String {
        let name = SessionStorage.greetingName()
        guard !name.isEmpty else { return "main_greeting_fallback".localized }
        return "main_greeting".localized(name)
    }

    // MARK: - Pet section

    private func refreshPetCardSection() {
        let pets = SessionStorage.savedPets()
        updatePetSectionHeader(savedPetsCount: pets.count)

        if pets.isEmpty {
            configureEmptyPetCard()
        } else {
            configureSavedPetsCarousel(pets)
        }
    }

    private func updatePetSectionHeader(savedPetsCount: Int) {
        let showsSavedPetLayout = savedPetsCount > 0
        let showsAddAnotherPet = savedPetsCount >= 1

        descriptionLabel.isHidden = showsSavedPetLayout
        addAnotherPetControl.isHidden = !showsAddAnotherPet

        switchableLayout.descriptionLabel.setActive(!showsSavedPetLayout)
        switchableLayout.petSectionTopFromDescription.setActive(!showsSavedPetLayout)
        switchableLayout.petSectionTopWhenSavedOnly.setActive(showsSavedPetLayout)
        switchableLayout.emptyPetSection.setActive(!showsSavedPetLayout)
        switchableLayout.savedPetsScroll.setActive(showsSavedPetLayout)
        switchableLayout.addAnotherPet.setActive(showsAddAnotherPet)
    }

    private func configureEmptyPetCard() {
        switchableLayout.emptyPetCard.setActive(true)

        addPetContainerView.isHidden = false
        savedPetsScrollView.isHidden = true

        [
            dogImage,
            addPetTitleLabel,
            addPetSubTitleLabel,
            addPetButton
        ]
        .forEach { $0.isHidden = false }
    }

    private func configureSavedPetsCarousel(_ pets: [PetCardData]) {
        addPetContainerView.isHidden = true
        savedPetsScrollView.isHidden = false
        switchableLayout.emptyPetCard.setActive(false)

        savedPetsStackView.arrangedSubviews.forEach { view in
            savedPetsStackView.removeArrangedSubview(view)
            view.removeFromSuperview()
        }

        let isSinglePet = pets.count == 1
        savedPetsScrollView.isScrollEnabled = !isSinglePet
        savedPetsScrollView.alwaysBounceHorizontal = !isSinglePet
        switchableLayout.savedPetsStackFullWidth.setActive(isSinglePet)

        for (index, pet) in pets.enumerated() {
            let card = SavedPetCardView()
            card.configure(with: pet)
            card.onEditTapped = { [weak self] in
                AnalyticsService.log("main_pet_edit_tap", parameters: ["pet_index": index])
                self?.router.showPetCard(mode: .editExisting(petIndex: index))
            }

            if isSinglePet {
                let leadingSpacer = UIView()
                let trailingSpacer = UIView()
                savedPetsStackView.addArrangedSubview(leadingSpacer)
                savedPetsStackView.addArrangedSubview(card)
                savedPetsStackView.addArrangedSubview(trailingSpacer)
                leadingSpacer.snp.makeConstraints {
                    $0.width.equalTo(trailingSpacer)
                }
            } else {
                savedPetsStackView.addArrangedSubview(card)
            }

            card.snp.makeConstraints {
                $0.width.equalTo(savedPetsScrollView.snp.width)
                    .multipliedBy(0.5)
                    .offset(-22)
            }
        }
    }

    // MARK: - Diary section
    private func refreshDiarySection() {
        let upcomingEvents = SessionStorage.upcomingDiaryEvents(limit: 2)
        let hasUpcomingReminders = !upcomingEvents.isEmpty

        diaryTitleLabel.isHidden = hasUpcomingReminders
        addDiaryRecordContainerView.isHidden = hasUpcomingReminders
        upcomingRemindersView.isHidden = !hasUpcomingReminders

        switchableLayout.diaryEmptySection.setActive(!hasUpcomingReminders)
        switchableLayout.upcomingReminders.setActive(hasUpcomingReminders)
        switchableLayout.galleryTopFromDiaryEmpty.setActive(!hasUpcomingReminders)
        switchableLayout.galleryTopFromReminders.setActive(hasUpcomingReminders)

        if hasUpcomingReminders {
            upcomingRemindersView.configure(with: upcomingEvents)
            contentView.bringSubviewToFront(upcomingRemindersView)
        } else {
            contentView.bringSubviewToFront(addDiaryRecordContainerView)
        }

        contentView.layoutIfNeeded()
    }

    func completeReminder(id: UUID) {
        guard DiaryEventService.complete(id: id) else { return }
        AnalyticsService.log("diary_event_complete", parameters: ["source": "main"])
        refreshContent()
    }

    // MARK: - Gallery section
    private func refreshGallerySection() {
        let photos = SessionStorage.galleryImages()
        let hasPhotos = !photos.isEmpty

        gallerySeeAllButton.isHidden = !hasPhotos
        galleryPreviewView.isHidden = !hasPhotos
        galleryPreviewView.isUserInteractionEnabled = hasPhotos
        addPhotoContainerView.isHidden = hasPhotos

        switchableLayout.galleryEmptyBottom.setActive(!hasPhotos)
        switchableLayout.galleryPreviewLayout.setActive(hasPhotos)
        switchableLayout.galleryPreviewBottom.setActive(hasPhotos)

        if hasPhotos {
            let previewPhotos = Array(photos.prefix(3))
            galleryPreviewView.configure(with: previewPhotos)
            contentView.bringSubviewToFront(galleryPreviewView)
        } else {
            contentView.bringSubviewToFront(addPhotoContainerView)
        }
    }

    func openGalleryPhoto(at index: Int) {
        let photos = SessionStorage.galleryImages()
        guard photos.indices.contains(index) else { return }
        galleryPhotoService.presentPhotoViewer(
            from: self,
            photo: photos[index],
            analyticsSource: "main_preview",
            photoIndex: index
        )
    }

    // MARK: - Actions
    @objc func addPetTapped() {
        AnalyticsService.log("main_add_pet_tap", parameters: ["source": "empty_state"])
        router.showPetCard(mode: .createNew)
    }

    @objc func addAnotherPetTapped() {
        AnalyticsService.log("main_add_pet_tap", parameters: ["source": "add_another"])
        router.showPetCard(mode: .createNew)
    }

    @objc func addDiaryRecordTapped() {
        AnalyticsService.log("main_diary_add_tap", parameters: ["source": "main"])
        router.showDiary(.addNew)
    }

    @objc func addPhotoTapped() {
        galleryPhotoService.addPhoto(from: self, analyticsSource: "main") { [weak self] in
            self?.refreshGallerySection()
        }
    }

    @objc func seeAllGalleryTapped() {
        AnalyticsService.log("main_gallery_see_all")
        router.showPhotoGallery()
    }
}
