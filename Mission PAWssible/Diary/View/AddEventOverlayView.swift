//  AddEventOverlayView.swift
//  Mission PAWssible
//  Модальная форма создания / редактирования события в журнале.

import UIKit
import SnapKit

final class AddEventOverlayView: UIView, UITextViewDelegate, UITextFieldDelegate {

    // MARK: - Callbacks
    var onSave: ((String, String, Date, DiaryEventCategory, String) -> Bool)?
    var onDismiss: (() -> Void)?

    private var keyboardObservers: [NSObjectProtocol] = []

    // MARK: - Subviews
    private let dimmingView = UIView()
    private let sheetView = UIView()
    private let headerView = UIView()
    private let scrollView = UIScrollView()
    private let contentView = UIView()
    private let closeButton = UIButton(type: .system)
    private let titleLabel = UILabel()
    private let datePicker = UIDatePicker()
    private let petTitleLabel = UILabel()
    private let petPicker = PetPickerView()
    private let categoryTitleLabel = UILabel()
    private let categoryPicker = CategoryPickerView()
    private let nameTitleLabel = UILabel()
    private let nameTextField = UITextField()
    private let detailsTitleLabel = UILabel()
    private let detailsTextView = UITextView()
    private let detailsPlaceholderLabel = UILabel()
    private let saveButton = UIButton(type: .system)
    private let cancelButton = UIButton(type: .system)

    // MARK: - Init
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupSubviews()
        setupConstraints()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    deinit {
        keyboardObservers.forEach { NotificationCenter.default.removeObserver($0) }
    }

    // MARK: - Public
    func present(in parentView: UIView, mode: DiaryEventFormMode, petNames: [String]) {
        switch mode {
        case .add(let initialDate):
            titleLabel.text = "diary_add_event_title".localized
            datePicker.date = initialDate
            nameTextField.text = nil
            detailsTextView.text = nil
            detailsPlaceholderLabel.isHidden = false
            categoryPicker.selectedCategory = .vaccination
            petPicker.configure(petNames: petNames)

        case .edit(let event):
            titleLabel.text = "diary_edit_event_title".localized
            datePicker.date = event.date
            nameTextField.text = event.title
            detailsTextView.text = event.details
            detailsPlaceholderLabel.isHidden = !event.details.isEmpty
            categoryPicker.selectedCategory = event.category
            petPicker.configure(petNames: petNames)
            let trimmedPetName = event.petName.trimmingCharacters(in: .whitespacesAndNewlines)
            if !trimmedPetName.isEmpty {
                petPicker.selectedPetName = trimmedPetName
            }
        }

        let hostView = parentView
        hostView.addSubview(self)
        snp.remakeConstraints { $0.edges.equalToSuperview() }
        hostView.layoutIfNeeded()

        alpha = 0
        sheetView.transform = CGAffineTransform(translationX: 0, y: 40)
        hostView.bringSubviewToFront(self)

        UIView.animate(withDuration: 0.28) {
            self.alpha = 1
            self.sheetView.transform = .identity
        }
    }

    private func dismiss() {
        endEditing(true)
        scrollView.contentInset.bottom = 0
        scrollView.verticalScrollIndicatorInsets.bottom = 0
        UIView.animate(withDuration: 0.22, animations: {
            self.alpha = 0
            self.sheetView.transform = CGAffineTransform(translationX: 0, y: 40)
        }, completion: { _ in
            self.removeFromSuperview()
            self.onDismiss?()
        })
    }

    // MARK: - Layout

