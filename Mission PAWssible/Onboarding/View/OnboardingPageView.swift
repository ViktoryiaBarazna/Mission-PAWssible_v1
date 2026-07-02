//  OnboardingPageView.swift
//  Mission PAWssible
//  Одна страница онбординга: картинка, заголовок, описание.

import UIKit
import SnapKit

final class OnboardingPageView: UIView {

    // MARK: - Subviews
    private let titleContainerView = UIView()
    private let titleLabel = UILabel()
    private let petImageView = UIImageView()
    private let descriptionLabel = UILabel()

    // MARK: - Init
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupSubviews()
        setupConstraints()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    // MARK: - Configure
    func configure(with step: OnboardingStep) {
        titleLabel.text = step.title
        descriptionLabel.text = step.description

        if let image = UIImage(named: step.imageAssetName) {
            petImageView.image = image
            petImageView.tintColor = nil
        } else {
            petImageView.image = UIImage(systemName: "pawprint.fill")
            petImageView.tintColor = ViewPalette.accentGreen.withAlphaComponent(0.35)
        }
    }

    // MARK: - Layout
    private func setupSubviews() {
        OnboardingStyling.stylePageTitleLabel(titleLabel)

        OnboardingStyling.stylePageImageView(petImageView)

        FormScreenStyling.styleSecondaryCenteredBody(descriptionLabel)

        [
            titleContainerView,
            petImageView,
            descriptionLabel
        ]
        .forEach { addSubview($0) }
        titleContainerView.addSubview(titleLabel)
    }

    private func setupConstraints() {
        titleContainerView.snp.makeConstraints {
            $0.top.equalToSuperview().offset(16)
            $0.leading.trailing.equalToSuperview().inset(20)
            $0.height.equalTo(108)
        }

        titleLabel.snp.makeConstraints {
            $0.top.leading.trailing.equalToSuperview()
        }

        petImageView.snp.makeConstraints {
            $0.top.equalTo(titleContainerView.snp.bottom).offset(20)
            $0.leading.trailing.equalToSuperview().inset(20)
            $0.height.equalTo(petImageView.snp.width)
        }

        descriptionLabel.snp.makeConstraints {
            $0.top.equalTo(petImageView.snp.bottom).offset(16)
            $0.leading.trailing.equalToSuperview().inset(20)
            $0.bottom.lessThanOrEqualToSuperview().offset(-12)
        }
    }
}
