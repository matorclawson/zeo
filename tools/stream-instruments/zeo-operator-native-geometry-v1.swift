// PROVES: production native geometry controller through a real runtime socket.
// PAID-FAILURE: compiled controls and runtime-only tests leave the UI transport unproved.
// proven-at: candidate; bind execution receipt to the committed application revision.
import Foundation

@main
struct NativeGeometryProof {
  @MainActor
  static func main() async {
    do {
      guard CommandLine.arguments.count == 4 else { throw ProofFailure.failed }
      let socket = CommandLine.arguments[1]
      let grant = CommandLine.arguments[2]
      let admission = CommandLine.arguments[3]
      let controller = OperatorConsoleGeometry()
      controller.viewport(columns: 104, rows: 32)
      await controller.start(socket: socket, grantID: grant)
      let deadline = Date().addingTimeInterval(8)
      while !controller.active && Date() < deadline {
        try await Task.sleep(for: .milliseconds(100))
      }
      guard controller.active else { throw ProofFailure.failed }
      let first: ConsoleSnapshot = try ConsoleSocket.call(socket, method: "console.snapshot", id: admission)
      guard first.columns == 104, first.rows == 32 else { throw ProofFailure.failed }
      controller.viewport(columns: 86, rows: 23)
      while !controller.message.contains("86 × 23") && Date() < deadline {
        try await Task.sleep(for: .milliseconds(100))
      }
      let second: ConsoleSnapshot = try ConsoleSocket.call(socket, method: "console.snapshot", id: admission)
      guard second.columns == 86, second.rows == 23 else { throw ProofFailure.failed }
      await controller.stop()
      let after: ConsoleSnapshot = try ConsoleSocket.call(socket, method: "console.snapshot", id: admission)
      guard after.id == admission && !controller.active else { throw ProofFailure.failed }
      print("PASS native controller → authenticated socket → actual source resize 104x32 then 86x23 → detach → source still observable")
    } catch {
      fputs("FAIL native geometry qualification: no success claimed\n", stderr)
      exit(1)
    }
  }
  enum ProofFailure: Error { case failed }
}
