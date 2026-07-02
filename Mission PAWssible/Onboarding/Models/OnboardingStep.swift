//  OnboardingStep.swift
//  Mission PAWssible
//  Модель одного шага онбординга.

import Foundation

/// Данные одного шага онбординга 
struct OnboardingStep: Equatable {

    // MARK: - Properties
    let title: String
    let description: String
    let imageAssetName: String
    let pageIndex: Int
    let totalPages: Int
}
