import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            HomeView().tabItem { Label("首页", systemImage: "house.fill") }
            WrongBookView().tabItem { Label("错题本", systemImage: "book.closed.fill") }
            ProgressViewPage().tabItem { Label("学习记录", systemImage: "chart.bar.fill") }
        }
    }
}

struct HomeView: View {
    @EnvironmentObject private var store: LocalStore
    @State private var selectedCount = 10
    @State private var selectedDifficulty: QuestionDifficulty = .normal
    @AppStorage("audioFeedbackEnabled") private var soundEnabled = true
    private let counts = [5, 10, 20, 30, 50]

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 22) {
                    ZStack(alignment: .leading) {
                        RoundedRectangle(cornerRadius: 28).fill(
                            LinearGradient(colors: [Color(red: 0.25, green: 0.43, blue: 0.94),
                                                    Color(red: 0.48, green: 0.62, blue: 1)],
                                           startPoint: .topLeading, endPoint: .bottomTrailing))
                        VStack(alignment: .leading, spacing: 9) {
                            Text("小学三年级 · 上册").font(.subheadline.weight(.semibold)).opacity(0.9)
                            Text("每天进步一点点").font(.system(size: 29, weight: .bold))
                            Text("语文 · 数学 · 英语，随时练习与巩固").font(.subheadline).opacity(0.95)
                            HStack(spacing: 16) {
                                Label("离线可用", systemImage: "wifi.slash")
                                Label("免费使用", systemImage: "heart.fill")
                            }.font(.caption.weight(.medium)).padding(.top, 6)
                        }.foregroundStyle(.white).padding(24)
                    }.frame(height: 178)

                    VStack(alignment: .leading, spacing: 12) {
                        Text("每次练习题数").font(.headline)
                        Picker("题数", selection: $selectedCount) {
                            ForEach(counts, id: \.self) { n in Text("\(n)题").tag(n) }
                        }.pickerStyle(.segmented)
                    }

                    VStack(alignment: .leading, spacing: 10) {
                        Text("选择题目难度").font(.headline)
                        Picker("难度", selection: $selectedDifficulty) {
                            ForEach(QuestionDifficulty.allCases) { level in Text(level.rawValue).tag(level) }
                        }.pickerStyle(.segmented)
                        Text(selectedDifficulty.subtitle).font(.caption).foregroundStyle(.secondary)
                    }
                    Toggle(isOn: $soundEnabled) { Label("点击与答题音效", systemImage: "speaker.wave.2.fill") }.tint(.blue)
                    Text("选择练习科目").font(.title3.bold())
                    ForEach(Subject.allCases) { subject in
                        NavigationLink {
                            PracticeView(subject: subject, count: selectedCount, difficulty: selectedDifficulty)
                        } label: {
                            SubjectCard(subject: subject,
                                        wrongCount: store.wrongQuestions.filter { $0.subject == subject }.count)
                        }.buttonStyle(.plain)
                    }

                    HStack(spacing: 12) {
                        StatTile(title: "累计答题", value: "\(store.totalAnswered)", icon: "pencil.line")
                        StatTile(title: "累计答对", value: "\(store.totalCorrect)", icon: "checkmark.circle")
                        StatTile(title: "待订正", value: "\(store.wrongQuestions.count)", icon: "arrow.uturn.backward")
                    }
                }.padding(18)
            }
            .background(Color(.systemGroupedBackground))
            .navigationTitle("三年级同步练习")
        }
    }
}

struct SubjectCard: View {
    let subject: Subject
    let wrongCount: Int
    private var color: Color {
        switch subject { case .chinese: return .orange; case .math: return .blue; case .english: return .green }
    }
    var body: some View {
        HStack(spacing: 16) {
            Image(systemName: subject.symbol).font(.system(size: 28, weight: .semibold))
                .foregroundStyle(color).frame(width: 58, height: 58)
                .background(color.opacity(0.12), in: RoundedRectangle(cornerRadius: 17))
            VStack(alignment: .leading, spacing: 5) {
                Text(subject.rawValue).font(.title3.bold()).foregroundStyle(.primary)
                Text(subject.subtitle).font(.caption).foregroundStyle(.secondary)
                Text("错题待订正：\(wrongCount)道").font(.caption2).foregroundStyle(color)
            }
            Spacer()
            Image(systemName: "chevron.right").font(.headline).foregroundStyle(.tertiary)
        }
        .padding(16).background(.background, in: RoundedRectangle(cornerRadius: 22))
        .overlay(RoundedRectangle(cornerRadius: 22).stroke(color.opacity(0.12), lineWidth: 1))
    }
}

