//  GalleryPreviewView.swift
//  Mission PAWssible
//  Превью до трёх последних фото галереи на главном экране.

import UIKit
import SnapKit

final class GalleryPreviewView: UIView {

    // MARK: - Callbacks
    var onPhotoTapped: ((Int) -> Void)?

    // MARK: - Subviews
    private let stackView = UIStackView()
    private let photoViews: [UIImageView] = (0..<3).map { _ in UIImageView() }

    // MARK: - Init
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupSubviews()
        setupConstraints()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    // MARK: - Configure
    func configure(with photos: [UIImage]) {
        for index in 0..<3 {
            let imageView = photoViews[index]

            if index < photos.count {
                imageView.image = photos[index]
                imageView.contentMode = .scaleAspectFill
            } else {
                imageView.image = nil
                imageView.contentMode = .center
                imageView.backgroundColor = ViewPalette.secondaryButtonBackground
            }
        }
    }

    // MARK: - Layout
    private func setupSubviews() {
        stackView.axis = .horizontal
        stackView.spacing = 10
        stackView.distribution = .fillEqually

        for (index, imageView) in photoViews.enumerated() {
            MainScreenStyling.styleGalleryPreviewPhotoSlot(imageView)
            imageView.isUserInteractionEnabled = true
            imageView.tag = index
            imageView.addGestureRecognizer(
                UITapGestureRecognizer(target: self, action: #selector(photoTapped(_:)))
            )
        }

        photoViews.forEach { stackView.addArrangedSubview($0) }

        addSubview(stackView)
    }

    private func setupConstraints() {
        stackView.snp.makeConstraints {
            $0.edges.equalToSuperview()
        }

        snp.makeConstraints {
            $0.height.equalTo(snp.width).dividedBy(3).offset(-7)
        }
    }

    // MARK: - Actions
    @objc private func photoTapped(_ gesture: UITapGestureRecognizer) {
        guard let index = gesture.view?.tag else { return }
        onPhotoTapped?(index)
    }
}
