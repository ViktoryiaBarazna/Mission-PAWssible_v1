//  GalleryPhotoService.swift
//  Mission PAWssible

import UIKit

final class GalleryPhotoService {

    private let photoPickerHelper = PhotoPickerHelper()

    func addPhoto(
        from source: UIViewController,
        analyticsSource: String,
        onSaved: @escaping () -> Void
    ) {
        photoPickerHelper.presentPhotoSourcePicker(from: source) { image in
            SessionStorage.appendGalleryPhoto(image)
            AnalyticsService.log("gallery_photo_add", parameters: ["source": analyticsSource])
            onSaved()
        }
    }

    func presentPhotoViewer(
        from source: UIViewController,
        photo: UIImage,
        analyticsSource: String,
        photoIndex: Int? = nil
    ) {
        var parameters: [String: Any] = ["source": analyticsSource]
        if let photoIndex {
            parameters["photo_index"] = photoIndex
        }
        AnalyticsService.log("gallery_photo_view", parameters: parameters)
        source.present(PhotoViewerController(photo: photo), animated: true)
    }
}
