//  ProfileOwnerInfoTableViewCell.swift
//  Mission PAWssible
//  Ячейка профиля: аватар и имя владельца.

import UIKit
import SnapKit

final class ProfileOwnerInfoTableViewCell: UITableViewCell {

    // MARK: - Subviews
    private let avatarContainer = UIView()
    private let avatarImageView = UIImageView()
    private let letterLabel = UILabel()
    private let nameLabel = UILabel()

    // MARK: - Properties
    var onAvatarTapped: (() -> Void)?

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
        onAvatarTapped = nil
    }

    // MARK: - Layout
    private func setupViewProperties() {
        selectionStyle = .none
    }

    private func setupSubviews() {
        ProfileStyling.styleOwnerAvatarContainer(avatarContainer)
        avatarContainer.isUserInteractionEnabled = true

        ProfileStyling.styleOwnerAvatarImage(avatarImageView)
        avatarImageView.isHidden = true

        ProfileStyling.styleOwnerLetterLabel(letterLabel)
        ProfileStyling.styleOwnerNameLabel(nameLabel)

        let tap = UITapGestureRecognizer(target: self, action: #selector(avatarTapped))
        avatarContainer.addGestureRecognizer(tap)

        [avatarContainer, nameLabel].forEach { contentView.addSubview($0) }

        [avatarImageView, letterLabel].forEach { avatarContainer.addSubview($0) }
    }

    private func setupConstraints() {
        avatarContainer.snp.makeConstraints {
            $0.top.bottom.equalToSuperview().inset(16)
            $0.leading.equalToSuperview().inset(16)
            $0.size.equalTo(56)
        }

        avatarImageView.snp.makeConstraints {
            $0.edges.equalToSuperview()
        }

        letterLabel.snp.makeConstraints {
            $0.edges.equalToSuperview()
        }

        nameLabel.snp.makeConstraints {
            $0.leading.equalTo(avatarContainer.snp.trailing).offset(12)
            $0.trailing.equalToSuperview().inset(16)
            $0.centerY.equalTo(avatarContainer)
        }
    }

    // MARK: - Configure
    func configure(displayName: String, email: String, avatarImage: UIImage?) {
        nameLabel.text = displayName
        let trimmedName = displayName.trimmingCharacters(in: .whitespacesAndNewlines)
        let letter = trimmedName.first.map { String($0).uppercased() }
            ?? email.first.map { String($0).uppercased() }
            ?? "?"

        if let avatarImage {
            avatarImageView.image = avatarImage
            avatarImageView.isHidden = false
            letterLabel.isHidden = true
        } else {
            avatarImageView.image = nil
            avatarImageView.isHidden = true
            letterLabel.isHidden = false
            letterLabel.text = letter
        }
    }

    // MARK: - Actions
    @objc private func avatarTapped() {
        onAvatarTapped?()
    }
}

extension ProfileOwnerInfoTableViewCell: MissionReusableCell {}
