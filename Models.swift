import Foundation
import AudioToolbox

enum Subject: String, CaseIterable, Identifiable, Codable {
    case chinese = "语文"
    case math = "数学"
    case english = "英语"
    var id: String { rawValue }
    var symbol: String {
        switch self { case .chinese: return "text.book.closed.fill"
        case .math: return "function"
        case .english: return "character.book.closed.fill" }
    }
    var subtitle: String {
        switch self {
        case .chinese: return "字词 · 古诗 · 阅读 · 句子"
        case .math: return "计算 · 测量 · 图形 · 应用"
        case .english: return "字母 · 词汇 · 句型 · 交际"
        }
    }
    var tintName: String {
        switch self { case .chinese: return "orange"; case .math: return "blue"; case .english: return "green" }
    }
}

struct Question: Identifiable, Codable, Hashable {
    var id: String
    var subject: Subject
    var unit: String
    var prompt: String
    var options: [String]
    var answer: Int
    var explanation: String
    var difficulty: String = "基础"
}

struct PracticeRecord: Codable {
    var date: Date
    var subject: Subject
    var total: Int
    var correct: Int
}


enum QuestionDifficulty: String, CaseIterable, Identifiable {
    case easy = "简单", normal = "一般", hard = "困难"
    var id: String { rawValue }
    var subtitle: String {
        switch self {
        case .easy: return "基础知识与直接计算"
        case .normal: return "常规应用与综合理解"
        case .hard: return "更大数值与综合挑战"
        }
    }
}

enum AudioFeedback {
    static var enabled: Bool { get { UserDefaults.standard.object(forKey: "audioFeedbackEnabled") as? Bool ?? true } set { UserDefaults.standard.set(newValue, forKey: "audioFeedbackEnabled") } }
    static func play(_ kind: Kind = .tap) {
        guard enabled else { return }
        let id: SystemSoundID
        switch kind { case .tap: id = 1104; case .select: id = 1105; case .correct: id = 1057; case .wrong: id = 1053; case .complete: id = 1025 }
        AudioServicesPlaySystemSound(id)
    }
    enum Kind { case tap, select, correct, wrong, complete }
}
