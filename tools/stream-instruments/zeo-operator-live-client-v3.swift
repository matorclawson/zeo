// PROVES: production Swift state actions against an explicitly configured live gateway.
// PAID-FAILURE: a provider fixture cannot establish a real GitHub effect receipt.
// proven-at: v1 provider proof at zero-employee@9a3f7d0; v2 recovery readback passed; v3 direct shutdown and correction candidate.
import Foundation

@main
struct OperatorLiveClient {
    @MainActor
    static func main() async {
        do { try await run() }
        catch {
            fputs("REFUSED: live qualification did not establish success\n", stderr)
            exit(1)
        }
    }
    @MainActor
    static func run() async throws {
        let args = CommandLine.arguments
        guard args.count >= 3 else { throw OperatorClientError.invalidConfiguration }
        let root = URL(fileURLWithPath: args[1])
        let store = OperatorStore(cacheDirectory: root)
        await store.refresh()
        guard store.connected else { throw OperatorClientError.unavailable }
        switch args[2] {
        case "import":
            guard args.count == 4 else { throw OperatorClientError.invalidConfiguration }
            store.importText = try String(contentsOf: URL(fileURLWithPath: args[3]), encoding: .utf8)
            store.importFilename = "operator-written-commission.txt"
            store.importScope = .init(organization_id: "zeroemployeeorg", project_id: "zero-employee")
            store.consent = true
            await store.importMeeting()
            guard store.importedMeeting["artifact"]["meeting_id"].text != "" else { throw OperatorClientError.refused("qualification.import_missing") }
        case "confirm":
            guard args.count == 4 else { throw OperatorClientError.invalidConfiguration }
            await store.refreshMeeting()
            await store.confirmUnderstanding(actionID: args[3])
            await store.refreshMeeting()
            guard store.importedMeeting["action_decisions"].items.contains(where: {
                $0["action_id"].text == args[3] && $0["state"].text == "CONFIRMED"
            }) else { throw OperatorClientError.refused("qualification.confirmation_not_observed") }
        case "review", "submit":
            guard args.count == 4, let work = store.decisions.first(where: { $0.work_id == args[3] }) else { throw OperatorClientError.invalidConfiguration }
            await store.open(work)
            guard store.material["proposal"]["proposal_id"].text == work.work_id else { throw OperatorClientError.invalidReply }
            if args[2] == "submit" {
                guard ProcessInfo.processInfo.environment["ZEO_OPERATOR_DELEGATED_EFFECT"] == "sow34-real-readme-review" else { throw OperatorClientError.refused("qualification.delegation_required") }
                await store.submitReviewedChange()
                guard !store.history.isEmpty else { throw OperatorClientError.refused("qualification.receipt_pending") }
            }
        case "close":
            let before = store.plan?.state ?? ""
            guard ["PROPOSED", "RATIFIED", "STALE"].contains(before) else { throw OperatorClientError.invalidReply }
            await store.closeShift()
            await store.refresh()
            guard store.plan?.state == "CLOSED" else { throw OperatorClientError.refused("qualification.shift_not_closed") }
        case "correct":
            guard args.count == 5 else { throw OperatorClientError.invalidConfiguration }
            await store.refreshMeeting()
            await store.decideUnderstanding(actionID: args[3], state: "CORRECTION_REQUESTED", correction: args[4])
            await store.refreshMeeting()
            guard store.importedMeeting["action_decisions"].items.contains(where: {
                $0["action_id"].text == args[3] && $0["state"].text == "CORRECTION_REQUESTED" && $0["correction"].text == args[4]
            }) else { throw OperatorClientError.refused("qualification.correction_not_observed") }
        case "ratify": await store.ratify()
        case "refresh": break
        default: throw OperatorClientError.invalidConfiguration
        }
        let record: OperatorJSON = .object([
            "connected": .bool(store.connected),
            "operator_id": store.hello["operator_id"],
            "meeting_id": store.importedMeeting["artifact"]["meeting_id"],
            "artifact_sha256": store.importedMeeting["artifact"]["sha256"],
            "action_decisions": store.importedMeeting["action_decisions"],
            "plan_id": .string(store.plan?.id ?? ""),
            "plan_state": .string(store.plan?.state ?? ""),
            "decision_count": .number(Double(store.decisions.count)),
            "visible_decision_count": .number(Double(store.visibleSlots.count)),
            "resolved_decision_count": .number(Double(store.decisions.filter { $0.resolved }.count)),
            "selected_work": .string(store.selected?.work_id ?? ""),
            "preview_digest": store.material["proposal"]["preview_digest"],
            "history": try .encode(store.history),
            "message": .string(store.message)
        ])
        let encoder = JSONEncoder(); encoder.outputFormatting = [.prettyPrinted, .sortedKeys]
        print(String(decoding: try encoder.encode(record), as: UTF8.self))
    }
}