struct StatTile: View {
    let title: String
    let value: String
    let icon: String
    var body: some View {
        VStack(spacing: 6) {
            Image(systemName: icon).foregroundStyle(.blue)
            Text(value).font(.title3.bold()).monospacedDigit()
            Text(title).font(.caption2).foregroundStyle(.secondary)
        }.frame(maxWidth: .infinity).padding(.vertical, 13)
            .background(.background, in: RoundedRectangle(cornerRadius: 16))
    }
}

struct PracticeView: View {
    @EnvironmentObject private var store: LocalStore
    let subject: Subject
    let count: Int
    let difficulty: QuestionDifficulty
    @Environment(\.dismiss) private var dismiss
    @State private var questions: [Question] = []
    @State private var index = 0
    @State private var selected: Int? = nil
    @State private var checked = false
    @State private var correctCount = 0
    @State private var finished = false
    @State private var resultQuestions: [Question] = []
    @State private var userAnswers: [Int?] = []

    var body: some View {
        Group {
            if finished {
                resultPage
            } else if questions.isEmpty {
                ProgressView("正在准备题目…")
            } else {
                questionPage
            }
        }
        .navigationBarTitleDisplayMode(.inline)
        .navigationTitle("\(subject.rawValue)练习")
        .onAppear(perform: prepare)
    }

    private var questionPage: some View {
        VStack(spacing: 18) {
            HStack {
                Text(questions[index].unit).font(.caption.weight(.semibold)).foregroundStyle(.blue)
                Spacer()
                Text("\(index + 1) / \(questions.count)").font(.caption.monospacedDigit()).foregroundStyle(.secondary)
            }
            ProgressView(value: Double(index + 1), total: Double(questions.count)).tint(.blue)
            ScrollView {
                VStack(alignment: .leading, spacing: 18) {
                    Text(questions[index].prompt)
                        .font(.system(size: 23, weight: .bold)).fixedSize(horizontal: false, vertical: true)
                        .padding(.vertical, 10)
                    ForEach(Array(questions[index].options.enumerated()), id: \.offset) { optionIndex, option in
                        Button {
                            if !checked { selected = optionIndex; AudioFeedback.play(.select) }
                        } label: {
                            HStack(spacing: 12) {
                                Text(["A","B","C","D"][optionIndex])
                                    .font(.subheadline.bold()).foregroundStyle(selected == optionIndex ? .white : .blue)
                                    .frame(width: 32, height: 32)
                                    .background(selected == optionIndex ? Color.blue : Color.blue.opacity(0.10), in: Circle())
                                Text(option).font(.body).foregroundStyle(.primary)
                                Spacer()
                                if checked && optionIndex == questions[index].answer {
                                    Image(systemName: "checkmark.circle.fill").foregroundStyle(.green)
                                } else if checked && selected == optionIndex && optionIndex != questions[index].answer {
                                    Image(systemName: "xmark.circle.fill").foregroundStyle(.red)
                                } else if selected == optionIndex {
                                    Image(systemName: "checkmark").foregroundStyle(.blue)
                                }
                            }
                            .padding(13)
                            .background(optionBackground(optionIndex), in: RoundedRectangle(cornerRadius: 15))
                            .overlay(RoundedRectangle(cornerRadius: 15).stroke(optionBorder(optionIndex), lineWidth: 1.5))
                        }.buttonStyle(.plain)
                        .disabled(checked)
                    }
                    if checked {
                        VStack(alignment: .leading, spacing: 8) {
                            Label(selected == questions[index].answer ? "回答正确" : "再记一记", systemImage: selected == questions[index].answer ? "checkmark.circle.fill" : "lightbulb.fill")
                                .font(.headline).foregroundStyle(selected == questions[index].answer ? .green : .orange)
                            Text("正确答案：\(questions[index].options[questions[index].answer])").font(.subheadline.bold())
                            Text(questions[index].explanation).font(.subheadline).foregroundStyle(.secondary)
                        }.padding(15).frame(maxWidth: .infinity, alignment: .leading)
                            .background(Color(.secondarySystemGroupedBackground), in: RoundedRectangle(cornerRadius: 16))
                    }
                }
            }
            Button {
                AudioFeedback.play(.tap)
                if !checked { checkAnswer() }
                else { goNext() }
            } label: {
                Text(checked ? (index == questions.count - 1 ? "查看练习结果" : "下一题") : "提交答案")
                    .font(.headline).frame(maxWidth: .infinity).padding(.vertical, 15)
            }
            .buttonStyle(.borderedProminent).disabled(!checked && selected == nil)
        }.padding(18).background(Color(.systemGroupedBackground))
    }

