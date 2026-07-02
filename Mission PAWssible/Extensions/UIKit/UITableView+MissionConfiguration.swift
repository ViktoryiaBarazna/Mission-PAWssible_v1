//  UITableView+MissionConfiguration.swift
//  Mission PAWssible
//  Общие хелперы настройки UITableView для экранов приложения.

import UIKit

protocol MissionReusableCell: UITableViewCell {
    static var reuseIdentifier: String { get }
}

extension MissionReusableCell {
    static var reuseIdentifier: String { String(describing: Self.self) }
}

extension UITableView {

    func configureWithViewController(
        _ viewController: UITableViewDataSource & UITableViewDelegate,
        estimatedRowHeight: CGFloat? = nil
    ) {
        dataSource = viewController
        delegate = viewController
        if let estimatedRowHeight {
            rowHeight = UITableView.automaticDimension
            self.estimatedRowHeight = estimatedRowHeight
        }
    }

    func configureAsPlainList(isScrollEnabled: Bool = true) {
        backgroundColor = .clear
        separatorStyle = .none
        self.isScrollEnabled = isScrollEnabled
    }

    func registerCells(_ types: any MissionReusableCell.Type...) {
        types.forEach { type in
            register(type, forCellReuseIdentifier: type.reuseIdentifier)
        }
    }
}
