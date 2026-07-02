//  ProfileViewController+Layout.swift
//  Mission PAWssible
//  Настройка layout экрана профиля: header/footer таблицы, constraints.

import UIKit
import SnapKit

extension ProfileViewController {

    // MARK: - Layout

    func setupViewProperties() {
        view.backgroundColor = .systemGroupedBackground
    }

    func setupSubviews() {
        let header = UITableView.makeGroupedFormHeader(
            title: "profile_title".localized,
            subtitle: "profile_subtitle".localized
        )
        self.groupedFormHeader = header

        ProfileStyling.styleLogoutButton(logoutButton, title: "logout_button".localized)
        logoutButton.addTarget(self, action: #selector(logoutTapped), for: .touchUpInside)

        ProfileStyling.configureProfileTable(tableView, dataSource: self)
        tableView.tableHeaderView = header.view
        tableView.tableFooterView = logoutFooterView

        view.addSubview(tableView)
        logoutFooterView.addSubview(logoutButton)
    }

    func setupConstraints() {
        logoutButton.snp.makeConstraints {
            $0.top.equalToSuperview().offset(24)
            $0.centerX.equalToSuperview()
            $0.width.equalTo(232)
            $0.height.equalTo(40)
            $0.bottom.equalToSuperview().offset(-16)
        }

        tableView.snp.makeConstraints {
            $0.edges.equalTo(view.safeAreaLayoutGuide)
        }
    }

    func resizeTableHeaderIfNeeded() {
        tableView.resizeGroupedFormHeaderIfNeeded(groupedFormHeader)
    }

    func resizeTableFooterIfNeeded() {
        tableView.resizeFooterViewIfNeeded()
    }
}