    private var resultPage: some View {
        ScrollView {
            VStack(spacing: 18) {
                Image(systemName: correctCount == questions.count ? "star.circle.fill" : "checkmark.seal.fill")
                    .font(.system(size: 58)).foregroundStyle(.orange).padding(.top, 30)
                Text("本次练习完成").font(.title.bold())
                Text("\(correctCount * 100 / max(questions.count, 1))").font(.system(size: 54, weight: .heavy, design: .rounded)).foregroundStyle(.blue) + Text(" 分").font(.title2.bold())
                Text("答对 \(correctCount) / \(questions.count) 题").foregroundStyle(.secondary)
                VStack(alignment: .leading, spacing: 12) {
                    Text("答题回顾").font(.headline)
                    ForEach(Array(resultQuestions.enumerated()), id: \.element.id) { i, q in
                        let ok = userAnswers[i] == q.answer
                        VStack(alignment: .leading, spacing: 6) {
                            HStack {
                                Text("\(i + 1). \(q.prompt)").font(.subheadline.weight(.semibold))
                                Spacer()
                                Image(systemName: ok ? "checkmark.circle.fill" : "xmark.circle.fill")
                                    .foregroundStyle(ok ? .green : .red)
                            }
                            Text("正确答案：\(q.options[q.answer])").font(.caption).foregroundStyle(.secondary)
                            if !ok { Text(q.explanation).font(.caption).foregroundStyle(.secondary) }
                        }.padding(12).background(.background, in: RoundedRectangle(cornerRadius: 13))
                    }
                }.frame(maxWidth: .infinity, alignment: .leading)
                Button("再练一组") { AudioFeedback.play(.tap); finished = false; prepare() }
                    .buttonStyle(.borderedProminent).frame(maxWidth: .infinity)
                Button("返回首页") { AudioFeedback.play(.tap); dismiss() }.buttonStyle(.bordered).frame(maxWidth: .infinity)
            }.padding(18)
        }.background(Color(.systemGroupedBackground))
    }

    private func prepare() {
        let base = QuestionBank.all(for: subject, difficulty: difficulty).shuffled()
        let picked = Array(base.prefix(min(count, base.count)))
        questions = picked.map { original in
            var copy = original
            let correctOption = original.options[original.answer]
            copy.options.shuffle()
            copy.answer = copy.options.firstIndex(of: correctOption) ?? 0
            return copy
        }
        index = 0; selected = nil; checked = false; correctCount = 0; finished = false
        resultQuestions = []; userAnswers = []
    }
    private func checkAnswer() {
        guard let selected else { return }
        checked = true
        if selected == questions[index].answer { correctCount += 1; AudioFeedback.play(.correct) }
        else { store.saveWrong(questions[index]); AudioFeedback.play(.wrong) }
    }
    private func goNext() {
        resultQuestions.append(questions[index])
        userAnswers.append(selected)
        if index == questions.count - 1 {
            store.addRecord(subject: subject, total: questions.count, correct: correctCount)
            finished = true
            AudioFeedback.play(.complete)
        } else {
            index += 1; selected = nil; checked = false
        }
    }
    private func optionBackground(_ i: Int) -> Color {
        if checked && i == questions[index].answer { return Color.green.opacity(0.10) }
        if checked && i == selected && i != questions[index].answer { return Color.red.opacity(0.08) }
        return selected == i ? Color.blue.opacity(0.08) : Color(.secondarySystemGroupedBackground)
    }
    private func optionBorder(_ i: Int) -> Color {
        if checked && i == questions[index].answer { return .green }
        if checked && i == selected && i != questions[index].answer { return .red }
        return selected == i ? .blue : Color(.separator).opacity(0.35)
    }
}

