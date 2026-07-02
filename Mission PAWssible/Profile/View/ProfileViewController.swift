//  ProfileViewController.swift
//  Mission PAWssible
//  Экран «Профиль»: данные владельца, настройки, уведомления, выход из аккаунта.

import UIKit

final class ProfileViewController: UIViewController {

    // MARK: - ViewModel

    let viewModel: ProfileViewModelLogic

    // MARK: - Helpers

    private let photoPickerHelper = PhotoPickerHelper()

    // MARK: - Subviews

    let tableView = UITableView(frame: .zero, style: .insetGrouped)

    var groupedFormHeader: GroupedFormTableHeader?

    let logoutButton = UIButton(type: .system)
    let logoutFooterView = UIView()

    // MARK: - Init

    init(viewModel: ProfileViewModelLogic) {
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    // MARK: - Lifecycle

    override func viewDidLoad() {
        super.viewDidLoad()
        setupViewProperties()
        setupSubviews()
        setupConstraints()
        bindViewModel()
        viewModel.viewDidLoad()
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.setNavigationBarHidden(true, animated: animated)
        viewModel.viewWillAppearRefresh()
        viewModel.checkNotificationsOnAppear()
        NotificationHistoryService.shared.syncDeliveredNotifications()
    }

    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        navigationController?.setNavigationBarHidden(false, animated: animated)
    }

    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        resizeTableHeaderIfNeeded()
        resizeTableFooterIfNeeded()
    }

    // MARK: - Bindings

    private func bindViewModel() {
        viewModel.ownerData.bind { [weak self] _ in
            self?.reloadSection(.ownerInfo)
        }

        viewModel.notificationSwitchValues.bind { [weak self] _ in
            self?.reloadSection(.notifications)
        }

        viewModel.isDarkThemeOn.bind { [weak self] _ in
            self?.reloadSection(.appTheme)
        }
    }

    private func reloadSection(_ section: ProfileSections) {
        guard isViewLoaded, tableView.window != nil else { return }

        let sectionIndex = section.rawValue
        guard sectionIndex < tableView.numberOfSections else {
            tableView.reloadData()
            return
        }

        let rowCount = section.rowCount
        guard rowCount > 0,
              tableView.numberOfRows(inSection: sectionIndex) == rowCount else {
            tableView.reloadData()
            return
        }

        let indexPaths = (0..<rowCount).map { IndexPath(row: $0, section: sectionIndex) }
        tableView.reloadRows(at: indexPaths, with: .none)
    }

    // MARK: - Actions

    @objc func logoutTapped() {
//        CrashlyticsService.triggerTestCrash()
        showConfirmationAlert(
            titleKey: "logout_alert_tittle",
            messageKey: "logout_alert_subtittle",
            confirmTitleKey: "yes_logout"
        ) { [weak self] in
            self?.viewModel.logout()
        }
    }

    func handleNotificationToggle(item: ProfileNotification, isOn: Bool) {
        viewModel.setNotification(
            item,
            isOn: isOn
        ) { [weak self] granted in
            guard let self else { return }
            if item == .news, isOn, !granted {
                self.showOpenSettingsAlert(
                    titleKey: "notification_permission_denied_title",
                    messageKey: "notification_permission_denied_message"
                )
            }
        }
    }

    // MARK: - Avatar

    func uploadAvatarTapped() {
        photoPickerHelper.presentPhotoSourcePicker(from: self) { [weak self] image in
            self?.viewModel.saveAvatar(image)
        }
    }
}
