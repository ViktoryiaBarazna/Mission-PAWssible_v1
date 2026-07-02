//  CategoryPickerView.swift
//  Mission PAWssible
//  Выбор категории события (прививка, прогулка и т.д.).

import UIKit
import SnapKit

final class CategoryPickerView: UIView {

    // MARK: - Callbacks

    var onCategorySelected: ((DiaryEventCategory) -> Void)?

    // MARK: - Subviews

    private let rootStack = UIStackView()
    private let topRow = UIStackView()
    private let bottomRow = UIStackView()
    private let categoryButtons: [UIButton] = DiaryEventCategory.allCases.map { _ in UIButton(type: .system) }

    // MARK: - Properties

    var selectedCategory: DiaryEventCategory = .vaccination {
        didSet { updateSelection() }
    }

    // MARK: - Init

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupSubviews()
        setupConstraints()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    // MARK: - Layout

    private func setupSubviews() {
        topRow.axis = .horizontal
        topRow.spacing = 10
        topRow.distribution = .fillEqually

        bottomRow.axis = .horizontal
        bottomRow.spacing = 10
        bottomRow.distribution = .fillEqually

        rootStack.axis = .vertical
        rootStack.spacing = 10
        [topRow, bottomRow].forEach { rootStack.addArrangedSubview($0) }

        for (index, category) in DiaryEventCategory.allCases.enumerated() {
            let button = categoryButtons[index]
            button.tag = index
            DiaryStyling.styleCategoryChipButton(button, title: category.titleKey.localized)
            button.addTarget(self, action: #selector(categoryTapped(_:)), for: .touchUpInside)
            if index < 2 {
                topRow.addArrangedSubview(button)
            } else {
                bottomRow.addArrangedSubview(button)
            }
        }

        updateSelection()

        addSubview(rootStack)
    }

    private func setupConstraints() {
        rootStack.snp.makeConstraints {
            $0.edges.equalToSuperview()
        }
    }

    // MARK: - Actions

    @objc private func categoryTapped(_ sender: UIButton) {
        guard DiaryEventCategory.allCases.indices.contains(sender.tag) else { return }
        selectedCategory = DiaryEventCategory.allCases[sender.tag]
        onCategorySelected?(selectedCategory)
    }

    // MARK: - Private

    private func updateSelection() {
        for (index, category) in DiaryEventCategory.allCases.enumerated() {
            DiaryStyling.applySelectionChipStyle(
                to: categoryButtons[index],
                isSelected: category == selectedCategory
            )
        }
    }
}
