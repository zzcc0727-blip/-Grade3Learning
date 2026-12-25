import Foundation
import SwiftUI

@MainActor
final class LocalStore: ObservableObject {
    @Published var wrongQuestions: [Question] = []
    @Published var records: [PracticeRecord] = []
    @Published var totalAnswered = 0
    @Published var totalCorrect = 0

    private let wrongKey = "grade3_wrong_questions_v2"
    private let recordsKey = "grade3_records_v2"
    private let answeredKey = "grade3_total_answered_v2"
    private let correctKey = "grade3_total_correct_v2"

    init() {
        let d = UserDefaults.standard
        if let data = d.data(forKey: wrongKey),
           let value = try? JSONDecoder().decode([Question].self, from: data) { wrongQuestions = value }
        if let data = d.data(forKey: recordsKey),
           let value = try? JSONDecoder().decode([PracticeRecord].self, from: data) { records = value }
        totalAnswered = d.integer(forKey: answeredKey)
        totalCorrect = d.integer(forKey: correctKey)
    }

    func saveWrong(_ question: Question) {
        if !wrongQuestions.contains(where: { $0.id == question.id }) {
            wrongQuestions.insert(question, at: 0)
            persist()
        }
    }
    func removeWrong(_ question: Question) {
        wrongQuestions.removeAll { $0.id == question.id }
        persist()
    }
    func addRecord(subject: Subject, total: Int, correct: Int) {
        records.insert(PracticeRecord(date: Date(), subject: subject, total: total, correct: correct), at: 0)
        totalAnswered += total
        totalCorrect += correct
        persist()
    }
    func clearWrong() { wrongQuestions.removeAll(); persist() }
    private func persist() {
        let e = JSONEncoder()
        if let data = try? e.encode(wrongQuestions) { UserDefaults.standard.set(data, forKey: wrongKey) }
        if let data = try? e.encode(records) { UserDefaults.standard.set(data, forKey: recordsKey) }
        UserDefaults.standard.set(totalAnswered, forKey: answeredKey)
        UserDefaults.standard.set(totalCorrect, forKey: correctKey)
    }
}
