//  UIViewController+AuthKeyboard.swift
//  Mission PAWssible
//  Скрытие клавиатуры и прокрутка формы на экранах входа.

import UIKit

extension UIViewController {

    func setupAuthKeyboardHandling(
        scrollView: UIScrollView,
        observers: inout [NSObjectProtocol]
    ) {
        let showObserver = NotificationCenter.default.addObserver(
            forName: UIResponder.keyboardWillShowNotification,
            object: nil,
            queue: .main
        ) { [weak self, weak scrollView] notification in
            guard let self, let scrollView else { return }
            self.handleAuthKeyboard(notification: notification, isShowing: true, scrollView: scrollView)
        }

        let hideObserver = NotificationCenter.default.addObserver(
            forName: UIResponder.keyboardWillHideNotification,
            object: nil,
            queue: .main
        ) { [weak self, weak scrollView] notification in
            guard let self, let scrollView else { return }
            self.handleAuthKeyboard(notification: notification, isShowing: false, scrollView: scrollView)
        }

        observers = [showObserver, hideObserver]
    }

    func setupAuthDismissKeyboardGesture(on scrollView: UIScrollView) {
        let tap = UITapGestureRecognizer(target: self, action: #selector(authDismissKeyboard))
        tap.cancelsTouchesInView = false
        scrollView.addGestureRecognizer(tap)
    }

    func scrollAuthFieldToVisible(_ target: UIView, in scrollView: UIScrollView, animated: Bool = true) {
        let targetFrame = target.convert(target.bounds, to: scrollView)
        scrollView.scrollRectToVisible(targetFrame.insetBy(dx: 0, dy: -24), animated: animated)
    }

    @objc func authDismissKeyboard() {
        view.endEditing(true)
    }

    private func handleAuthKeyboard(
        notification: Notification,
        isShowing: Bool,
        scrollView: UIScrollView
    ) {
        guard
            let userInfo = notification.userInfo,
            let keyboardFrame = userInfo[UIResponder.keyboardFrameEndUserInfoKey] as? CGRect
        else { return }

        let keyboardHeight = isShowing
            ? keyboardFrame.height - view.safeAreaInsets.bottom
            : 0

        scrollView.contentInset.bottom = keyboardHeight
        scrollView.verticalScrollIndicatorInsets.bottom = keyboardHeight
    }
}
