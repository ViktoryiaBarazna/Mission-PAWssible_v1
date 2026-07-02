//  AddAnotherPetControl.swift
//  Mission PAWssible
//  Кнопка «Добавить ещё одного питомца» под каруселью сохранённых карточек.

import UIKit
import SnapKit

final class AddAnotherPetControl: UIControl {

    // MARK: - Subviews
    private let circleView = UIView()
    private let plusImageView = UIImageView()
    private let titleLabel = UILabel()

    // MARK: - Init
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupSubviews()
        setupConstraints()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    // MARK: - Layout
    private func setupSubviews() {
        MainScreenStyling.styleAddAnotherPetCircle(circleView, plusImageView: plusImageView)
        titleLabel.text = "main_add_another_pet".localized
        FormScreenStyling.styleAddAnotherPetAccentTitle(titleLabel)

        [circleView, titleLabel].forEach { addSubview($0) }
        circleView.addSubview(plusImageView)
    }

    private func setupConstraints() {
        circleView.snp.makeConstraints {
            $0.top.equalToSuperview()
            $0.centerX.equalTo(titleLabel)
            $0.size.equalTo(36)
        }

        plusImageView.snp.makeConstraints {
            $0.center.equalToSuperview()
            $0.size.equalTo(14)
        }

        titleLabel.snp.makeConstraints {
            $0.top.equalTo(circleView.snp.bottom).offset(5)
            $0.leading.trailing.bottom.equalToSuperview()
        }
    }
}