    private func setupSubviews() {
        DiaryStyling.styleOverlayDimming(dimmingView)
        dimmingView.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(dismissTapped)))

        DiaryStyling.styleOverlaySheet(sheetView)

        DiaryStyling.styleOverlayCloseButton(closeButton)
        closeButton.isExclusiveTouch = true
        closeButton.addAction(UIAction { [weak self] _ in
            self?.dismissTapped()
        }, for: .touchUpInside)

        titleLabel.text = "diary_add_event_title".localized
        FormScreenStyling.styleModalTitle(titleLabel)

        DiaryStyling.styleOverlayDatePicker(datePicker)

        petTitleLabel.text = "diary_event_pet_title".localized
        FormScreenStyling.styleFormSectionLabel(petTitleLabel)
        categoryTitleLabel.text = "diary_event_category_title".localized
        FormScreenStyling.styleFormSectionLabel(categoryTitleLabel)
        nameTitleLabel.text = "diary_event_name_title".localized
        FormScreenStyling.styleFormSectionLabel(nameTitleLabel)

        DiaryStyling.styleOverlayNameField(
            nameTextField,
            placeholder: "diary_event_name_placeholder".localized
        )
        nameTextField.delegate = self

        scrollView.keyboardDismissMode = .interactive
        setupKeyboardHandling()
        setupDismissKeyboardGesture()

        detailsTitleLabel.text = "diary_event_description_title".localized
        FormScreenStyling.styleFormSectionLabel(detailsTitleLabel)

        DiaryStyling.styleOverlayDetailsTextView(detailsTextView)
        updateDetailsTextViewBorder()
        detailsTextView.delegate = self

        DiaryStyling.styleOverlayDetailsPlaceholder(
            detailsPlaceholderLabel,
            text: "diary_event_description_placeholder".localized
        )

        saveButton.setTitle("diary_save_button".localized, for: .normal)
        ButtonStyling.stylePrimary(saveButton, cornerRadius: 14)
        saveButton.titleLabel?.font = .systemFont(ofSize: 16, weight: .medium)
        saveButton.addTarget(self, action: #selector(saveTapped), for: .touchUpInside)

        DiaryStyling.styleOverlayCancelButton(cancelButton, title: "diary_cancel_button".localized)
        cancelButton.addTarget(self, action: #selector(dismissTapped), for: .touchUpInside)

        registerForTraitChanges([UITraitUserInterfaceStyle.self]) { (self: AddEventOverlayView, _) in
            self.updateDetailsTextViewBorder()
        }

        [dimmingView, sheetView].forEach { addSubview($0) }

        [headerView, scrollView].forEach { sheetView.addSubview($0) }
        scrollView.addSubview(contentView)
        [closeButton, titleLabel].forEach { headerView.addSubview($0) }
        [
            datePicker,
            petTitleLabel,
            petPicker,
            categoryTitleLabel,
            categoryPicker,
            nameTitleLabel,
            nameTextField,
            detailsTitleLabel,
            detailsTextView,
            saveButton,
            cancelButton
        ]
        .forEach { contentView.addSubview($0) }
        detailsTextView.addSubview(detailsPlaceholderLabel)
    }

    private func setupConstraints() {
        dimmingView.snp.makeConstraints { $0.edges.equalToSuperview() }

        sheetView.snp.makeConstraints {
            $0.leading.trailing.bottom.equalToSuperview()
            $0.height.equalTo(640).priority(.high)
            $0.height.lessThanOrEqualToSuperview().multipliedBy(0.92)
        }
        headerView.snp.makeConstraints {
            $0.top.leading.trailing.equalToSuperview()
            $0.height.equalTo(56)
        }
        closeButton.snp.makeConstraints {
            $0.centerY.equalToSuperview()
            $0.trailing.equalToSuperview().inset(12)
            $0.size.equalTo(44)
        }
        titleLabel.snp.makeConstraints {
            $0.center.equalToSuperview()
            $0.leading.greaterThanOrEqualToSuperview().inset(56)
            $0.trailing.lessThanOrEqualTo(closeButton.snp.leading).offset(-8)
        }
        scrollView.snp.makeConstraints {
            $0.top.equalTo(headerView.snp.bottom)
            $0.leading.trailing.equalToSuperview()
            $0.bottom.equalTo(safeAreaLayoutGuide)
        }
        contentView.snp.makeConstraints {
            $0.edges.equalTo(scrollView.contentLayoutGuide)
            $0.width.equalTo(scrollView.frameLayoutGuide)
        }
        datePicker.snp.makeConstraints {
            $0.top.equalToSuperview().offset(4)
            $0.leading.equalToSuperview().inset(16)
        }
        petTitleLabel.snp.makeConstraints {
            $0.top.equalTo(datePicker.snp.bottom).offset(16)
            $0.leading.trailing.equalToSuperview().inset(20)
        }
        petPicker.snp.makeConstraints {
            $0.top.equalTo(petTitleLabel.snp.bottom).offset(8)
            $0.leading.trailing.equalToSuperview().inset(20)
            $0.height.equalTo(40)
        }
        categoryTitleLabel.snp.makeConstraints {
            $0.top.equalTo(petPicker.snp.bottom).offset(16)
            $0.leading.trailing.equalToSuperview().inset(20)
        }
        categoryPicker.snp.makeConstraints {
            $0.top.equalTo(categoryTitleLabel.snp.bottom).offset(8)
            $0.leading.trailing.equalToSuperview().inset(20)
            $0.height.equalTo(88)
        }
        nameTitleLabel.snp.makeConstraints {
            $0.top.equalTo(categoryPicker.snp.bottom).offset(16)
            $0.leading.trailing.equalToSuperview().inset(20)
        }
        nameTextField.snp.makeConstraints {
            $0.top.equalTo(nameTitleLabel.snp.bottom).offset(8)
            $0.leading.trailing.equalToSuperview().inset(20)
            $0.height.equalTo(44)
        }
        detailsTitleLabel.snp.makeConstraints {
            $0.top.equalTo(nameTextField.snp.bottom).offset(16)
            $0.leading.trailing.equalToSuperview().inset(20)
        }
        detailsTextView.snp.makeConstraints {
            $0.top.equalTo(detailsTitleLabel.snp.bottom).offset(8)
            $0.leading.trailing.equalToSuperview().inset(20)
            $0.height.equalTo(100)
        }
        detailsPlaceholderLabel.snp.makeConstraints {
            $0.top.equalToSuperview().inset(10)
            $0.leading.trailing.equalToSuperview().inset(12)
        }
        saveButton.snp.makeConstraints {
            $0.top.equalTo(detailsTextView.snp.bottom).offset(20)
            $0.leading.trailing.equalToSuperview().inset(32)
            $0.height.equalTo(50)
        }
        cancelButton.snp.makeConstraints {
            $0.top.equalTo(saveButton.snp.bottom).offset(8)
            $0.leading.trailing.equalToSuperview().inset(32)
            $0.height.equalTo(44)
            $0.bottom.equalToSuperview().inset(16)
        }
    }

    private func updateDetailsTextViewBorder() {
        detailsTextView.layer.setDynamicBorderColor(
            UIColor.separator,
            width: 0.5,
            traitCollection: traitCollection
        )
    }

    // MARK: - Keyboard

    private func setupKeyboardHandling() {
        let showObserver = NotificationCenter.default.addObserver(
            forName: UIResponder.keyboardWillShowNotification,
            object: nil,
            queue: .main
        ) { [weak self] notification in
            self?.handleKeyboard(notification: notification, isShowing: true)
        }

        let hideObserver = NotificationCenter.default.addObserver(
            forName: UIResponder.keyboardWillHideNotification,
            object: nil,
            queue: .main
        ) { [weak self] notification in
            self?.handleKeyboard(notification: notification, isShowing: false)
        }

        keyboardObservers = [showObserver, hideObserver]
    }

    private func setupDismissKeyboardGesture() {
        let tap = UITapGestureRecognizer(target: self, action: #selector(dismissKeyboard))
        tap.cancelsTouchesInView = false
        scrollView.addGestureRecognizer(tap)
    }

    @objc private func dismissKeyboard() {
        endEditing(true)
    }

    private func handleKeyboard(notification: Notification, isShowing: Bool) {
        guard
            let userInfo = notification.userInfo,
            let keyboardFrame = userInfo[UIResponder.keyboardFrameEndUserInfoKey] as? CGRect
        else { return }

        let keyboardHeight = isShowing
            ? keyboardFrame.height - safeAreaInsets.bottom
            : 0

        scrollView.contentInset.bottom = keyboardHeight
        scrollView.verticalScrollIndicatorInsets.bottom = keyboardHeight

        if isShowing {
            scrollFieldToVisible(saveButton)
        }
    }

    private func scrollFieldToVisible(_ target: UIView, animated: Bool = true) {
        let targetFrame = target.convert(target.bounds, to: scrollView)
        scrollView.scrollRectToVisible(targetFrame.insetBy(dx: 0, dy: -24), animated: animated)
    }

    // MARK: - UITextViewDelegate
    func textViewDidChange(_ textView: UITextView) {
        detailsPlaceholderLabel.isHidden = !textView.text.isEmpty
    }

    func textViewDidBeginEditing(_ textView: UITextView) {
        scrollFieldToVisible(saveButton)
    }

    // MARK: - UITextFieldDelegate
    func textFieldDidBeginEditing(_ textField: UITextField) {
        let target: UIView = (textField == nameTextField) ? saveButton : textField
        scrollFieldToVisible(target)
    }

    // MARK: - Actions
    @objc private func saveTapped() {
        let title = nameTextField.text ?? ""
        let details = detailsTextView.text ?? ""
        let category = categoryPicker.selectedCategory
        let petName = petPicker.selectedPetName ?? ""

        let saved = onSave?(title, details, datePicker.date, category, petName) ?? false
        if saved {
            dismiss()
        }
    }

    @objc private func dismissTapped() {
        dismiss()
    }
}
