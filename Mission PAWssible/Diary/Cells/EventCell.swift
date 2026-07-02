//  EventCell.swift
//  Mission PAWssible
//  Обёртка для карточки события в журнале.

import UIKit
import SnapKit

final class EventCell: UITableViewCell {

    // MARK: - Subviews

    private let cardView = EventCardView()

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

    func configure(with event: DiaryEvent) {
        cardView.configure(with: event)
    }

    // MARK: - Layout

    private func setupViewProperties() {
        selectionStyle = .none
        backgroundColor = .clear
        contentView.backgroundColor = .clear
    }

    private func setupSubviews() {
        contentView.addSubview(cardView)
    }

    private func setupConstraints() {
        cardView.snp.makeConstraints {
            $0.top.bottom.equalToSuperview().inset(6)
            $0.leading.trailing.equalToSuperview()
        }
    }
}

extension EventCell: MissionReusableCell {}
