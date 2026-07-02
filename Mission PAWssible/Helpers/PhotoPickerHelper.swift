//  PhotoPickerHelper.swift
//  Mission PAWssible
//  Выбор фото из камеры или галереи устройства.

import UIKit
import Photos
import AVFoundation

final class PhotoPickerHelper: NSObject {

    // MARK: - Properties
    private weak var presenter: UIViewController?
    private var onImagePicked: ((UIImage) -> Void)?

    // MARK: - Public
    func presentPhotoSourcePicker(
        from presenter: UIViewController,
        onImagePicked: @escaping (UIImage) -> Void
    ) {
        self.presenter = presenter
        self.onImagePicked = onImagePicked

        presenter.showPhotoSourceAlert { [weak self] in
            self?.checkCameraPermission { granted in
                if granted {
                    self?.openImagePicker(source: .camera)
                }
            }
        } onGallery: { [weak self] in
            self?.checkPhotoLibraryPermission { granted in
                if granted {
                    self?.openImagePicker(source: .photoLibrary)
                }
            }
        }
    }

    // MARK: - Private
    private func openImagePicker(source: UIImagePickerController.SourceType) {
        guard let presenter else { return }

        let imagePicker = UIImagePickerController()
        imagePicker.sourceType = source
        imagePicker.delegate = self
        imagePicker.allowsEditing = true

        presenter.present(imagePicker, animated: true)
    }

    private func checkCameraPermission(completion: @escaping (Bool) -> Void) {
        let cameraStatus = AVCaptureDevice.authorizationStatus(for: .video)

        switch cameraStatus {
        case .authorized:
            completion(true)
        case .notDetermined:
            AVCaptureDevice.requestAccess(for: .video) { granted in
                DispatchQueue.main.async {
                    completion(granted)
                }
            }
        case .denied, .restricted:
            showPermissionDeniedAlert(sourceNameKey: "profile_avatar_camera")
            completion(false)
        default:
            completion(false)
        }
    }

    private func checkPhotoLibraryPermission(completion: @escaping (Bool) -> Void) {
        let photoStatus = PHPhotoLibrary.authorizationStatus()

        switch photoStatus {
        case .authorized, .limited:
            completion(true)
        case .notDetermined:
            PHPhotoLibrary.requestAuthorization { status in
                DispatchQueue.main.async {
                    completion(status == .authorized || status == .limited)
                }
            }
        case .denied, .restricted:
            showPermissionDeniedAlert(sourceNameKey: "profile_avatar_gallery")
            completion(false)
        default:
            completion(false)
        }
    }

    private func showPermissionDeniedAlert(sourceNameKey: String) {
        presenter?.showAvatarPermissionDeniedAlert(sourceNameKey: sourceNameKey)
    }
}

// MARK: - UIImagePickerControllerDelegate
extension PhotoPickerHelper: UIImagePickerControllerDelegate, UINavigationControllerDelegate {

    func imagePickerController(
        _ picker: UIImagePickerController,
        didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey: Any]
    ) {
        if let image = info[.editedImage] as? UIImage ?? info[.originalImage] as? UIImage {
            onImagePicked?(image)
        }
        picker.dismiss(animated: true)
    }
}
