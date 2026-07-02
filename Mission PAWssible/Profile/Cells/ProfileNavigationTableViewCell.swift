//  ProfileNavigationTableViewCell.swift
//  Mission PAWssible
//  Ячейка-переход на связанный экран (история уведомлений).

import UIKit
import SnapKit

final class ProfileNavigationTableViewCell: UITableViewCell {

    // MARK: - Subviews

    private let titleLabel = UILabel()
    private let subtitleLabel = UILabel()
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

    func configure(title: String, subtitle: String?) {
        titleLabel.text = title
        if let subtitle, !subtitle.isEmpty {
            subtitleLabel.text = subtitle
            subtitleLabel.isHidden = false
        } else {
            subtitleLabel.isHidden = true
        }
    }

    // MARK: - Layout

    private func setupViewProperties() {
        accessoryType = .disclosureIndicator
    }

    private func setupSubviews() {
        FormScreenStyling.styleBodySemibold(titleLabel)
        FormScreenStyling.styleCaption(subtitleLabel)

        textStack.axis = .vertical
        textStack.spacing = 4

        contentView.addSubview(textStack)

        [titleLabel, subtitleLabel].forEach { textStack.addArrangedSubview($0) }
    }

    private func setupConstraints() {
        textStack.snp.makeConstraints {
            $0.top.bottom.equalToSuperview().inset(12)
            $0.leading.equalToSuperview().inset(16)
            $0.trailing.equalToSuperview().inset(8)
        }
    }
}

extension ProfileNavigationTableViewCell: MissionReusableCell {}
