//  EventCardView.swift
//  Mission PAWssible
//  Карточка одного события в списке журнала.

import UIKit
import SnapKit

final class EventCardView: UIView {

    // MARK: - Subviews
    private let iconContainer = UIView()
    private let iconImageView = UIImageView()
    private let titleLabel = UILabel()
    private let subtitleLabel = UILabel()
    private let statusBadgeView = UIView()
    private let statusStack = UIStackView()
    private let statusIconView = UIImageView()
    private let statusLabel = UILabel()
    private let chevronView = UIImageView()
    private var currentStatusStyle: StatusStyle?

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
    func configure(with event: DiaryEvent) {
        let config = UIImage.SymbolConfiguration(pointSize: 18, weight: .medium)
        iconImageView.image = UIImage(systemName: event.category.iconSystemName, withConfiguration: config)
        iconImageView.tintColor = event.category.iconTintColor
        iconContainer.backgroundColor = event.category.iconBackgroundColor

        if event.isCompleted {
            let attributes: [NSAttributedString.Key: Any] = [
                .strikethroughStyle: NSUnderlineStyle.single.rawValue,
                .foregroundColor: ViewPalette.secondaryText
            ]
            titleLabel.attributedText = NSAttributedString(string: event.title, attributes: attributes)
            applyStatus(.completed)
        } else if event.isOverdue {
            titleLabel.attributedText = NSAttributedString(
                string: event.title,
                attributes: [.foregroundColor: UIColor.label]
            )
            applyStatus(.overdue)
        } else {
            titleLabel.attributedText = NSAttributedString(
                string: event.title,
                attributes: [.foregroundColor: UIColor.label]
            )
            applyStatus(.planned)
        }

        subtitleLabel.text = DiaryEventFormatting.subtitle(for: event)
    }

    // MARK: - Layout

    private func setupViewProperties() {
        DiaryStyling.styleEventCardContainer(self)
    }

    private func setupSubviews() {
        DiaryStyling.styleEventCardIconContainer(iconContainer)
        iconImageView.contentMode = .scaleAspectFit

        FormScreenStyling.styleBodySemibold(titleLabel, lines: 1)
        FormScreenStyling.styleCaption(subtitleLabel, lines: 1)

        DiaryStyling.styleEventCardStatusBadge(statusBadgeView)
        DiaryStyling.styleEventCardStatusStack(statusStack)
        DiaryStyling.styleEventCardStatusLabel(statusLabel)
        DiaryStyling.styleEventCardStatusIcon(statusIconView)

        DiaryStyling.styleEventCardChevron(chevronView)

        registerForTraitChanges([UITraitUserInterfaceStyle.self]) { (self: EventCardView, _) in
            if let style = self.currentStatusStyle {
                self.applyStatus(style)
            }
        }

        [statusIconView, statusLabel].forEach { statusStack.addArrangedSubview($0) }

        [
            iconContainer,
            titleLabel,
            subtitleLabel,
            statusBadgeView,
            chevronView
        ]
        .forEach { addSubview($0) }
        iconContainer.addSubview(iconImageView)
        statusBadgeView.addSubview(statusStack)
    }

    private func setupConstraints() {
        iconContainer.snp.makeConstraints {
            $0.leading.equalToSuperview().inset(14)
            $0.centerY.equalToSuperview()
            $0.size.equalTo(44)
        }

        iconImageView.snp.makeConstraints {
            $0.center.equalToSuperview()
            $0.size.equalTo(22)
        }

        chevronView.snp.makeConstraints {
            $0.trailing.equalToSuperview().inset(14)
            $0.centerY.equalToSuperview()
            $0.size.equalTo(14)
        }

        statusBadgeView.snp.makeConstraints {
            $0.trailing.equalTo(chevronView.snp.leading).offset(-10)
            $0.centerY.equalToSuperview()
            $0.height.equalTo(24)
        }

        statusStack.snp.makeConstraints {
            $0.edges.equalToSuperview()
        }

        statusIconView.snp.makeConstraints {
            $0.size.equalTo(14)
        }

        titleLabel.snp.makeConstraints {
            $0.top.equalToSuperview().inset(14)
            $0.leading.equalTo(iconContainer.snp.trailing).offset(12)
            $0.trailing.lessThanOrEqualTo(statusBadgeView.snp.leading).offset(-8)
        }

        subtitleLabel.snp.makeConstraints {
            $0.top.equalTo(titleLabel.snp.bottom).offset(4)
            $0.leading.equalTo(titleLabel)
            $0.trailing.lessThanOrEqualTo(statusBadgeView.snp.leading).offset(-8)
            $0.bottom.equalToSuperview().inset(14)
        }
    }

    private enum StatusStyle {
        case planned
        case overdue
        case completed
    }

    private func applyStatus(_ style: StatusStyle) {
        currentStatusStyle = style
        statusBadgeView.layer.borderWidth = 0
        statusIconView.isHidden = true

        switch style {
        case .planned:
            statusLabel.text = "diary_status_planned".localized
            statusLabel.textColor = ViewPalette.secondaryText
            statusBadgeView.backgroundColor = ViewPalette.secondaryButtonBackground
            statusBadgeView.layer.borderWidth = 1
            statusBadgeView.layer.setDynamicBorderColor(
                ViewPalette.fieldBorder,
                width: 1,
                traitCollection: traitCollection
            )
            let iconConfig = UIImage.SymbolConfiguration(pointSize: 12, weight: .medium)
            statusIconView.image = UIImage(systemName: "clock", withConfiguration: iconConfig)
            statusIconView.tintColor = ViewPalette.secondaryText
            statusIconView.isHidden = false

        case .overdue:
            statusLabel.text = "diary_status_overdue".localized
            statusLabel.textColor = ViewPalette.overdueText
            statusBadgeView.backgroundColor = ViewPalette.overdueBackground
            statusBadgeView.layer.borderWidth = 1
            statusBadgeView.layer.setDynamicBorderColor(
                ViewPalette.overdueBorder,
                width: 1,
                traitCollection: traitCollection
            )
            let iconConfig = UIImage.SymbolConfiguration(pointSize: 12, weight: .medium)
            statusIconView.image = UIImage(systemName: "exclamationmark.circle.fill", withConfiguration: iconConfig)
            statusIconView.tintColor = ViewPalette.overdueText
            statusIconView.isHidden = false

        case .completed:
            statusLabel.text = "diary_status_completed".localized
            statusLabel.textColor = ViewPalette.accentGreen
            statusBadgeView.backgroundColor = ViewPalette.addPetIconBackground
            statusBadgeView.layer.borderWidth = 1
            statusBadgeView.layer.setDynamicBorderColor(
                ViewPalette.fieldBorder,
                width: 1,
                traitCollection: traitCollection
            )
            let iconConfig = UIImage.SymbolConfiguration(pointSize: 12, weight: .medium)
            statusIconView.image = UIImage(systemName: "checkmark.circle.fill", withConfiguration: iconConfig)
            statusIconView.tintColor = ViewPalette.accentGreen
            statusIconView.isHidden = false
        }
    }
}
