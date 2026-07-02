//  FilterChipsView.swift
//  Mission PAWssible
//  Горизонтальные фильтры (категория / питомец) на экране журнала.

import UIKit
import SnapKit

final class FilterChipsView: UIView {

    // MARK: - Callbacks
    var onSelectionChanged: ((Int) -> Void)?

    // MARK: - Subviews
    private let scrollView = UIScrollView()
    private let stackView = UIStackView()
    private var chipButtons: [UIButton] = []
    private var selectedIndex = 0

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
    func configure(items: [String], selectedIndex: Int) {
        self.selectedIndex = selectedIndex

        chipButtons.forEach { button in
            stackView.removeArrangedSubview(button)
            button.removeFromSuperview()
        }
        chipButtons.removeAll()

        for (index, title) in items.enumerated() {
            let button = makeChipButton(title: title, index: index)
            chipButtons.append(button)
            stackView.addArrangedSubview(button)
        }

        updateChipStyles()
        scrollToSelectedChip(animated: false)
    }

    // MARK: - Layout
    private func setupSubviews() {
        scrollView.showsHorizontalScrollIndicator = false
        scrollView.alwaysBounceHorizontal = true
        scrollView.contentInset = UIEdgeInsets(top: 0, left: 0, bottom: 0, right: 4)

        stackView.axis = .horizontal
        stackView.spacing = 8
        stackView.alignment = .fill
        stackView.distribution = .fill

        registerForTraitChanges([UITraitUserInterfaceStyle.self]) { (self: FilterChipsView, _) in
            self.updateChipStyles()
        }

        addSubview(scrollView)
        scrollView.addSubview(stackView)
    }

    private func setupConstraints() {
        snp.makeConstraints {
            $0.height.equalTo(36)
        }

        scrollView.snp.makeConstraints {
            $0.edges.equalToSuperview()
        }

        stackView.snp.makeConstraints {
            $0.edges.equalTo(scrollView.contentLayoutGuide)
            $0.height.equalTo(scrollView.frameLayoutGuide)
        }
    }

    private func makeChipButton(title: String, index: Int) -> UIButton {
        let button = UIButton(type: .system)
        button.tag = index
        DiaryStyling.styleFilterChipButton(button, title: title)
        button.addTarget(self, action: #selector(chipTapped(_:)), for: .touchUpInside)
        return button
    }

    private func updateChipStyles() {
        for (index, button) in chipButtons.enumerated() {
            DiaryStyling.applyFilterChipStyle(
                to: button,
                isSelected: index == selectedIndex,
                traitCollection: traitCollection
            )
        }
    }

    private func scrollToSelectedChip(animated: Bool) {
        layoutIfNeeded()
        guard chipButtons.indices.contains(selectedIndex) else { return }
        let button = chipButtons[selectedIndex]
        scrollView.scrollRectToVisible(button.frame.insetBy(dx: -12, dy: 0), animated: animated)
    }

    // MARK: - Actions
    @objc private func chipTapped(_ sender: UIButton) {
        selectedIndex = sender.tag
        updateChipStyles()
        scrollToSelectedChip(animated: true)
        onSelectionChanged?(selectedIndex)
    }
}
