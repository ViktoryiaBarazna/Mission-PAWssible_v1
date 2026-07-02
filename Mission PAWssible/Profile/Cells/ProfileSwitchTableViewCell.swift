//  ProfileSwitchTableViewCell.swift
//  Mission PAWssible
//  Ячейка профиля (уведомления, тёмная тема).

import UIKit
import SnapKit

final class ProfileSwitchTableViewCell: UITableViewCell {

    // MARK: - Subviews
    private let titleLabel = UILabel()
    private let subtitleLabel = UILabel()
    private let textStack = UIStackView()
    private let toggle = UISwitch()
    private var onChange: ((Bool) -> Void)?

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
        onChange = nil
    }

    // MARK: - Layout
    private func setupViewProperties() {
        selectionStyle = .none
    }

    private func setupSubviews() {
        ProfileStyling.styleSwitchTitleLabel(titleLabel)
        FormScreenStyling.styleCaption(subtitleLabel)

        textStack.axis = .vertical
        textStack.spacing = 4

        ProfileStyling.styleAccentSwitch(toggle)
        toggle.addTarget(self, action: #selector(toggleChanged), for: .valueChanged)

        [textStack, toggle].forEach { contentView.addSubview($0) }

        [titleLabel, subtitleLabel].forEach { textStack.addArrangedSubview($0) }
    }

    private func setupConstraints() {
        textStack.snp.makeConstraints {
            $0.leading.equalToSuperview().inset(16)
            $0.top.bottom.equalToSuperview().inset(12)
            $0.trailing.lessThanOrEqualTo(toggle.snp.leading).offset(-12)
        }

        toggle.snp.makeConstraints {
            $0.trailing.equalToSuperview().inset(16)
            $0.centerY.equalToSuperview()
        }
    }

    // MARK: - Configure
    func configure(title: String, subtitle: String, isOn: Bool, onChange: @escaping (Bool) -> Void) {
        titleLabel.text = title
        subtitleLabel.text = subtitle
        self.onChange = onChange
        toggle.setOn(isOn, animated: false)
    }

    // MARK: - Actions
    @objc private func toggleChanged() {
        onChange?(toggle.isOn)
    }
}

extension ProfileSwitchTableViewCell: MissionReusableCell {}
