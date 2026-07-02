//  MapsViewModel.swift
//  Mission PAWssible
//  Логика карты: аннотации клиник, фильтр, регион карты.

import Foundation
import MapKit

protocol MapsViewModelLogic: AnyObject {
    var annotations: Bindable<[PlaceAnnotation]> { get }
    var selectedMapTypeIndex: Bindable<Int> { get }
    var selectedCategoryFilterIndex: Bindable<Int> { get }

    func viewDidLoad()
    func didSelectMapType(index: Int)
    func didSelectCategoryFilter(index: Int)
}

final class MapsViewModel: MapsViewModelLogic {

    // MARK: - Output
    let annotations: Bindable<[PlaceAnnotation]>
    let selectedMapTypeIndex: Bindable<Int>
    let selectedCategoryFilterIndex: Bindable<Int>

    // MARK: - Private
    private let vetClinicsService: VetClinicsServiceProtocol
    private var allClinics: [PlaceAnnotation] = []

    // MARK: - Init
    init(vetClinicsService: VetClinicsServiceProtocol = FirestoreVetClinicsService()) {
        self.vetClinicsService = vetClinicsService
        self.annotations = Bindable([])
        self.selectedMapTypeIndex = Bindable(0)
        self.selectedCategoryFilterIndex = Bindable(0)
    }

    // MARK: - Input
    func viewDidLoad() {
        vetClinicsService.fetchClinics { [weak self] clinics in
            self?.allClinics = clinics
            self?.applyCategoryFilter()
        }
    }

    func didSelectMapType(index: Int) {
        selectedMapTypeIndex.value = index
        AnalyticsService.log("maps_map_type_change", parameters: [
            "map_type": mapTypeName(for: index),
        ])
    }

    func didSelectCategoryFilter(index: Int) {
        selectedCategoryFilterIndex.value = index
        AnalyticsService.log("maps_filter_category", parameters: [
            "filter": categoryFilterName(for: index),
        ])
        applyCategoryFilter()
    }

    // MARK: - Private
    private func mapTypeName(for index: Int) -> String {
        switch index {
        case 0: return "standard"
        case 1: return "satellite"
        default: return "hybrid"
        }
    }

    private func categoryFilterName(for index: Int) -> String {
        switch index {
        case 0: return "high"
        case 1: return "medium"
        case 2: return "low"
        default: return "all"
        }
    }

    private func applyCategoryFilter() {
        if selectedCategoryFilterIndex.value == Self.allClinicsFilterIndex {
            annotations.value = allClinics
            return
        }

        guard let category = category(for: selectedCategoryFilterIndex.value) else {
            annotations.value = []
            return
        }
        annotations.value = allClinics.filter { $0.category == category }
    }

    private static let allClinicsFilterIndex = 3

    private func category(for index: Int) -> PlaceAnnotationCategory? {
        switch index {
        case 0: return .high
        case 1: return .medium
        case 2: return .low
        default: return nil
        }
    }
}
