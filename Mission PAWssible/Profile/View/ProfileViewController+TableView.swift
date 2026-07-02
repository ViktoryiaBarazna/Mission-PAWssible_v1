//  ProfileViewController+TableView.swift
//  Mission PAWssible
//  UITableViewDataSource и Delegate экрана профиля.

import UIKit

extension ProfileViewController: UITableViewDataSource, UITableViewDelegate {

    func numberOfSections(in tableView: UITableView) -> Int {
        ProfileSections.allCases.count
    }

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        ProfileSections(rawValue: section)?.rowCount ?? 0
    }

    func tableView(_ tableView: UITableView, titleForHeaderInSection section: Int) -> String? {
        ProfileSections(rawValue: section)?.headerTitleKey?.localized
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let section = ProfileSections(rawValue: indexPath.section) else {
            return UITableViewCell()
        }

        switch section {
        case .ownerInfo:
            return ownerCell(
                row: indexPath.row,
                tableView: tableView,
                indexPath: indexPath
            )
        case .notifications:
            if indexPath.row < ProfileNotification.allCases.count {
                let item = ProfileNotification.allCases[indexPath.row]
                let isOn = viewModel.notificationSwitchValues.value[indexPath.row]
                return switchCell(
                    tableView: tableView,
                    indexPath: indexPath,
                    titleKey: item.titleKey,
                    subtitleKey: item.subtitleKey,
                    isOn: isOn,
                    onChange: { [weak self] isOn in
                        self?.handleNotificationToggle(
                            item: item,
                            isOn: isOn
                        )
                    }
                )
            }

            let cell = tableView.dequeueReusableCell(
                withIdentifier: ProfileNavigationTableViewCell.reuseIdentifier,
                for: indexPath
            ) as! ProfileNavigationTableViewCell
            cell.configure(
                title: "profile_notification_history_title".localized,
                subtitle: "profile_notification_history_subtitle".localized
            )
            return cell
        case .appTheme:
            return switchCell(
                tableView: tableView,
                indexPath: indexPath,
                titleKey: "profile_dark_theme_title",
                subtitleKey: "profile_dark_theme_subtitle",
                isOn: viewModel.isDarkThemeOn.value,
                onChange: { [weak self] isOn in
                    self?.viewModel.setDarkTheme(isOn: isOn)
                }
            )
        }
    }

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)

        if ProfileSections(rawValue: indexPath.section) == .notifications,
           indexPath.row == ProfileNotification.allCases.count {
            navigationController?.setNavigationBarHidden(false, animated: false)
            navigationController?.pushViewController(NotificationHistoryViewController(), animated: true)
            return
        }

        guard ProfileSections(rawValue: indexPath.section) == .ownerInfo else { return }

        let data = viewModel.ownerData.value

        switch indexPath.row {
        case 1:
            showTextFieldAlert(
                titleKey: "profile_edit_phone_title",
                text: data.phone,
                placeholderKey: "profile_row_phone"
            ) { [weak self] text in
                self?.viewModel.savePhone(text)
            }
        case 2:
            showTextFieldAlert(
                titleKey: "profile_edit_address_title",
                text: data.address,
                placeholderKey: "profile_row_address"
            ) { [weak self] text in
                self?.viewModel.saveAddress(text)
            }
        default:
            break
        }
    }

    // MARK: - Cell builders

    private func ownerCell(row: Int, tableView: UITableView, indexPath: IndexPath) -> UITableViewCell {
        let data = viewModel.ownerData.value

        if row == 0 {
            let cell = tableView.dequeueReusableCell(
                withIdentifier: ProfileOwnerInfoTableViewCell.reuseIdentifier,
                for: indexPath
            ) as! ProfileOwnerInfoTableViewCell
            let avatarImage = data.avatarImageData.flatMap { UIImage(data: $0) }
            cell.configure(
                displayName: data.displayName,
                email: data.email,
                avatarImage: avatarImage
            )
            cell.onAvatarTapped = { [weak self] in
                self?.uploadAvatarTapped()
            }
            return cell
        }

        let field: ProfileContactField = row == 1 ? .phone : (row == 2 ? .address : .email)
        let value = row == 1 ? data.phone : (row == 2 ? data.address : data.email)

        let cell = tableView.dequeueReusableCell(
            withIdentifier: ProfileContactInfoTableViewCell.reuseIdentifier,
            for: indexPath
        ) as! ProfileContactInfoTableViewCell
        cell.configure(
            field: field,
            value: value
        )
        return cell
    }

    private func switchCell(
        tableView: UITableView,
        indexPath: IndexPath,
        titleKey: String,
        subtitleKey: String,
        isOn: Bool,
        onChange: @escaping (Bool) -> Void
    ) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(
            withIdentifier: ProfileSwitchTableViewCell.reuseIdentifier,
            for: indexPath
        ) as! ProfileSwitchTableViewCell
        cell.configure(
            title: titleKey.localized,
            subtitle: subtitleKey.localized,
            isOn: isOn,
            onChange: onChange
        )
        return cell
    }
}
