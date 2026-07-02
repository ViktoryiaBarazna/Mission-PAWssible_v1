//  PlaceAnnotation.swift
//  Mission PAWssible
//  Модель точки на карте (клиника).

import Foundation
import MapKit

final class PlaceAnnotation: NSObject, MKAnnotation {
    let coordinate: CLLocationCoordinate2D
    let title: String?
    let subtitle: String?
    let category: PlaceAnnotationCategory

    init(
        coordinate: CLLocationCoordinate2D,
        title: String,
        subtitle: String,
        category: PlaceAnnotationCategory
    ) {
        self.coordinate = coordinate
        self.title = title
        self.subtitle = subtitle
        self.category = category
    }
}
