// One-screen test: can an app signed with a free Apple ID (AltStore / SideStore) read Apple Health?
// Read only, no network, results only on screen (docs/decisions.md T1, T3).
import HealthKit
import SwiftUI

@main
struct HealthTestApp: App {
    var body: some Scene {
        WindowGroup { ContentView() }
    }
}

struct ContentView: View {
    @State private var lines: [String] = ["Pritisni gumb. / Tap the button."]
    @State private var busy = false
    private let store = HKHealthStore()

    var body: some View {
        NavigationStack {
            List {
                Section {
                    Button(busy ? "Berem … / Reading …" : "Preveri Apple Health / Check Apple Health") {
                        Task { await run() }
                    }
                    .disabled(busy)
                }
                Section("Rezultat (zadnjih 7 dni) / Result (last 7 days)") {
                    ForEach(Array(lines.enumerated()), id: \.offset) { item in
                        Text(item.element).textSelection(.enabled)
                    }
                }
            }
            .navigationTitle("Health test")
        }
    }

    @MainActor
    private func run() async {
        busy = true
        defer { busy = false }
        guard HKHealthStore.isHealthDataAvailable() else {
            lines = ["Apple Health ni na voljo. / Apple Health is not available."]
            return
        }
        let kinds: [(String, HKSampleType)] = [
            ("Koraki / Steps", HKQuantityType(.stepCount)),
            ("Srčni utrip / Heart rate", HKQuantityType(.heartRate)),
            ("Srčni utrip v mirovanju / Resting heart rate", HKQuantityType(.restingHeartRate)),
            ("Spanje / Sleep", HKCategoryType(.sleepAnalysis)),
            ("Vadbe / Workouts", HKObjectType.workoutType()),
            ("VO2max", HKQuantityType(.vo2Max)),
        ]
        do {
            try await store.requestAuthorization(toShare: [], read: Set<HKObjectType>(kinds.map { $0.1 }))
        } catch {
            // A missing entitlement ends here: this is the answer "free signing does not work".
            lines = ["NE DELA / DOES NOT WORK", error.localizedDescription]
            return
        }
        var out = ["Dovoljenje vprašano. / Permission asked."]
        for (name, type) in kinds {
            out.append(await summary(name, type))
        }
        lines = out
    }

    /// Number of entries in the last 7 days and which apps wrote them (for example Garmin Connect).
    private func summary(_ name: String, _ type: HKSampleType) async -> String {
        let start = Calendar.current.date(byAdding: .day, value: -7, to: Date()) ?? Date()
        let predicate = HKQuery.predicateForSamples(withStart: start, end: Date())
        let query = HKSampleQueryDescriptor(
            predicates: [.sample(type: type, predicate: predicate)],
            sortDescriptors: [],
            limit: 1000
        )
        do {
            let samples = try await query.result(for: store)
            let sources = Set(samples.map { $0.sourceRevision.source.name }).sorted().joined(separator: ", ")
            return "\(name): \(samples.count) (\(sources.isEmpty ? "-" : sources))"
        } catch {
            return "\(name): napaka / error – \(error.localizedDescription)"
        }
    }
}
