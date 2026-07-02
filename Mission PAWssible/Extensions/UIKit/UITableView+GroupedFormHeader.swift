//  UITableView+GroupedFormHeader.swift
//  Mission PAWssible

import UIKit
import SnapKit

struct GroupedFormTableHeader {
    let view: UIView
    let titleLabel: UILabel
    let subtitleLabel: UILabel
}

extension UITableView {

    static func makeGroupedFormHeader(title: String, subtitle: String) -> GroupedFormTableHeader {
        let headerView = UIView()
        let titleLabel = UILabel()
        let subtitleLabel = UILabel()

        titleLabel.text = title
        FormScreenStyling.styleScreenTitle(titleLabel)
        subtitleLabel.text = subtitle
        FormScreenStyling.styleScreenSubtitle(subtitleLabel)

        [titleLabel, subtitleLabel].forEach { headerView.addSubview($0) }

        titleLabel.snp.makeConstraints {
            $0.top.equalToSuperview().offset(8)
            $0.leading.trailing.equalToSuperview().inset(20)
        }

        subtitleLabel.snp.makeConstraints {
            $0.top.equalTo(titleLabel.snp.bottom).offset(8)
            $0.leading.trailing.equalToSuperview().inset(20)
            $0.bottom.equalToSuperview().offset(-16)
        }

        return GroupedFormTableHeader(
            view: headerView,
            titleLabel: titleLabel,
            subtitleLabel: subtitleLabel
        )
    }

    func resizeGroupedFormHeaderIfNeeded(_ header: GroupedFormTableHeader?) {
        guard let headerView = header?.view else { return }
        resizeHeaderViewIfNeeded(headerView)
    }
}
