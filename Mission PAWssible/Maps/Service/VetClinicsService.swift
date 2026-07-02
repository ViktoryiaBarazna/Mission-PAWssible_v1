//  VetClinicsService.swift
//  Mission PAWssible
//  Загрузка ветклиник из Firestore.

import FirebaseFirestore
import Foundation

protocol VetClinicsServiceProtocol {
    func fetchClinics(completion: @escaping ([PlaceAnnotation]) -> Void)
}

final class FirestoreVetClinicsService: VetClinicsServiceProtocol {

    private let db = Firestore.firestore()
    private let collectionName = "vetClinics"

    func fetchClinics(completion: @escaping ([PlaceAnnotation]) -> Void) {
        db.collection(collectionName).getDocuments { snapshot, error in
            Task { @MainActor in
                if let error {
                    AnalyticsService.log("maps_clinics_load_failure", parameters: [
                        "error": error.localizedDescription,
                    ])
                    completion([])
                    return
                }

                let clinics = snapshot?.documents.compactMap { document -> PlaceAnnotation? in
                    guard let record = try? document.data(as: VetClinicRecord.self) else { return nil }
                    return record.toPlaceAnnotation()
                } ?? []

                AnalyticsService.log("maps_clinics_load_success", parameters: [
                    "count": clinics.count,
                ])
                completion(clinics)
            }
        }
    }
}
