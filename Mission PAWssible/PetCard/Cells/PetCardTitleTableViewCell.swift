//  PetCardTitleTableViewCell.swift
//  Mission PAWssible
//  Ячейка с фото и заголовком карточки питомца.

import UIKit
import SnapKit

final class PetCardTitleTableViewCell: UITableViewCell {

    // MARK: - Subviews
    private let photoContainer = UIView()
    private let avatarImageView = UIImageView()
    private let photoTitleLabel = UILabel()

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
        backgroundColor = .clear
    }

    private func setupSubviews() {
        PetCardStyling.stylePhotoContainer(photoContainer)
        photoContainer.isUserInteractionEnabled = true

        PetCardStyling.stylePhotoImage(avatarImageView)
        avatarImageView.isHidden = true

        PetCardStyling.stylePhotoTitleLabel(photoTitleLabel, text: "pet_profile_photo_title".localized)

        let tap = UITapGestureRecognizer(target: self, action: #selector(avatarTapped))
        photoContainer.addGestureRecognizer(tap)

        contentView.addSubview(photoContainer)
        [avatarImageView, photoTitleLabel].forEach { photoContainer.addSubview($0) }
    }

    private func setupConstraints() {
        photoContainer.snp.makeConstraints {
            $0.edges.equalToSuperview()
            $0.height.equalTo(180)
        }

        avatarImageView.snp.makeConstraints {
            $0.edges.equalToSuperview()
        }

        photoTitleLabel.snp.makeConstraints {
            $0.center.equalToSuperview()
            $0.leading.trailing.equalToSuperview().inset(16)
        }
    }

    // MARK: - Configure
    func configure(avatarImage: UIImage?) {
        if let avatarImage {
            avatarImageView.image = avatarImage
            avatarImageView.isHidden = false
            photoTitleLabel.isHidden = true
        } else {
            avatarImageView.image = nil
            avatarImageView.isHidden = true
            photoTitleLabel.isHidden = false
            photoTitleLabel.text = "pet_profile_photo_title".localized
            photoTitleLabel.textColor = ViewPalette.titleGreen
            photoTitleLabel.layer.shadowOpacity = 0
        }
    }

    // MARK: - Actions
    @objc private func avatarTapped() {
        onAvatarTapped?()
    }
}

extension PetCardTitleTableViewCell: MissionReusableCell {}
