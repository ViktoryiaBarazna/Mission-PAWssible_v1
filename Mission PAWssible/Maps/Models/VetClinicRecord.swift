//  VetClinicRecord.swift
//  Mission PAWssible
//  Модель ветклиники для Firestore.

import CoreLocation
import Foundation

struct VetClinicRecord: Sendable {
    let id: String
    let titleKey: String
    let subtitleKey: String
    let latitude: Double
    let longitude: Double
    let category: String

    @MainActor
    func toPlaceAnnotation() -> PlaceAnnotation? {
        guard let category = PlaceAnnotationCategory(categoryKey: category) else { return nil }

        return PlaceAnnotation(
            coordinate: CLLocationCoordinate2D(latitude: latitude, longitude: longitude),
            title: titleKey.localized,
            subtitle: subtitleKey.localized,
            category: category
        )
    }
}

extension VetClinicRecord: Codable {
    enum CodingKeys: String, CodingKey {
        case id, titleKey, subtitleKey, latitude, longitude, category
    }

    nonisolated init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        id = try container.decode(String.self, forKey: .id)
        titleKey = try container.decode(String.self, forKey: .titleKey)
        subtitleKey = try container.decode(String.self, forKey: .subtitleKey)
        latitude = try container.decode(Double.self, forKey: .latitude)
        longitude = try container.decode(Double.self, forKey: .longitude)
        category = try container.decode(String.self, forKey: .category)
    }
}
