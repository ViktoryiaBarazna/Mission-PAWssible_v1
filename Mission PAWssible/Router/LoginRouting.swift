//  LoginRouting.swift
//  Mission PAWssible
//  Протокол навигации с экрана входа.

import Foundation

// MARK: - Routing
protocol LoginRouting: AnyObject {
    func showMain()
    func showRegister()
}
