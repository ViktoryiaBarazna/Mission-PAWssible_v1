//  MapsViewController.swift
//  Mission PAWssible
//  Экран «Карты»: карта ветклиник Минска с фильтром по рейтингу.

import UIKit
import MapKit
import SnapKit

final class MapsViewController: UIViewController {

    // MARK: - ViewModel
    private let viewModel: MapsViewModelLogic

    // MARK: - Subviews
    private let mapView = MKMapView()
    private let controlPanel = UIView()
    private let stackView = UIStackView()
    private let mapTypeSegment = UISegmentedControl(items: [
        "maps_map_type_standard".localized,
        "maps_map_type_satellite".localized,
        "maps_map_type_hybrid".localized
    ])
    private let zoomStack = UIStackView()
    private let zoomInButton = UIButton(type: .system)
    private let zoomOutButton = UIButton(type: .system)
    private let categoryFilterTitleLabel = UILabel()
    private let categoryFilterSegment = UISegmentedControl(items: [
        "maps_rating_filter_high".localized,
        "maps_rating_filter_medium".localized,
        "maps_rating_filter_low".localized,
        "maps_rating_filter_all".localized
    ])

    // MARK: - Init
    init(viewModel: MapsViewModelLogic) {
        self.viewModel = viewModel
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
        viewModel.viewDidLoad()
        centerOnMinsk()
    }

    // MARK: - Bindings
    private func bindViewModel() {
        viewModel.annotations.bind { [weak self] places in
            self?.showAnnotations(places)
        }

        viewModel.selectedMapTypeIndex.bind { [weak self] index in
            self?.applyMapType(index: index)
        }

        viewModel.selectedCategoryFilterIndex.bind { [weak self] index in
            self?.applyCategoryFilter(index: index)
        }
    }

    // MARK: - Layout

    private func setupViewProperties() {
        view.backgroundColor = ViewPalette.mainThemeBackground
    }

    private func setupSubviews() {
        mapView.showsCompass = true
        mapView.showsScale = true
        mapView.delegate = self

        MapsStyling.styleControlPanel(controlPanel)

        stackView.axis = .vertical
        stackView.spacing = 10

        mapTypeSegment.selectedSegmentIndex = 0
        mapTypeSegment.addTarget(self, action: #selector(mapTypeChanged), for: .valueChanged)

        zoomStack.axis = .horizontal
        zoomStack.spacing = 8
        zoomStack.distribution = .fillEqually

        MapsStyling.styleZoomButton(
            zoomInButton,
            title: "maps_zoom_in".localized,
            color: .systemMint
        )
        zoomInButton.addTarget(self, action: #selector(zoomIn), for: .touchUpInside)

        MapsStyling.styleZoomButton(
            zoomOutButton,
            title: "maps_zoom_out".localized,
            color: .systemOrange
        )
        zoomOutButton.addTarget(self, action: #selector(zoomOut), for: .touchUpInside)

        categoryFilterTitleLabel.text = "maps_rating_filter_title".localized
        FormScreenStyling.styleCaption(categoryFilterTitleLabel, alignment: .center)

        categoryFilterSegment.selectedSegmentIndex = 0
        categoryFilterSegment.addTarget(self, action: #selector(categoryFilterChanged), for: .valueChanged)

        [mapView, controlPanel].forEach { view.addSubview($0) }
        controlPanel.addSubview(stackView)

        stackView.addArrangedSubview(mapTypeSegment)
        stackView.addArrangedSubview(zoomStack)
        stackView.addArrangedSubview(categoryFilterTitleLabel)
        stackView.addArrangedSubview(categoryFilterSegment)

        [zoomInButton, zoomOutButton].forEach { zoomStack.addArrangedSubview($0) }

    }

    private func setupConstraints() {
        mapView.snp.makeConstraints {
            $0.edges.equalToSuperview()
        }

        controlPanel.snp.makeConstraints {
            $0.leading.trailing.equalToSuperview().inset(32)
            $0.bottom.equalTo(view.safeAreaLayoutGuide).inset(30)
        }

        stackView.snp.makeConstraints {
            $0.leading.trailing.equalToSuperview().inset(16)
            $0.top.bottom.equalToSuperview().inset(12)
        }

        mapTypeSegment.snp.makeConstraints {
            $0.height.equalTo(32)
        }

        categoryFilterSegment.snp.makeConstraints {
            $0.height.equalTo(32)
        }

        zoomInButton.snp.makeConstraints {
            $0.height.equalTo(40)
        }

        zoomOutButton.snp.makeConstraints {
            $0.height.equalTo(40)
        }
    }

    // MARK: - Helpers

    private func centerOnMinsk() {
        let minsk = CLLocationCoordinate2D(latitude: 53.9045, longitude: 27.5615)
        let region = MKCoordinateRegion(
            center: minsk,
            latitudinalMeters: 10_000,
            longitudinalMeters: 10_000
        )
        mapView.setRegion(region, animated: false)
    }

    private func showAnnotations(_ annotations: [PlaceAnnotation]) {

        let existing = mapView.annotations.filter { !($0 is MKUserLocation) }
        mapView.removeAnnotations(existing)
        mapView.addAnnotations(annotations)
    }

    // MARK: - Actions

    @objc private func mapTypeChanged() {
        viewModel.didSelectMapType(index: mapTypeSegment.selectedSegmentIndex)
    }

    @objc private func categoryFilterChanged() {
        viewModel.didSelectCategoryFilter(index: categoryFilterSegment.selectedSegmentIndex)
    }

    private func applyMapType(index: Int) {
        mapTypeSegment.selectedSegmentIndex = index
        switch index {
        case 0: mapView.mapType = .standard
        case 1: mapView.mapType = .satellite
        case 2: mapView.mapType = .hybrid
        default: break
        }
    }

    private func applyCategoryFilter(index: Int) {
        categoryFilterSegment.selectedSegmentIndex = index
    }

    @objc private func zoomIn() {
        var region = mapView.region
        region.span.latitudeDelta *= 0.5
        region.span.longitudeDelta *= 0.5
        mapView.setRegion(region, animated: true)
    }

    @objc private func zoomOut() {
        var region = mapView.region
        region.span.latitudeDelta = min(region.span.latitudeDelta * 2, 90)
        region.span.longitudeDelta = min(region.span.longitudeDelta * 2, 180)
        mapView.setRegion(region, animated: true)
    }
}

// MARK: - MKMapViewDelegate
extension MapsViewController: MKMapViewDelegate {

    func mapView(_ mapView: MKMapView, viewFor annotation: MKAnnotation) -> MKAnnotationView? {
        guard !(annotation is MKUserLocation) else { return nil }

        let id = "PlaceMarker"
        let view = mapView.dequeueReusableAnnotationView(withIdentifier: id) as? MKMarkerAnnotationView
            ?? MKMarkerAnnotationView(annotation: annotation, reuseIdentifier: id)

        view.annotation = annotation
        view.canShowCallout = true

        if let place = annotation as? PlaceAnnotation {
            view.glyphImage = nil
            view.glyphText = place.category.rawValue

            switch place.category {
            case .high:     view.markerTintColor = .systemBlue
            case .medium:   view.markerTintColor = .systemMint
            case .low:      view.markerTintColor = .systemRed
            }
        }
        return view
    }
}
