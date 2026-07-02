//  PetCardAnimalTypeTableViewCell.swift
//  Mission PAWssible
//  Ячейка выбора типа животного (picker).

import UIKit
import SnapKit

final class PetCardAnimalTypeTableViewCell: UITableViewCell {

    // MARK: - Subviews
    private let titleLabel = UILabel()
    private let pickerView = UIPickerView()

    // MARK: - Properties
    var onAnimalTypeSelected: ((PetAnimalType) -> Void)?

    private let animalTypes = PetAnimalType.allCases
    private var selectedType: PetAnimalType?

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
        onAnimalTypeSelected = nil
    }

    // MARK: - Layout
    private func setupViewProperties() {
        selectionStyle = .none
    }

    private func setupSubviews() {
        titleLabel.text = "pet_profile_row_animalType".localized
        FormScreenStyling.styleFieldTitleLabel(titleLabel)

        pickerView.dataSource = self
        pickerView.delegate = self

        [titleLabel, pickerView].forEach { contentView.addSubview($0) }
    }

    private func setupConstraints() {
        titleLabel.snp.makeConstraints {
            $0.top.equalToSuperview().inset(6)
            $0.leading.trailing.equalToSuperview().inset(16)
        }

        pickerView.snp.makeConstraints {
            $0.top.equalTo(titleLabel.snp.bottom)
            $0.leading.trailing.equalToSuperview()
            $0.bottom.equalToSuperview().inset(2)
            $0.height.equalTo(50)
        }
    }

    // MARK: - Configure
    func configure(selectedType: PetAnimalType?) {
        self.selectedType = selectedType

        let row = animalTypes.firstIndex(where: { $0 == selectedType }) ?? 0
        pickerView.selectRow(row, inComponent: 0, animated: false)
    }
}

// MARK: - UIPickerViewDataSource & Delegate
extension PetCardAnimalTypeTableViewCell: UIPickerViewDataSource, UIPickerViewDelegate {

    func numberOfComponents(in pickerView: UIPickerView) -> Int { 1 }

    func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int {
        animalTypes.count
    }

    func pickerView(_ pickerView: UIPickerView, viewForRow row: Int, forComponent component: Int, reusing view: UIView?) -> UIView {
        let label = (view as? UILabel) ?? UILabel()
        PetCardStyling.stylePickerRowLabel(label, text: animalTypes[row].localizedTitle)
        return label
    }

    func pickerView(_ pickerView: UIPickerView, rowHeightForComponent component: Int) -> CGFloat {
        34
    }

    func pickerView(_ pickerView: UIPickerView, didSelectRow row: Int, inComponent component: Int) {
        let type = animalTypes[row]
        selectedType = type
        onAnimalTypeSelected?(type)
    }
}

extension PetCardAnimalTypeTableViewCell: MissionReusableCell {}
