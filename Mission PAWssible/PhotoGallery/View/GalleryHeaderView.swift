//  GalleryHeaderView.swift
//  Mission PAWssible
//  Заголовок секции галереи с кнопкой «Избранное».

import UIKit
import SnapKit

final class GalleryHeaderView: UIView {

    // MARK: - Subviews

    private let titleLabel = UILabel()
    private let favoritesButton = UIButton(type: .system)

    // MARK: - Properties

    private var onFavoritesTapped: (() -> Void)?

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

    func configure(count: Int, mode: PhotoGalleryMode, onFavoritesTapped: (() -> Void)?) {
        switch mode {
        case .all:
            titleLabel.text = "gallery_all_photos_title".localized(count)
            favoritesButton.isHidden = false
        case .favorites:
            titleLabel.text = "gallery_favorites_section_title".localized(count)
            favoritesButton.isHidden = true
        }
        self.onFavoritesTapped = onFavoritesTapped
    }

    // MARK: - Layout

    private func setupViewProperties() {
        backgroundColor = .clear
    }

    private func setupSubviews() {
        PhotoGalleryStyling.styleSectionTitleLabel(titleLabel)

        PhotoGalleryStyling.styleFavoritesLinkButton(favoritesButton, title: "gallery_favorites".localized)
        favoritesButton.addTarget(self, action: #selector(favoritesTapped), for: .touchUpInside)

        [titleLabel, favoritesButton].forEach { addSubview($0) }
    }

    private func setupConstraints() {
        titleLabel.snp.makeConstraints {
            $0.leading.equalToSuperview().inset(16)
            $0.centerY.equalToSuperview()
        }
        favoritesButton.snp.makeConstraints {
            $0.trailing.equalToSuperview().inset(16)
            $0.centerY.equalToSuperview()
        }
    }

    // MARK: - Actions

    @objc private func favoritesTapped() {
        onFavoritesTapped?()
    }
}
