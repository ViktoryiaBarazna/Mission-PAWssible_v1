//  NotificationHistoryViewController.swift
//  Mission PAWssible
//  Экран истории полученных push-уведомлений.

import UIKit
import SnapKit

final class NotificationHistoryViewController: UIViewController {

    // MARK: - Subviews

    private let tableView = UITableView(frame: .zero, style: .insetGrouped)
    private let emptyStateLabel = UILabel()

    // MARK: - Properties

    private var records: [AppNotificationRecord] = []

    // MARK: - Lifecycle

    override func viewDidLoad() {
        super.viewDidLoad()
        setupViewProperties()
        setupSubviews()
        setupConstraints()
        reloadData()
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.setNavigationBarHidden(false, animated: animated)
        NotificationHistoryService.shared.syncDeliveredNotifications { [weak self] in
            self?.reloadData()
        }
    }

    // MARK: - Layout

    private func setupViewProperties() {
        view.backgroundColor = .systemGroupedBackground
        title = "notification_history_title".localized
    }

    private func setupSubviews() {
        emptyStateLabel.text = "notification_history_empty".localized
        FormScreenStyling.styleEmptyState(emptyStateLabel, fontSize: 15)
        emptyStateLabel.isHidden = true

        ProfileStyling.configureNotificationHistoryTable(tableView, dataSource: self)

        navigationItem.rightBarButtonItem = UIBarButtonItem(
            title: "notification_history_clear".localized,
            style: .plain,
            target: self,
            action: #selector(clearTapped)
        )
        navigationItem.rightBarButtonItem?.tintColor = ViewPalette.accentGreen

        [tableView, emptyStateLabel].forEach { view.addSubview($0) }
    }

    private func setupConstraints() {
        tableView.snp.makeConstraints {
            $0.edges.equalTo(view.safeAreaLayoutGuide)
        }
        emptyStateLabel.snp.makeConstraints {
            $0.center.equalToSuperview()
            $0.leading.trailing.equalToSuperview().inset(32)
        }
    }

    // MARK: - Actions

    private func reloadData() {
        records = NotificationHistoryService.shared.allRecords()
        emptyStateLabel.isHidden = !records.isEmpty
        tableView.isHidden = records.isEmpty
        navigationItem.rightBarButtonItem?.isEnabled = !records.isEmpty
        tableView.reloadData()
    }

    @objc private func clearTapped() {
        showConfirmationAlert(
            titleKey: "notification_history_clear_title",
            messageKey: "notification_history_clear_message",
            confirmTitleKey: "notification_history_clear_confirm"
        ) { [weak self] in
            NotificationHistoryService.shared.clearAll()
            self?.reloadData()
        }
    }
}

// MARK: - UITableViewDataSource
extension NotificationHistoryViewController: UITableViewDataSource {

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        records.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(
            withIdentifier: NotificationHistoryTableViewCell.reuseIdentifier,
            for: indexPath
        ) as! NotificationHistoryTableViewCell
        cell.configure(with: records[indexPath.row])
        return cell
    }
}

// MARK: - UITableViewDelegate
extension NotificationHistoryViewController: UITableViewDelegate {
}
