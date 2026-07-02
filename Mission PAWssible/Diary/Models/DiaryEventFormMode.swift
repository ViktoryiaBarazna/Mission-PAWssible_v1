//  DiaryEventFormMode.swift
//  Mission PAWssible
//  Режим формы события: создать новое или редактировать существующее.

import Foundation

enum DiaryEventFormMode {
    case add(initialDate: Date)
    case edit(DiaryEvent)
}
