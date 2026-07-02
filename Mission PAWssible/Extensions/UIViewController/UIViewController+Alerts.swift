//  UIViewController+Alerts.swift
//  Mission PAWssible
//  Общие UIAlertController для экранов приложения.

import UIKit

extension UIViewController {

    func showErrorAlert(message: String) {
        showOKAlert(titleKey: "login_register_error_title", message: message)
    }

    func showConfirmationAlert(
        titleKey: String,
        messageKey: String,
        confirmTitleKey: String,
        confirmStyle: UIAlertAction.Style = .destructive,
        onConfirm: @escaping () -> Void
    ) {
        let alert = UIAlertController(
            title: titleKey.localized,
            message: messageKey.localized,
            preferredStyle: .alert
        )
        alert.addAction(UIAlertAction(title: "cancel".localized, style: .cancel))
        alert.addAction(UIAlertAction(title: confirmTitleKey.localized, style: confirmStyle) { _ in
            onConfirm()
        })
        present(alert, animated: true)
    }

    func showOKAlert(titleKey: String, messageKey: String) {
        showOKAlert(titleKey: titleKey, message: messageKey.localized)
    }

    func showOKAlert(titleKey: String, message: String) {
        let alert = UIAlertController(
            title: titleKey.localized,
            message: message,
            preferredStyle: .alert
        )
        alert.addAction(UIAlertAction(title: "profile_alert_ok".localized, style: .default))
        present(alert, animated: true)
    }

    func showOpenSettingsAlert(titleKey: String, messageKey: String) {
        let alert = UIAlertController(
            title: titleKey.localized,
            message: messageKey.localized,
            preferredStyle: .alert
        )
        alert.addAction(UIAlertAction(title: "cancel".localized, style: .cancel))
        alert.addAction(UIAlertAction(title: "open_settings".localized, style: .default) { _ in
            guard let url = URL(string: UIApplication.openSettingsURLString) else { return }
            UIApplication.shared.open(url)
        })
        present(alert, animated: true)
    }

    func showTextFieldAlert(
        titleKey: String,
        text: String,
        placeholderKey: String,
        onSave: @escaping (String) -> Void
    ) {
        let alert = UIAlertController(title: titleKey.localized, message: nil, preferredStyle: .alert)
        alert.addTextField {
            $0.text = text
            $0.placeholder = placeholderKey.localized
        }
        alert.addAction(UIAlertAction(title: "profile_alert_ok".localized, style: .default) { [weak alert] _ in
            onSave(alert?.textFields?.first?.text ?? "")
        })
        alert.addAction(UIAlertAction(title: "cancel".localized, style: .cancel))
        present(alert, animated: true)
    }

    func showPhotoSourceAlert(
        onCamera: @escaping () -> Void,
        onGallery: @escaping () -> Void
    ) {
        let alert = UIAlertController(
            title: "profile_avatar_source_title".localized,
            message: "profile_avatar_source_message".localized,
            preferredStyle: .alert
        )
        alert.addAction(UIAlertAction(title: "profile_avatar_camera".localized, style: .default) { _ in
            onCamera()
        })
        alert.addAction(UIAlertAction(title: "profile_avatar_gallery".localized, style: .default) { _ in
            onGallery()
        })
        alert.addAction(UIAlertAction(title: "cancel".localized, style: .destructive))
        present(alert, animated: true)
    }

    func showAvatarPermissionDeniedAlert(sourceNameKey: String) {
        showOKAlert(
            titleKey: "profile_avatar_permission_denied_title",
            message: "profile_avatar_permission_denied_message".localized(sourceNameKey.localized)
        )
    }
}