struct WrongBookView: View {
    @EnvironmentObject private var store: LocalStore
    @State private var filter: Subject? = nil
    private var filtered: [Question] {
        filter == nil ? store.wrongQuestions : store.wrongQuestions.filter { $0.subject == filter }
    }
    var body: some View {
        NavigationStack {
            VStack {
                Picker("科目", selection: $filter) {
                    Text("全部").tag(Subject?.none)
                    ForEach(Subject.allCases) { s in Text(s.rawValue).tag(Subject?.some(s)) }
                }.pickerStyle(.segmented).padding()
                if filtered.isEmpty {
                    ContentUnavailableView("还没有错题", systemImage: "checkmark.seal",
                        description: Text("练习中答错的题目会自动收录在这里。"))
                } else {
                    List {
                        ForEach(filtered) { q in
                            VStack(alignment: .leading, spacing: 8) {
                                HStack {
                                    Text(q.subject.rawValue).font(.caption.bold()).foregroundStyle(.blue)
                                    Text(q.unit).font(.caption).foregroundStyle(.secondary)
                                    Spacer()
                                    Button("已掌握") { store.removeWrong(q) }.font(.caption)
                                }
                                Text(q.prompt).font(.subheadline.weight(.semibold))
                                Text("答案：\(q.options[q.answer])").font(.caption).foregroundStyle(.green)
                                Text(q.explanation).font(.caption).foregroundStyle(.secondary)
                            }.padding(.vertical, 5)
                        }.onDelete { offsets in
                            let items = offsets.map { filtered[$0] }
                            items.forEach { store.removeWrong($0) }
                        }
                    }.listStyle(.plain)
                }
            }
            .navigationTitle("错题本")
            .toolbar {
                if !store.wrongQuestions.isEmpty {
                    ToolbarItem(placement: .topBarTrailing) {
                        Button("清空") { store.clearWrong() }.foregroundStyle(.red)
                    }
                }
            }
        }
    }
}

struct ProgressViewPage: View {
    @EnvironmentObject private var store: LocalStore
    private var accuracy: Int {
        store.totalAnswered == 0 ? 0 : store.totalCorrect * 100 / store.totalAnswered
    }
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 16) {
                    HStack(spacing: 12) {
                        StatTile(title: "累计答题", value: "\(store.totalAnswered)", icon: "pencil.line")
                        StatTile(title: "答对题数", value: "\(store.totalCorrect)", icon: "checkmark.circle")
                        StatTile(title: "正确率", value: "\(accuracy)%", icon: "target")
                    }
                    .padding(.top, 12)
                    VStack(alignment: .leading, spacing: 12) {
                        Text("练习历史").font(.headline)
                        if store.records.isEmpty {
                            ContentUnavailableView("暂无学习记录", systemImage: "chart.bar",
                                description: Text("完成一组练习后，这里会显示学习记录。"))
                        } else {
                            ForEach(Array(store.records.prefix(50).enumerated()), id: \.offset) { _, record in
                                HStack {
                                    VStack(alignment: .leading, spacing: 4) {
                                        Text("\(record.subject.rawValue)练习").font(.subheadline.bold())
                                        Text(record.date.formatted(date: .abbreviated, time: .shortened))
                                            .font(.caption).foregroundStyle(.secondary)
                                    }
                                    Spacer()
                                    Text("\(record.correct)/\(record.total)")
                                        .font(.headline.monospacedDigit()).foregroundStyle(.blue)
                                }.padding(14).background(.background, in: RoundedRectangle(cornerRadius: 14))
                            }
                        }
                    }.frame(maxWidth: .infinity, alignment: .leading)
                }.padding(18)
            }.background(Color(.systemGroupedBackground)).navigationTitle("学习记录")
        }
    }
}
