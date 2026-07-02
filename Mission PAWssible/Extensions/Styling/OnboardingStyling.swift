//  OnboardingStyling.swift
//  Mission PAWssible
//  Стили экрана онбординга.

import UIKit

enum OnboardingStyling {

    static func stylePageTitleLabel(_ label: UILabel) {
        label.font = .systemFont(ofSize: 28, weight: .bold)
        label.textColor = ViewPalette.accentGreen
        label.textAlignment = .center
        label.numberOfLines = 0
    }

    static func stylePageImageView(_ imageView: UIImageView) {
        imageView.contentMode = .scaleAspectFit
        imageView.layer.cornerRadius = 24
        imageView.clipsToBounds = true
        imageView.backgroundColor = ViewPalette.mainThemeBackground
    }

    static func stylePageControl(_ pageControl: UIPageControl) {
        pageControl.currentPageIndicatorTintColor = ViewPalette.accentGreen
        pageControl.pageIndicatorTintColor = .tertiaryLabel
    }
}
