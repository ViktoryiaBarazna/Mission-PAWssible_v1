//  ViewPalette.swift
//  Mission PAWssible
//  Общая палитра цветов приложения.

import UIKit

enum ViewPalette {

    // MARK: - Colors

    /// Основной акцент приложения — ярко-зелёный #22C55E.
    /// Кнопки «Войти», «Зарегистрироваться», иконки таббара, логотипы на auth-экранах.
    static let accentGreen = UIColor(red: 34 / 255, green: 197 / 255, blue: 94 / 255, alpha: 1)

    /// Второстепенный текст — системный `.secondaryLabel`.
    /// Light: тёмно-серый #3C3C43 (60%) · Dark: светло-серый #EBEBF5 (60%).
    /// Подзаголовки, подписи полей, пустые состояния, вторичные label.
    static let secondaryText = UIColor.secondaryLabel

    /// Фон большинства экранов.
    /// Light: светло-серый #F5F7FA · Dark: чёрный #000000.
    static let mainThemeBackground = adaptive(
        light: UIColor(red: 0.96, green: 0.97, blue: 0.98, alpha: 1),
        dark: .black
    )

    /// Фон карточек и блоков на grouped-экранах — системный `.secondarySystemGroupedBackground`.
    /// Light: белый #FFFFFF · Dark: тёмно-серый #1C1C1E.
    /// Дневник (фильтры), главная (добавить запись / фото), журнал (оверлей).
    static let groupedCardBackground = UIColor.secondarySystemGroupedBackground

    /// Фон текстовых полей на экранах входа и регистрации — `.secondarySystemGroupedBackground`.
    /// Light: белый #FFFFFF · Dark: тёмно-серый #1C1C1E.
    static let fieldBackground = UIColor.secondarySystemGroupedBackground

    /// Рамка текстовых полей — системный `.separator`.
    /// Light: светло-серый #C6C6C8 · Dark: тёмно-серый #38383A.
    static let fieldBorder = UIColor.separator

    /// Заголовки зелёных карточек на главной («Добавить питомца»), имя на карточке питомца, буква аватара в профиле.
    /// Light: тёмно-зелёный #1F6138 · Dark: мятный #8CD9A6.
    static let titleGreen = adaptive(
        light: UIColor(red: 0.12, green: 0.38, blue: 0.22, alpha: 1),
        dark: UIColor(red: 0.55, green: 0.85, blue: 0.65, alpha: 1)
    )

    /// Подзаголовки на зелёных карточках, название приложения на главной.
    /// Light: зелёно-серый #2D5A41 · Dark: приглушённый зелёный #73B88C.
    static let cardSubtitleGreen = adaptive(
        light: UIColor(red: 45 / 255, green: 90 / 255, blue: 65 / 255, alpha: 1),
        dark: UIColor(red: 0.45, green: 0.72, blue: 0.55, alpha: 1)
    )

    /// Фон большой карточки «Добавить питомца» на главной.
    /// Light: мятный #C6F1D6 · Dark: тёмно-зелёный #264733.
    static let addPetCardBackground = adaptive(
        light: UIColor(red: 198 / 255, green: 241 / 255, blue: 214 / 255, alpha: 1),
        dark: UIColor(red: 0.15, green: 0.28, blue: 0.2, alpha: 1)
    )

    /// Фон круглых иконок и бейджей: аватар питомца, категория события, «выполнено», выбранный пол.
    /// Light: светло-зелёный #B8EBC8 · Dark: тёмно-зелёный #335940.
    static let addPetIconBackground = adaptive(
        light: UIColor(red: 184 / 255, green: 235 / 255, blue: 200 / 255, alpha: 1),
        dark: UIColor(red: 0.2, green: 0.35, blue: 0.25, alpha: 1)
    )

    /// Фон белых карточек: сохранённый питомец, событие журнала, сетка месяца.
    /// Light: белый #FFFFFF · Dark: тёмно-серый #242424.
    static let savedPetCardBackground = adaptive(
        light: .white,
        dark: UIColor(white: 0.14, alpha: 1)
    )

    /// Круглая рамка и текст «Добавить ещё одного питомца» на главном экране.
    /// Light: сине-серый #596B7A · Dark: светло-серый #B8C2CC.
    static let addAnotherPetAccent = adaptive(
        light: UIColor(red: 0.35, green: 0.42, blue: 0.48, alpha: 1),
        dark: UIColor(red: 0.72, green: 0.76, blue: 0.80, alpha: 1)
    )

    /// Фон блока с правилами пароля на экране регистрации.
    /// Light: очень бледный мятный #ECFDF5 · Dark: тёмно-зелёный #1F3829.
    static let rulesBackground = adaptive(
        light: UIColor(red: 236 / 255, green: 253 / 255, blue: 245 / 255, alpha: 1),
        dark: UIColor(red: 0.12, green: 0.22, blue: 0.16, alpha: 1)
    )

    /// Фон круглой иконки в ячейке контактов профиля — системный `.systemGray3`.
    /// Light: светло-серый #C7C7CC · Dark: серый #48484A.
    static let profileContactIconBackground = UIColor.systemGray3

    /// Фон вторичных кнопок и бейджей (например, счётчик задач в журнале).
    /// Light: светло-серый #E5E5EA (`.systemGray5`) · Dark: тёмно-серый #383838.
    static let secondaryButtonBackground = adaptive(
        light: .systemGray5,
        dark: UIColor(white: 0.22, alpha: 1)
    )

    /// Текст на вторичных кнопках — системный `.secondaryLabel`.
    /// Light: тёмно-серый #3C3C43 (60%) · Dark: светло-серый #EBEBF5 (60%).
    static let secondaryButtonTitle = UIColor.secondaryLabel

    /// Неактивные иконки и подписи таббара.
    /// Light: бледно-серый #B8B8BF · Dark: серый #94949E.
    static let tabBarUnselectedGray = adaptive(
        light: UIColor(red: 0.72, green: 0.72, blue: 0.75, alpha: 1),
        dark: UIColor(red: 0.58, green: 0.58, blue: 0.62, alpha: 1)
    )

    /// Фон бейджа «Просрочено» в журнале.
    /// Light: бледно-розовый #FFEBED · Dark: тёмно-бордовый #522429.
    static let overdueBackground = adaptive(
        light: UIColor(red: 1, green: 0.92, blue: 0.93, alpha: 1),
        dark: UIColor(red: 0.32, green: 0.14, blue: 0.16, alpha: 1)
    )

    /// Рамка бейджа «Просрочено».
    /// Light: розовый #FAC7D1 · Dark: бордовый #733338.
    static let overdueBorder = adaptive(
        light: UIColor(red: 0.98, green: 0.78, blue: 0.82, alpha: 1),
        dark: UIColor(red: 0.45, green: 0.2, blue: 0.22, alpha: 1)
    )

    /// Текст и иконка статуса «Просрочено».
    /// Light: тёмно-красный #B81C2B · Dark: светло-красный #FF8C94.
    static let overdueText = adaptive(
        light: UIColor(red: 0.72, green: 0.11, blue: 0.17, alpha: 1),
        dark: UIColor(red: 1, green: 0.55, blue: 0.58, alpha: 1)
    )

    // MARK: - Private

    /// Создаёт цвет, который автоматически переключается между Light и Dark вариантами.
    private static func adaptive(light: UIColor, dark: UIColor) -> UIColor {
        UIColor { traitCollection in
            traitCollection.userInterfaceStyle == .dark ? dark : light
        }
    }
}
