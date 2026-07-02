//  PetCardViewController.swift
//  Mission PAWssible
//  Экран карточки питомца: создание, просмотр и редактирование.

import UIKit
import SnapKit

final class PetCardViewController: UIViewController {

    // MARK: - ViewModel
    private let viewModel: PetCardViewModelLogic

    // MARK: - Helpers
    private let photoPickerHelper = PhotoPickerHelper()

    // MARK: - Subviews
    private let tableView = UITableView(frame: .zero, style: .insetGrouped)

    private var groupedFormHeader: GroupedFormTableHeader!
    private var headerView: UIView { groupedFormHeader.view }

    private let saveFooterView = UIView()
    private let saveButton = UIButton(type: .system)
    private let deleteButton = UIButton(type: .system)

    // MARK: - Init
    init(viewModel: PetCardViewModelLogic) {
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
        setupSubviews()
        setupConstraints()
        bindViewModel()
        viewModel.viewDidLoad()
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.setNavigationBarHidden(false, animated: animated)
        viewModel.viewWillAppearRefresh()
    }

    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        resizeTableHeaderIfNeeded()
        resizeTableFooterIfNeeded()
    }

    // MARK: - Bindings
    private func bindViewModel() {
        viewModel.petData.bind { [weak self] _ in
            self?.tableView.reloadData()
        }
    }

    // MARK: - Layout
    private func setupViewProperties() {
        view.backgroundColor = .systemGroupedBackground
    }

    private func setupSubviews() {
        groupedFormHeader = UITableView.makeGroupedFormHeader(
            title: "pet_profile_title".localized,
            subtitle: "pet_profile_subtitle".localized
        )

        saveButton.setTitle("pet_profile_save_button".localized, for: .normal)
        ButtonStyling.stylePrimary(saveButton, cornerRadius: 14)
        saveButton.titleLabel?.font = .systemFont(ofSize: 16, weight: .medium)
        saveButton.addTarget(self, action: #selector(savePetTapped), for: .touchUpInside)

        PetCardStyling.styleDeleteButton(deleteButton, title: "pet_profile_delete_button".localized)
        deleteButton.isHidden = !viewModel.canDeletePet
        deleteButton.addTarget(self, action: #selector(deletePetTapped), for: .touchUpInside)

        PetCardStyling.configurePetCardTable(tableView, dataSource: self)
        tableView.tableHeaderView = headerView
        tableView.tableFooterView = saveFooterView

        [saveButton, deleteButton].forEach { saveFooterView.addSubview($0) }
        view.addSubview(tableView)
    }

    private func setupConstraints() {
        saveButton.snp.makeConstraints {
            $0.top.equalToSuperview().offset(24)
            $0.leading.trailing.equalToSuperview().inset(32)
            $0.height.equalTo(50)
        }

        deleteButton.snp.makeConstraints {
            $0.top.equalTo(saveButton.snp.bottom).offset(12)
            $0.leading.trailing.equalToSuperview().inset(32)
            $0.height.equalTo(44)
            $0.bottom.equalToSuperview().offset(-16)
        }

        tableView.snp.makeConstraints {
            $0.edges.equalTo(view.safeAreaLayoutGuide)
        }
    }

    private func resizeTableHeaderIfNeeded() {
        tableView.resizeGroupedFormHeaderIfNeeded(groupedFormHeader)
    }

    private func resizeTableFooterIfNeeded() {
        tableView.resizeFooterViewIfNeeded()
    }

    // MARK: - Actions
    @objc private func savePetTapped() {
        switch viewModel.savePet() {
        case .success:
            navigationController?.popViewController(animated: true)
        case .missingRequiredFields:
            showOKAlert(
                titleKey: "pet_profile_save_required_fields_title",
                messageKey: "pet_profile_save_required_fields_message"
            )
        }
    }

    @objc private func deletePetTapped() {
        showConfirmationAlert(
            titleKey: "pet_profile_delete_confirm_title",
            messageKey: "pet_profile_delete_confirm_message",
            confirmTitleKey: "pet_profile_delete_button"
        ) { [weak self] in
            self?.viewModel.deletePet()
            self?.navigationController?.popViewController(animated: true)
        }
    }

    private func uploadAvatarTapped() {
        photoPickerHelper.presentPhotoSourcePicker(from: self) { [weak self] image in
            self?.viewModel.saveAvatar(image)
        }
    }
}

// MARK: - UITableViewDataSource & Delegate
extension PetCardViewController: UITableViewDataSource, UITableViewDelegate {

    func numberOfSections(in tableView: UITableView) -> Int {
        1
    }

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        PetCardRow.ordered.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        petInfoCell(row: indexPath.row, tableView: tableView, indexPath: indexPath)
    }

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)

        let row = PetCardRow.ordered[indexPath.row]
        guard let field = row.infoField, field.usesTextInputAlert else { return }

        let data = viewModel.petData.value
        showTextFieldAlert(
            titleKey: field.editTitleKey,
            text: field.value(from: data),
            placeholderKey: field.titleKey
        ) { [weak self] text in
            self?.viewModel.save(
                field: field,
                text: text
            )
        }
    }

    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        switch PetCardRow.ordered[indexPath.row] {
        case .photo: return 180
        case .animalType: return UITableView.automaticDimension
        default: return UITableView.automaticDimension
        }
    }

    // MARK: - Private
    private func petInfoCell(row: Int, tableView: UITableView, indexPath: IndexPath) -> UITableViewCell {
        let data = viewModel.petData.value
        let rowType = PetCardRow.ordered[row]

        switch rowType {
        case .photo:
            let cell = tableView.dequeueReusableCell(
                withIdentifier: PetCardTitleTableViewCell.reuseIdentifier,
                for: indexPath
            ) as! PetCardTitleTableViewCell
            let avatarImage = data.avatarImageData.flatMap { UIImage(data: $0) }
            cell.configure(avatarImage: avatarImage)
            cell.onAvatarTapped = { [weak self] in
                self?.uploadAvatarTapped()
            }
            return cell

        case .animalType:
            let cell = tableView.dequeueReusableCell(
                withIdentifier: PetCardAnimalTypeTableViewCell.reuseIdentifier,
                for: indexPath
            ) as! PetCardAnimalTypeTableViewCell
            cell.configure(selectedType: PetAnimalType.from(stored: data.animalType))
            cell.onAnimalTypeSelected = { [weak self] type in
                self?.viewModel.save(
                    field: .animalType,
                    text: type.rawValue
                )
            }
            return cell

        case .gender:
            let cell = tableView.dequeueReusableCell(
                withIdentifier: PetCardGenderTableViewCell.reuseIdentifier,
                for: indexPath
            ) as! PetCardGenderTableViewCell
            cell.configure(selectedGender: PetGender.from(stored: data.gender))
            cell.onGenderSelected = { [weak self] gender in
                self?.viewModel.save(
                    field: .gender,
                    text: gender.rawValue
                )
            }
            return cell

        case .name, .breed, .colour, .age, .weight, .chipNumber, .comment:
            guard let field = rowType.infoField else { return UITableViewCell() }
            let cell = tableView.dequeueReusableCell(
                withIdentifier: PetCardInfoTableViewCell.reuseIdentifier,
                for: indexPath
            ) as! PetCardInfoTableViewCell
            cell.configure(
                field: field,
                value: field.value(from: data)
            )
            return cell
        }
    }
}
