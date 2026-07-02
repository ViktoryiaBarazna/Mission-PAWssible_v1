//  OnboardingRouting.swift
//  Mission PAWssible
//  Протокол навигации с онбординга.

import Foundation

// MARK: - Routing
protocol OnboardingRouting: AnyObject {
    func showLogin()
    func showRegister()
}
