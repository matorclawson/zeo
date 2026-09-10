// PROVES: production recording import, finalized source verification, and native runtime intake.
// PAID-FAILURE: separate transcription and intake tests leave their connecting handoff unproved.
// proven-at: v1 refused at legacy permission; v2 finalized but fixture URL lacked directory semantics; v3 full handoff candidate; synthetic audio only, no claim of personal recording or graphical interaction.
import Foundation

@main
struct RecordingHandoff {
  @MainActor static func main() async {
    do { try await run() }
    catch { fputs("REFUSED: recording handoff not established: \(String(describing: error))\n", stderr); exit(1) }
  }
  @MainActor static func run() async throws {
    guard CommandLine.arguments.count == 4 else { throw OperatorClientError.invalidConfiguration }
    let audio = URL(fileURLWithPath: CommandLine.arguments[1])
    let library = URL(fileURLWithPath: CommandLine.arguments[2], isDirectory: true)
    guard !FileManager.default.fileExists(atPath: library.path) else { throw OperatorClientError.refused("qualification.library_exists") }
    let storage = MeetingStore(rootOverride: library, legacyRootOverride: library.appendingPathComponent("unused"))
    let capture = MeetingCapture(store: storage)
    // This fixture contains synthesized speech and no human meeting participants.
    capture.transcribeRecording(at: audio, noticeAcknowledged: true)
    let deadline = Date().addingTimeInterval(120)
    var directory: URL?
    while Date() < deadline {
      switch capture.state {
      case .complete(let saved): directory = saved
      case .failed(let reason): throw OperatorClientError.refused(reason)
      case .denied(let reason, _): throw OperatorClientError.refused(reason)
      default: break
      }
      if directory != nil { break }
      try await Task.sleep(for: .milliseconds(100))
    }
    guard let directory else { throw OperatorClientError.unavailable }
    let source = try OperatorCapturedSource.read(from: directory, using: storage)
    let store = OperatorStore(cacheDirectory: URL(fileURLWithPath: CommandLine.arguments[3]))
    await store.refresh()
    guard store.connected else { throw OperatorClientError.unavailable }
    source.stage(in: store)
    guard !store.consent, store.importScope == nil else { throw OperatorClientError.invalidReply }
    store.importScope = .init(organization_id: "zeroemployeeorg", project_id: "zero-employee")
    store.consent = true
    await store.importMeeting()
    let artifact = store.importedMeeting["artifact"]
    let digest = OperatorPrivateFiles.bytesDigest(Data(source.text.utf8))
    guard artifact["sha256"].text == digest, !artifact["meeting_id"].text.isEmpty else { throw OperatorClientError.refused("qualification.import_not_observed") }
    let record: OperatorJSON = .object([
      "fixture": .string("Synthetic Daniel TTS; no human meeting or microphone recording"),
      "production_path": .string("MeetingCapture.transcribeRecording > MeetingStore.finish > OperatorCapturedSource.read.stage > OperatorStore.importMeeting > meeting.get"),
      "source_directory": .string(directory.path), "source_id": .string(source.sourceID),
      "source_sha256": .string(digest), "transcript": .string(source.text),
      "meeting_id": artifact["meeting_id"], "artifact_sha256": artifact["sha256"],
      "organization": artifact["organization_id"], "project": artifact["project_id"],
      "connected": .bool(store.connected), "message": .string(store.message)
    ])
    let encoder = JSONEncoder(); encoder.outputFormatting = [.prettyPrinted, .sortedKeys]
    print(String(decoding: try encoder.encode(record), as: UTF8.self))
  }
}
