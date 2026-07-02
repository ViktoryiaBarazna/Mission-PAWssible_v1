//  Bindable.swift
//  Mission PAWssible

import Foundation

final class Bindable<T> {

    // MARK: - Properties
    var value: T {
        didSet { notifyObservers() }
    }

    private var observers: [(T) -> Void] = []

    // MARK: - Init
    init(_ value: T) {
        self.value = value
    }

    // MARK: - Public
    func bind(_ observer: @escaping (T) -> Void) {
        observers.append(observer)
        deliverOnMain { observer(self.value) }
    }

    // MARK: - Private
    private func notifyObservers() {
        let currentValue = value
        deliverOnMain {
            self.observers.forEach { $0(currentValue) }
        }
    }

    private func deliverOnMain(_ block: @escaping () -> Void) {
        if Thread.isMainThread {
            block()
        } else {
            DispatchQueue.main.async(execute: block)
        }
    }
}
