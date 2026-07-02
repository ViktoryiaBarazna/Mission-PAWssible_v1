//  UpcomingRemindersView.swift
//  Mission PAWssible
//  Блок «Ближайшие напоминания» на главном экране: заголовок и список событий журнала (контейнер)

import UIKit
import SnapKit

final class UpcomingRemindersView: UIView {

    // MARK: - Callbacks
    var onHeaderTapped: (() -> Void)?
    var onReminderTapped: ((DiaryEvent) -> Void)?
    var onReminderCompleteTapped: ((DiaryEvent) -> Void)?

    // MARK: - Subviews
    private let headerStack = UIStackView()
    private let headerIconView = UIImageView()
    private let headerTitleLabel = UILabel()
    private let rowsStack = UIStackView()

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
    func configure(with events: [DiaryEvent]) {
        rowsStack.arrangedSubviews.forEach { view in
            rowsStack.removeArrangedSubview(view)
            view.removeFromSuperview()
        }

        for (index, event) in events.enumerated() {
            let row = ReminderRowView()
            let accentAlpha: CGFloat = index == 0 ? 1 : 0.45
            row.configure(
                with: event,
                accentAlpha: accentAlpha,
                showsSeparator: index < events.count - 1
            )
            row.onTapped = { [weak self] in
                self?.onReminderTapped?(event)
            }
            row.onCompleteTapped = { [weak self] in
                self?.onReminderCompleteTapped?(event)
            }
            rowsStack.addArrangedSubview(row)
        }
    }

    // MARK: - Layout

    private func setupViewProperties() {
        MainScreenStyling.styleUpcomingRemindersCard(self)
    }

    private func setupSubviews() {
        headerStack.axis = .horizontal
        headerStack.spacing = 8
        headerStack.alignment = .center
        headerStack.isUserInteractionEnabled = true
        headerStack.addGestureRecognizer(
            UITapGestureRecognizer(target: self, action: #selector(headerTapped))
        )

        MainScreenStyling.styleUpcomingRemindersHeaderIcon(headerIconView)
        headerTitleLabel.text = "main_upcoming_reminders_title".localized
        FormScreenStyling.styleLargeSectionTitle(headerTitleLabel)

        rowsStack.axis = .vertical
        rowsStack.spacing = 0

        [headerStack, rowsStack].forEach { addSubview($0) }

        [headerIconView, headerTitleLabel].forEach { headerStack.addArrangedSubview($0) }
    }

    private func setupConstraints() {
        headerStack.snp.makeConstraints {
            $0.top.leading.trailing.equalToSuperview().inset(16)
        }

        headerIconView.snp.makeConstraints {
            $0.size.equalTo(22)
        }

        rowsStack.snp.makeConstraints {
            $0.top.equalTo(headerStack.snp.bottom).offset(12)
            $0.leading.trailing.equalToSuperview()
            $0.bottom.equalToSuperview().offset(-4)
        }
    }

    // MARK: - Actions
    @objc private func headerTapped() {
        onHeaderTapped?()
    }
}
