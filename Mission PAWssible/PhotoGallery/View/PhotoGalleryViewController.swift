//  PhotoGalleryViewController.swift
//  Mission PAWssible
//  Экран галереи фото: сетка снимков и избранное.

import UIKit
import SnapKit

final class PhotoGalleryViewController: UIViewController {

    // MARK: - ViewModel
    private let viewModel: PhotoGalleryViewModelLogic

    // MARK: - Routing
    private weak var router: MainRouting?

    // MARK: - Helpers
    private let galleryPhotoService = GalleryPhotoService()

    // MARK: - Subviews
    private let tableView = UITableView(frame: .zero, style: .plain)

    // MARK: - Init
    init(viewModel: PhotoGalleryViewModelLogic, router: MainRouting? = nil) {
        self.viewModel = viewModel
        self.router = router
        super.init(nibName: nil, bundle: nil)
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
        bindViewModel()
        viewModel.viewWillAppearRefresh()
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.setNavigationBarHidden(false, animated: animated)
        viewModel.viewWillAppearRefresh()
    }

    // MARK: - Bindings
    private func bindViewModel() {
        viewModel.photos.bind { [weak self] _ in
            self?.tableView.reloadData()
        }
    }

    // MARK: - Layout
    private func setupViewProperties() {
        view.backgroundColor = ViewPalette.mainThemeBackground

        switch viewModel.mode {
        case .all:
            title = "main_galery_title".localized
        case .favorites:
            title = "gallery_favorites_title".localized
        }

        if viewModel.mode == .all {
            navigationItem.rightBarButtonItem = UIBarButtonItem(
                image: UIImage(systemName: "camera"),
                style: .plain,
                target: self,
                action: #selector(addPhotoTapped)
            )
            navigationItem.rightBarButtonItem?.tintColor = ViewPalette.accentGreen
        }
    }

    private func setupSubviews() {
        PhotoGalleryStyling.configureGalleryTable(tableView, dataSource: self)
        view.addSubview(tableView)
    }

    private func setupConstraints() {
        tableView.snp.makeConstraints {
            $0.edges.equalTo(view.safeAreaLayoutGuide)
        }
    }

    // MARK: - Actions
    @objc private func addPhotoTapped() {
        galleryPhotoService.addPhoto(from: self, analyticsSource: "gallery_tab") { [weak self] in
            self?.viewModel.viewWillAppearRefresh()
        }
    }

    private func openPhoto(at index: Int) {
        guard let photo = viewModel.photo(at: index) else { return }
        galleryPhotoService.presentPhotoViewer(
            from: self,
            photo: photo,
            analyticsSource: viewModel.mode == .favorites ? "favorites" : "gallery_tab",
            photoIndex: index
        )
    }

    private func toggleFavorite(at index: Int) {
        viewModel.toggleFavorite(at: index)
    }

    private func openFavorites() {
        AnalyticsService.log("gallery_favorites_open", parameters: ["source": "header"])
        if let router {
            router.showFavoritePhotos()
        } else {
            let favorites = PhotoGalleryViewController(
                viewModel: PhotoGalleryViewModel(mode: .favorites),
                router: router
            )
            navigationController?.pushViewController(favorites, animated: true)
        }
    }
}

// MARK: - UITableViewDataSource
extension PhotoGalleryViewController: UITableViewDataSource {

    func numberOfSections(in tableView: UITableView) -> Int {
        viewModel.rowCount() > 0 ? 1 : 0
    }

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        viewModel.rowCount()
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(
            withIdentifier: PhotoGalleryRowTableViewCell.reuseIdentifier,
            for: indexPath
        ) as! PhotoGalleryRowTableViewCell

        let rowStartIndex = indexPath.row * 3
        cell.configure(
            items: viewModel.itemsForRow(at: indexPath.row),
            rowStartIndex: rowStartIndex
        )
        cell.onPhotoTapped = { [weak self] index in
            self?.openPhoto(at: index)
        }
        cell.onPhotoDoubleTapped = { [weak self] index in
            self?.toggleFavorite(at: index)
        }

        return cell
    }
}

// MARK: - UITableViewDelegate
extension PhotoGalleryViewController: UITableViewDelegate {

    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        let header = GalleryHeaderView()
        header.configure(
            count: viewModel.photos.value.count,
            mode: viewModel.mode,
            onFavoritesTapped: { [weak self] in
                self?.openFavorites()
            }
        )
        return header
    }

    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        44
    }
}
