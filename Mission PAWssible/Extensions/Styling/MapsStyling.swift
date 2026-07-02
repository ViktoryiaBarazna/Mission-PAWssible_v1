//  MapsStyling.swift
//  Mission PAWssible
//  Стили экрана карт.

import UIKit

enum MapsStyling {

    static func styleControlPanel(_ view: UIView) {
        view.backgroundColor = .systemBackground
        view.layer.cornerRadius = 18
        view.layer.masksToBounds = false
        view.layer.shadowColor = UIColor.black.cgColor
        view.layer.shadowOpacity = 0.1
        view.layer.shadowOffset = CGSize(width: 0, height: -2)
        view.layer.shadowRadius = 8
    }

    static func styleZoomButton(_ button: UIButton, title: String, color: UIColor) {
        button.setTitle(title, for: .normal)
        button.backgroundColor = color
        button.setTitleColor(.white, for: .normal)
        button.layer.cornerRadius = 8
        button.titleLabel?.font = .systemFont(ofSize: 14, weight: .medium)
    }
}
