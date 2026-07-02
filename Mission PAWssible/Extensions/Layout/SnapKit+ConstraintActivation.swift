//  SnapKit+ConstraintActivation.swift
//  Mission PAWssible
//  Вспомогательные SnapKit-утилиты и layout карточек действий на главном.

import UIKit
import SnapKit

extension Array where Element == Constraint {

    /// Включает или выключает группу constraints одним вызовом.
    func setActive(_ isActive: Bool) {
        forEach { $0.isActive = isActive }
    }
}

enum MainScreenLayout {

    /// Внутренний layout карточки: иконка → заголовок → подзаголовок → кнопка.
    static func layoutActionCard(
        icon: UIImageView,
        iconSize: CGSize,
        title: UILabel,
        subtitle: UILabel,
        button: UIButton,
        buttonHorizontalInset: CGFloat,
        buttonHeight: CGFloat
    ) {
        icon.snp.makeConstraints {
            $0.top.equalToSuperview().offset(20)
            $0.centerX.equalToSuperview()
            $0.size.equalTo(iconSize)
        }
        title.snp.makeConstraints {
            $0.top.equalTo(icon.snp.bottom).offset(20)
            $0.leading.trailing.equalToSuperview().inset(16)
        }
        subtitle.snp.makeConstraints {
            $0.top.equalTo(title.snp.bottom).offset(10)
            $0.leading.trailing.equalToSuperview().inset(16)
        }
        button.snp.makeConstraints {
            $0.top.equalTo(subtitle.snp.bottom).offset(20)
            $0.leading.trailing.equalToSuperview().inset(buttonHorizontalInset)
            $0.height.equalTo(buttonHeight)
            $0.bottom.equalToSuperview().offset(-20)
        }
    }
}
