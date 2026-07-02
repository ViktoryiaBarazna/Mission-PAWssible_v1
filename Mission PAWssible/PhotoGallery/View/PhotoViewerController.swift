//  PhotoViewerController.swift
//  Mission PAWssible
//  Полноэкранный просмотр одного фото.

import UIKit
import SnapKit

final class PhotoViewerController: UIViewController {

    // MARK: - Properties
    private let photo: UIImage

    // MARK: - Subviews
    private let photoImageView = UIImageView()

    // MARK: - Init
    init(photo: UIImage) {
        self.photo = photo
        super.init(nibName: nil, bundle: nil)
        modalPresentationStyle = .fullScreen
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        setupViewProperties()
        setupSubviews()
        setupConstraints()
    }

    // MARK: - Layout
    private func setupViewProperties() {
        view.backgroundColor = .black
    }

    private func setupSubviews() {
        PhotoGalleryStyling.styleFullScreenPhoto(photoImageView, image: photo)
        photoImageView.isUserInteractionEnabled = true
        photoImageView.addGestureRecognizer(
            UITapGestureRecognizer(target: self, action: #selector(closeTapped))
        )

        view.addSubview(photoImageView)
    }

    private func setupConstraints() {
        photoImageView.snp.makeConstraints {
            $0.edges.equalTo(view.safeAreaLayoutGuide)
        }
    }

    // MARK: - Actions
    @objc private func closeTapped() {
        dismiss(animated: true)
    }
}
