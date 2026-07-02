//  DiaryViewController.swift
//  Mission PAWssible
//  Экран «Журнал»: список событий, фильтры по категории и питомцу.

import UIKit
import SnapKit

final class DiaryViewController: UIViewController {

    // MARK: - ViewModel
    private let viewModel: DiaryViewModelLogic

    // MARK: - Subviews
    private let tableView = UITableView(frame: .zero, style: .plain)
    private let filtersContainerView = UIView()
    private let categoryFilterView = FilterChipsView()
    private let petFilterView = FilterChipsView()
    private let sectionHeaderView = UIView()
    private let sectionTitleLabel = UILabel()
    private let sortButton = UIButton(type: .system)
    private let emptyStateLabel = UILabel()

    private var sectionTopFromPetConstraint: Constraint?
    private var sectionTopFromCategoryConstraint: Constraint?

    private var addEventOverlayPresenter: UIViewController?

    private var displayedEvents: [DiaryEvent] = []

    // MARK: - Init
    init(viewModel: DiaryViewModelLogic = DiaryViewModel()) {
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        setupViewProperties()
        setupNavigationBar()
        setupSubviews()
        setupConstraints()
        bindViewModel()
        rebuildFilterChips()
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.setNavigationBarHidden(false, animated: animated)
        navigationItem.title = "diary_title".localized
        viewModel.refresh()
    }

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        handlePendingEventNavigationIfNeeded()
    }

    // MARK: - Bindings
    private func bindViewModel() {
        viewModel.filteredEvents.bind { [weak self] _ in
            self?.refreshEventsList()
        }
    }

    // MARK: - Layout
    private func setupViewProperties() {
        view.backgroundColor = ViewPalette.mainThemeBackground
    }

    private func setupNavigationBar() {
        navigationItem.title = "diary_title".localized

        let addButton = UIBarButtonItem(
            image: UIImage(systemName: "plus"),
            style: .plain,
            target: self,
            action: #selector(addEventTapped)
        )
        addButton.tintColor = ViewPalette.accentGreen
        navigationItem.rightBarButtonItem = addButton
    }

    private func setupSubviews() {
        categoryFilterView.onSelectionChanged = { [weak self] index in
            self?.categoryFilterChanged(index)
        }

        petFilterView.onSelectionChanged = { [weak self] index in
            self?.petFilterChanged(index)
        }

        sectionTitleLabel.text = "diary_section_recent".localized.uppercased()
        FormScreenStyling.styleSectionHeader(sectionTitleLabel)

        DiaryStyling.styleSortButton(sortButton, title: "diary_sort".localized)
        sortButton.addTarget(self, action: #selector(sortTapped), for: .touchUpInside)

        FormScreenStyling.styleEmptyState(emptyStateLabel)
        emptyStateLabel.isHidden = true

        DiaryStyling.configureEventsTable(tableView, dataSource: self)

        [sectionTitleLabel, sortButton].forEach { sectionHeaderView.addSubview($0) }

        [
            categoryFilterView,
            petFilterView,
            sectionHeaderView
        ]
        .forEach { filtersContainerView.addSubview($0) }

        [
            filtersContainerView,
            tableView,
            emptyStateLabel
        ]
        .forEach { view.addSubview($0) }
    }

    private func setupConstraints() {
        filtersContainerView.snp.makeConstraints {
            $0.top.leading.trailing.equalTo(view.safeAreaLayoutGuide)
        }

        tableView.snp.makeConstraints {
            $0.top.equalTo(filtersContainerView.snp.bottom)
            $0.leading.trailing.bottom.equalTo(view.safeAreaLayoutGuide)
        }

        categoryFilterView.snp.makeConstraints {
            $0.top.equalToSuperview().offset(12)
            $0.leading.trailing.equalToSuperview().inset(16)
        }

        petFilterView.snp.makeConstraints {
            $0.top.equalTo(categoryFilterView.snp.bottom).offset(12)
            $0.leading.trailing.equalToSuperview().inset(16)
        }

        sectionHeaderView.snp.makeConstraints {
            sectionTopFromPetConstraint = $0.top.equalTo(petFilterView.snp.bottom).offset(20).constraint
            sectionTopFromCategoryConstraint = $0.top.equalTo(categoryFilterView.snp.bottom).offset(20).constraint
            $0.leading.trailing.equalToSuperview().inset(16)
            $0.height.equalTo(24)
            $0.bottom.equalToSuperview().offset(-8)
        }
        sectionTopFromCategoryConstraint?.deactivate()

        sectionTitleLabel.snp.makeConstraints {
            $0.leading.centerY.equalToSuperview()
        }

        sortButton.snp.makeConstraints {
            $0.trailing.centerY.equalToSuperview()
            $0.leading.greaterThanOrEqualTo(sectionTitleLabel.snp.trailing).offset(8)
        }

        emptyStateLabel.snp.makeConstraints {
            $0.center.equalTo(tableView)
            $0.leading.trailing.equalToSuperview().inset(32)
        }
    }

    // MARK: - Filters
    private func rebuildFilterChips() {
        let categoryTitles = ["diary_filter_all".localized]
            + DiaryEventCategory.allCases.map { $0.titleKey.localized }
        let selectedCategoryIndex: Int
        if let selectedCategory = viewModel.selectedCategory.value,
           let index = DiaryEventCategory.allCases.firstIndex(of: selectedCategory) {
            selectedCategoryIndex = index + 1
        } else {
            selectedCategoryIndex = 0
        }
        categoryFilterView.configure(
            items: categoryTitles,
            selectedIndex: selectedCategoryIndex
        )

        let petNames = viewModel.availablePetNames()
        let petTitles = ["diary_filter_all_pets".localized] + petNames
        let selectedPetIndex: Int
        if let selectedPet = viewModel.selectedPetName.value,
           let index = petNames.firstIndex(of: selectedPet) {
            selectedPetIndex = index + 1
        } else {
            selectedPetIndex = 0
        }
        petFilterView.configure(
            items: petTitles,
            selectedIndex: selectedPetIndex
        )
        let showsPetFilter = !petNames.isEmpty
        petFilterView.isHidden = !showsPetFilter
        sectionTopFromPetConstraint?.isActive = showsPetFilter
        sectionTopFromCategoryConstraint?.isActive = !showsPetFilter
    }

    private func categoryFilterChanged(_ index: Int) {
        if index == 0 {
            viewModel.selectCategory(nil)
        } else {
            viewModel.selectCategory(DiaryEventCategory.allCases[index - 1])
        }
    }

    private func petFilterChanged(_ index: Int) {
        if index == 0 {
            viewModel.selectPet(nil)
        } else {
            let petNames = viewModel.availablePetNames()
            guard petNames.indices.contains(index - 1) else { return }
            viewModel.selectPet(petNames[index - 1])
        }
    }

    // MARK: - Refresh
    private func refreshEventsList() {
        displayedEvents = viewModel.filteredEvents.value
        rebuildFilterChips()

        let hasEvents = !displayedEvents.isEmpty
        emptyStateLabel.isHidden = hasEvents
        tableView.isHidden = !hasEvents

        if hasEvents {
            emptyStateLabel.text = nil
        } else if viewModel.hasAnyEvents {
            emptyStateLabel.text = "diary_empty_filtered".localized
        } else {
            emptyStateLabel.text = "diary_empty".localized
        }

        tableView.reloadData()
    }

    private func handlePendingEventNavigationIfNeeded() {
        if DiaryNavigationStore.consumeShouldPresentAdd() {
            addEventTapped()
            return
        }

        guard let eventID = DiaryNavigationStore.consumePendingEventID(),
              viewModel.containsEvent(id: eventID) else {
            return
        }

        viewModel.selectCategory(nil)
        viewModel.selectPet(nil)
        refreshEventsList()

        guard let index = displayedEvents.firstIndex(where: { $0.id == eventID }) else { return }

        let indexPath = IndexPath(row: index, section: 0)
        tableView.layoutIfNeeded()
        tableView.scrollToRow(at: indexPath, at: .middle, animated: true)

        let event = displayedEvents[index]
        DispatchQueue.main.async { [weak self] in
            self?.editEvent(event)
        }
    }

    // MARK: - Actions
    @objc private func sortTapped() {
        let sheet = UIAlertController(title: "diary_sort".localized, message: nil, preferredStyle: .actionSheet)
        sheet.addAction(UIAlertAction(title: "diary_sort_newest".localized, style: .default) { [weak self] _ in
            guard let self, !self.viewModel.sortNewestFirst.value else { return }
            self.viewModel.toggleSortOrder()
        })
        sheet.addAction(UIAlertAction(title: "diary_sort_oldest".localized, style: .default) { [weak self] _ in
            guard let self, self.viewModel.sortNewestFirst.value else { return }
            self.viewModel.toggleSortOrder()
        })
        sheet.addAction(UIAlertAction(title: "cancel".localized, style: .cancel))
        if let popover = sheet.popoverPresentationController {
            popover.sourceView = sortButton
            popover.sourceRect = sortButton.bounds
        }
        present(sheet, animated: true)
    }

    @objc private func addEventTapped() {
        if addEventOverlayPresenter?.presentingViewController != nil {
            return
        }
        addEventOverlayPresenter = nil
        presentEventOverlay(mode: .add(initialDate: Date()))
    }

    private func editEvent(_ event: DiaryEvent) {
        if addEventOverlayPresenter?.presentingViewController != nil {
            return
        }
        addEventOverlayPresenter = nil
        presentEventOverlay(mode: .edit(event))
    }

    private func presentEventOverlay(mode: DiaryEventFormMode) {
        let overlay = AddEventOverlayView()
        overlay.onSave = { [weak self] title, details, date, category, petName in
            guard let self else { return false }
            switch mode {
            case .add:
                return self.viewModel.addEvent(
                    title: title,
                    details: details,
                    date: date,
                    category: category,
                    petName: petName
                )
            case .edit(let event):
                return self.viewModel.updateEvent(
                    id: event.id,
                    title: title,
                    details: details,
                    date: date,
                    category: category,
                    petName: petName
                )
            }
        }
        overlay.onDismiss = { [weak self] in
            self?.addEventOverlayPresenter?.dismiss(animated: false)
            self?.addEventOverlayPresenter = nil
        }

        let presenter = UIViewController()
        presenter.modalPresentationStyle = .overFullScreen
        presenter.view.backgroundColor = .clear

        addEventOverlayPresenter = presenter

        present(presenter, animated: false) {
            overlay.present(
                in: presenter.view,
                mode: mode,
                petNames: self.viewModel.availablePetNames()
            )
        }
    }
}

// MARK: - UITableViewDataSource
extension DiaryViewController: UITableViewDataSource {

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        displayedEvents.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(
            withIdentifier: EventCell.reuseIdentifier,
            for: indexPath
        ) as! EventCell

        cell.configure(with: displayedEvents[indexPath.row])
        return cell
    }
}

// MARK: - UITableViewDelegate
extension DiaryViewController: UITableViewDelegate {

    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        UITableView.automaticDimension
    }

    func tableView(_ tableView: UITableView, estimatedHeightForRowAt indexPath: IndexPath) -> CGFloat {
        84
    }

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        let event = displayedEvents[indexPath.row]
        guard !event.isCompleted else { return }
        editEvent(event)
    }

    func tableView(
        _ tableView: UITableView,
        trailingSwipeActionsConfigurationForRowAt indexPath: IndexPath
    ) -> UISwipeActionsConfiguration? {
        let event = displayedEvents[indexPath.row]
        let deleteAction = UIContextualAction(style: .destructive, title: "diary_delete_event".localized) { [weak self] _, _, completion in
            self?.viewModel.deleteEvent(id: event.id)
            completion(true)
        }
        deleteAction.backgroundColor = .systemRed
        return UISwipeActionsConfiguration(actions: [deleteAction])
    }
}
