//  PhotoGalleryRowTableViewCell.swift
//  Mission PAWssible
//  Ячейка строки из трёх фото в сетке галереи.

import UIKit
import SnapKit

final class PhotoGalleryRowTableViewCell: UITableViewCell {

    // MARK: - Callbacks
    var onPhotoTapped: ((Int) -> Void)?
    var onPhotoDoubleTapped: ((Int) -> Void)?

    // MARK: - Properties
    private var rowStartIndex = 0

    // MARK: - Subviews
    private let stackView = UIStackView()
    private let slotContainers: [UIView] = (0..<3).map { _ in UIView() }
    private let photoViews: [UIImageView] = (0..<3).map { _ in UIImageView() }
    private let favoriteBadgeViews: [UIView] = (0..<3).map { _ in UIView() }
    private let favoriteStarViews: [UIImageView] = (0..<3).map { _ in UIImageView() }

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
        onPhotoTapped = nil
        onPhotoDoubleTapped = nil
        photoViews.forEach {
            $0.image = nil
            $0.isHidden = true
        }
        favoriteBadgeViews.forEach { $0.isHidden = true }
    }

    // MARK: - Configure
    func configure(items: [GalleryGridItem], rowStartIndex: Int) {
        self.rowStartIndex = rowStartIndex

        for slot in 0..<3 {
            let imageView = photoViews[slot]
            let badgeView = favoriteBadgeViews[slot]

            guard slot < items.count else {
                imageView.isHidden = true
                badgeView.isHidden = true
                continue
            }

            let item = items[slot]
            imageView.isHidden = false
            imageView.image = item.image
            badgeView.isHidden = !item.showsFavoriteBadge
        }
    }

    // MARK: - Layout
    private func setupViewProperties() {
        selectionStyle = .none
        backgroundColor = .clear
    }

    private func setupSubviews() {
        stackView.axis = .horizontal
        stackView.spacing = 10
        stackView.distribution = .fillEqually

        for slot in 0..<3 {
            let container = slotContainers[slot]
            let imageView = photoViews[slot]
            let badgeView = favoriteBadgeViews[slot]
            let starView = favoriteStarViews[slot]

            PhotoGalleryStyling.styleGridPhotoImageView(imageView)
            imageView.isUserInteractionEnabled = true
            imageView.tag = slot

            let doubleTap = UITapGestureRecognizer(target: self, action: #selector(photoDoubleTapped(_:)))
            doubleTap.numberOfTapsRequired = 2
            imageView.addGestureRecognizer(doubleTap)

            let singleTap = UITapGestureRecognizer(target: self, action: #selector(photoTapped(_:)))
            singleTap.require(toFail: doubleTap)
            imageView.addGestureRecognizer(singleTap)

            PhotoGalleryStyling.styleFavoriteBadge(badgeView, starView: starView)
            badgeView.isHidden = true
            badgeView.addSubview(starView)
            starView.snp.makeConstraints { $0.center.equalToSuperview() }

            [imageView, badgeView].forEach { container.addSubview($0) }
            stackView.addArrangedSubview(container)
        }

        contentView.addSubview(stackView)
    }

    private func setupConstraints() {
        stackView.snp.makeConstraints {
            $0.top.bottom.equalToSuperview().inset(5)
            $0.leading.trailing.equalToSuperview().inset(16)
        }

        for slot in 0..<3 {
            let imageView = photoViews[slot]
            let badgeView = favoriteBadgeViews[slot]

            imageView.snp.makeConstraints {
                $0.edges.equalToSuperview()
                $0.height.equalTo(imageView.snp.width)
            }
            badgeView.snp.makeConstraints {
                $0.bottom.trailing.equalToSuperview().inset(6)
                $0.size.equalTo(22)
            }
        }
    }

    // MARK: - Actions
    @objc private func photoTapped(_ gesture: UITapGestureRecognizer) {
        guard let slot = gesture.view?.tag else { return }
        onPhotoTapped?(rowStartIndex + slot)
    }

    @objc private func photoDoubleTapped(_ gesture: UITapGestureRecognizer) {
        guard let slot = gesture.view?.tag else { return }
        onPhotoDoubleTapped?(rowStartIndex + slot)
    }
}

extension PhotoGalleryRowTableViewCell: MissionReusableCell {}
