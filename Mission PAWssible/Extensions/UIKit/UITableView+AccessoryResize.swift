//  UITableView+AccessoryResize.swift
//  Mission PAWssible
//  Автоподбор высоты header/footer таблицы по Auto Layout.

import UIKit

extension UITableView {

    func resizeHeaderViewIfNeeded(_ headerView: UIView) {
        resizeAccessory(headerView) { self.tableHeaderView = headerView }
    }

    func resizeFooterViewIfNeeded() {
        guard let footerView = tableFooterView else { return }
        resizeAccessory(footerView) { self.tableFooterView = footerView }
    }

    private func resizeAccessory(_ accessory: UIView, assign: () -> Void) {
        let width = bounds.width
        guard width > 0 else { return }

        accessory.bounds.size.width = width
        accessory.layoutIfNeeded()

        let height = accessory.systemLayoutSizeFitting(
            CGSize(width: width, height: 0),
            withHorizontalFittingPriority: .required,
            verticalFittingPriority: .fittingSizeLevel
        ).height

        guard accessory.frame.height != height else { return }

        accessory.frame = CGRect(x: 0, y: 0, width: width, height: height)
        assign()
    }
}
