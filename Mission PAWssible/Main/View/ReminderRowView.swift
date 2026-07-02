//  ReminderRowView.swift
//  Mission PAWssible
//  Одна строка ближайшего напоминания: название, категория, дата и кнопка выполнения.

import UIKit
import SnapKit

final class ReminderRowView: UIView {

    // MARK: - Callbacks
    /// Нажатие на строку — открыть событие в дневнике.
    var onTapped: (() -> Void)?
    /// Нажатие на квадрат слева — отметить напоминание выполненным.
    var onCompleteTapped: (() -> Void)?

    // MARK: - Subviews
    private let accentBar = UIView()
    private let completeButton = UIButton(type: .system)
    private let titleLabel = UILabel()
    private let categoryIconView = UIImageView()
    private let subtitleLabel = UILabel()
    private let chevronView = UIImageView()
    private let separatorView = UIView()

    // MARK: - Init
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupViewProperties()
        setupSubviews()
        setupConstraints()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    // MARK: - Configure
    func configure(with event: DiaryEvent, accentAlpha: CGFloat, showsSeparator: Bool) {
        titleLabel.text = event.title

        let iconConfig = UIImage.SymbolConfiguration(pointSize: 13, weight: .medium)
        categoryIconView.image = UIImage(
            systemName: event.category.iconSystemName,
            withConfiguration: iconConfig
        )
        categoryIconView.tintColor = event.category.iconTintColor

        subtitleLabel.text = DiaryEventFormatting.subtitle(for: event)
        accentBar.backgroundColor = ViewPalette.accentGreen.withAlphaComponent(accentAlpha)
        separatorView.isHidden = !showsSeparator
    }

    // MARK: - Layout

    private func setupViewProperties() {
        isUserInteractionEnabled = true
    }

    private func setupSubviews() {
        // Тап по всей строке (кроме кнопки «выполнено») открывает событие.
        addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(rowTapped)))

        MainScreenStyling.styleReminderRowAccentBar(accentBar)
        MainScreenStyling.styleReminderRowCompleteButton(completeButton)
        completeButton.addTarget(self, action: #selector(completeTapped), for: .touchUpInside)

        FormScreenStyling.styleReminderRowTitle(titleLabel)
        MainScreenStyling.styleReminderRowCategoryIcon(categoryIconView)
        FormScreenStyling.styleBodySecondary(subtitleLabel, size: 13, lines: 2)
        MainScreenStyling.styleReminderRowChevron(chevronView)
        MainScreenStyling.styleReminderRowSeparator(separatorView)

        [
            accentBar,
            completeButton,
            titleLabel,
            categoryIconView,
            subtitleLabel,
            chevronView,
            separatorView
        ]
        .forEach { addSubview($0) }
    }

    private func setupConstraints() {
        accentBar.snp.makeConstraints {
            $0.leading.equalToSuperview()
            $0.top.bottom.equalToSuperview().inset(12)
            $0.width.equalTo(4)
        }

        completeButton.snp.makeConstraints {
            $0.leading.equalTo(accentBar.snp.trailing).offset(12)
            $0.centerY.equalToSuperview()
            $0.size.equalTo(28)
        }

        chevronView.snp.makeConstraints {
            $0.trailing.equalToSuperview().offset(-16)
            $0.centerY.equalToSuperview()
            $0.size.equalTo(14)
        }

        titleLabel.snp.makeConstraints {
            $0.top.equalToSuperview().offset(14)
            $0.leading.equalTo(completeButton.snp.trailing).offset(10)
            $0.trailing.lessThanOrEqualTo(chevronView.snp.leading).offset(-8)
        }

        categoryIconView.snp.makeConstraints {
            $0.leading.equalTo(titleLabel.snp.trailing).offset(6)
            $0.centerY.equalTo(titleLabel)
            $0.trailing.lessThanOrEqualTo(chevronView.snp.leading).offset(-8)
            $0.size.equalTo(16)
        }

        subtitleLabel.snp.makeConstraints {
            $0.top.equalTo(titleLabel.snp.bottom).offset(4)
            $0.leading.equalTo(titleLabel)
            $0.trailing.equalTo(chevronView.snp.leading).offset(-8)
            $0.bottom.equalToSuperview().offset(-14)
        }

        separatorView.snp.makeConstraints {
            $0.leading.equalTo(titleLabel)
            $0.trailing.equalToSuperview()
            $0.bottom.equalToSuperview()
            $0.height.equalTo(1)
        }
    }

    // MARK: - Actions

    /// Срабатывает при тапе по строке → передаёт событие наверх → открывается вкладка «Журнал» с этим событием.
    @objc private func rowTapped() {
        onTapped?()
    }

    /// Срабатывает при тапе на ☐ слева → передаёт событие наверх → событие помечается выполненным.
    @objc private func completeTapped() {
        onCompleteTapped?()
    }
}
