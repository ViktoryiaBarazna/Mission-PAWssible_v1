//  NotificationHistoryTableViewCell.swift
//  Mission PAWssible
//  Ячейка одной записи в истории уведомлений.

import UIKit
import SnapKit

final class NotificationHistoryTableViewCell: UITableViewCell {

    // MARK: - Subviews

    private let titleLabel = UILabel()
    private let bodyLabel = UILabel()
    private let dateLabel = UILabel()
    private let textStack = UIStackView()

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

    // MARK: - Configure

    func configure(with record: AppNotificationRecord) {
        titleLabel.text = record.title
        bodyLabel.text = record.body
        dateLabel.text = Self.formattedDate(record.receivedAt)
    }

    // MARK: - Layout

    private func setupViewProperties() {
        selectionStyle = .none
    }

    private func setupSubviews() {
        FormScreenStyling.styleBodySemibold(titleLabel)
        FormScreenStyling.styleBodySecondary(bodyLabel)
        FormScreenStyling.styleCaption(dateLabel)

        textStack.axis = .vertical
        textStack.spacing = 6

        contentView.addSubview(textStack)

        textStack.addArrangedSubview(titleLabel)
        textStack.addArrangedSubview(bodyLabel)
        textStack.addArrangedSubview(dateLabel)
    }

    private func setupConstraints() {
        textStack.snp.makeConstraints {
            $0.top.bottom.equalToSuperview().inset(12)
            $0.leading.trailing.equalToSuperview().inset(16)
        }
    }

    // MARK: - Formatting

    private static func formattedDate(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.locale = Locale.current
        formatter.dateStyle = .medium
        formatter.timeStyle = .short
        return formatter.string(from: date)
    }
}

extension NotificationHistoryTableViewCell: MissionReusableCell {}
