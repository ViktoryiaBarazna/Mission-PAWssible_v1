//  OnboardingContent.swift
//  Mission PAWssible
//  Контент всех шагов онбординга.

enum OnboardingContent {

    // MARK: - Content
    static let onboardingSteps: [OnboardingStep] = [
        OnboardingStep(
            title: "onboarding_first_title".localized,
            description: "onboarding_first_subtitle".localized,
            imageAssetName: "onboarding_welcome",
            pageIndex: 0,
            totalPages: 3
        ),
        OnboardingStep(
            title: "onboarding_second_title".localized,
            description: "onboarding_second_subtitle".localized,
            imageAssetName: "onboarding_journal",
            pageIndex: 1,
            totalPages: 3
        ),
        OnboardingStep(
            title: "onboarding_third_title".localized,
            description: "onboarding_third_subtitle".localized,
            imageAssetName: "onboarding_care",
            pageIndex: 2,
            totalPages: 3
        )
    ]
}
