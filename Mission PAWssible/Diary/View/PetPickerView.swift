//  PetPickerView.swift
//  Mission PAWssible
//  Выбор питомца при создании события.

import UIKit
import SnapKit

final class PetPickerView: UIView {

    // MARK: - Callbacks

    var onPetSelected: ((String) -> Void)?

    // MARK: - Subviews

    private let emptyLabel = UILabel()
    private let scrollView = UIScrollView()
    private let stackView = UIStackView()

    // MARK: - Properties

    var selectedPetName: String? {
        didSet { updateSelection() }
    }

    private var petButtons: [String: UIButton] = [:]
    private var petNames: [String] = []

    // MARK: - Init

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupSubviews()
        setupConstraints()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    // MARK: - Configure

    func configure(with pets: [PetCardData]) {
        configure(petNames: pets
            .map { $0.name.trimmingCharacters(in: .whitespacesAndNewlines) }
            .filter { !$0.isEmpty }
        )
    }

    func configure(petNames names: [String]) {
        petNames = names
            .map { $0.trimmingCharacters(in: .whitespacesAndNewlines) }
            .filter { !$0.isEmpty }

        stackView.arrangedSubviews.forEach {
            stackView.removeArrangedSubview($0)
            $0.removeFromSuperview()
        }
        petButtons.removeAll()

        let hasPets = !petNames.isEmpty
        emptyLabel.isHidden = hasPets
        scrollView.isHidden = !hasPets

        guard hasPets else {
            selectedPetName = nil
            return
        }

        for name in petNames {
            let button = makePetButton(title: name)
            petButtons[name] = button
            stackView.addArrangedSubview(button)
        }

        if let selectedPetName, petNames.contains(selectedPetName) {
            self.selectedPetName = selectedPetName
        } else {
            selectedPetName = petNames.first
        }
    }

    // MARK: - Layout

    private func setupSubviews() {
        emptyLabel.text = "diary_event_pet_empty".localized
        FormScreenStyling.styleCaption(emptyLabel)

        scrollView.showsHorizontalScrollIndicator = false
        scrollView.alwaysBounceHorizontal = true

        stackView.axis = .horizontal
        stackView.spacing = 10
        stackView.alignment = .fill

        [emptyLabel, scrollView].forEach { addSubview($0) }
        scrollView.addSubview(stackView)
    }

    private func setupConstraints() {
        emptyLabel.snp.makeConstraints {
            $0.edges.equalToSuperview()
        }
        scrollView.snp.makeConstraints {
            $0.edges.equalToSuperview()
            $0.height.equalTo(40)
        }
        stackView.snp.makeConstraints {
            $0.edges.equalToSuperview()
            $0.height.equalToSuperview()
        }
    }

    // MARK: - Private

    private func makePetButton(title: String) -> UIButton {
        let button = UIButton(type: .system)
        let config = DiaryStyling.makeSelectionChipButton(title: title, fontSize: 13, cornerRadius: 12)
        button.configuration = config
        button.addAction(UIAction { [weak self] _ in
            self?.selectedPetName = title
            self?.onPetSelected?(title)
        }, for: .touchUpInside)
        return button
    }

    private func updateSelection() {
        for (name, button) in petButtons {
            DiaryStyling.applySelectionChipStyle(to: button, isSelected: name == selectedPetName)
        }
    }
}
