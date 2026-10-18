// sow: pomar-guest-SOW-01
import Foundation
import Darwin

@main
struct ProtocolTests {
    struct TestFailure: Error { let description: String }
    static let binding = GuestSmoke.Binding(runID: "run-1", vmID: "vm-1", manifestSHA256: String(repeating: "a", count: 64))

    static func expect(_ failure: GuestSmoke.Failure, _ label: String, _ body: () throws -> Void) throws {
        do { try body() }
        catch let actual as GuestSmoke.Failure {
            guard actual == failure else { throw TestFailure(description: "\(label): unexpected refusal \(actual)") }
            return
        }
        throw TestFailure(description: "\(label): accepted")
    }

    static func fixture() throws -> Data {
        let checks = ["os", "kernel", "tools", "pid1", "settled_unit", "main_pid", "start_timeout", "unit_cleanup"]
            .map { ["name": $0, "ok": true, "detail": "synthetic test only"] as [String: Any] }
        return try JSONSerialization.data(withJSONObject: [
            "schema": "pomar.guest-smoke/v1", "run_id": "run-1", "vm_id": "vm-1",
            "manifest_sha256": String(repeating: "a", count: 64), "evidence_source": "SELF_REPORTED",
            "outcome": "pass", "checks": checks,
        ], options: [.sortedKeys, .withoutEscapingSlashes])
    }

    static func frame(_ body: Data) -> Data {
        let count = UInt32(body.count)
        return Data([UInt8(count >> 24), UInt8((count >> 16) & 255), UInt8((count >> 8) & 255), UInt8(count & 255)]) + body
    }

    static func connection(_ bytes: Data, eof: Bool = true, _ body: (Int32) throws -> Void) throws {
        var pair: [Int32] = [-1, -1]
        guard socketpair(AF_UNIX, SOCK_STREAM, 0, &pair) == 0 else { throw TestFailure(description: "socketpair") }
        defer { close(pair[0]); close(pair[1]) }
        try bytes.withUnsafeBytes { raw in
            var offset = 0
            while offset < raw.count {
                let count = Darwin.write(pair[1], raw.baseAddress!.advanced(by: offset), raw.count - offset)
                guard count > 0 else { throw TestFailure(description: "fixture write") }
                offset += count
            }
        }
        if eof { _ = shutdown(pair[1], SHUT_WR) }
        try body(pair[0])
    }

    static func main() throws {
        let valid = try fixture()
        let text = String(decoding: valid, as: UTF8.self)
        _ = try GuestSmoke.decode(valid, expected: binding)
        let cases: [(String, Data, GuestSmoke.Failure)] = [
            ("duplicate root", Data(("{\"run_id\":\"run-1\"," + text.dropFirst()).utf8), .duplicateKey),
            ("escaped duplicate", Data(("{\"\\u0072un_id\":\"run-1\"," + text.dropFirst()).utf8), .duplicateKey),
            ("nested duplicate", Data(text.replacingOccurrences(of: "\"ok\":true", with: "\"ok\":true,\"ok\":true").utf8), .duplicateKey),
            ("invalid UTF8", Data([0x7b, 0xff, 0x7d]), .invalidJSON),
            ("trailing whitespace", valid + Data([32]), .extraData),
            ("second object", valid + valid, .extraData),
            ("schema", Data(text.replacingOccurrences(of: "pomar.guest-smoke/v1", with: "unknown").utf8), .invalidSchema),
            ("wrong VM", Data(text.replacingOccurrences(of: "vm-1", with: "vm-2").utf8), .wrongBinding),
            ("wrong run", Data(text.replacingOccurrences(of: "run-1", with: "run-2").utf8), .wrongBinding),
            ("wrong manifest", Data(text.replacingOccurrences(of: String(repeating: "a", count: 64), with: String(repeating: "b", count: 64)).utf8), .wrongBinding),
            ("numeric bool", Data(text.replacingOccurrences(of: "\"ok\":true", with: "\"ok\":1").utf8), .invalidSchema),
            ("unknown field", Data(("{\"unexpected\":1," + text.dropFirst()).utf8), .invalidSchema),
            ("missing check", Data(text.replacingOccurrences(of: "start_timeout", with: "pid1").utf8), .invalidSchema),
            ("inconsistent pass", Data(text.replacingOccurrences(of: "\"ok\":true", with: "\"ok\":false").utf8), .invalidSchema),
        ]
        for (name, data, failure) in cases {
            try expect(failure, name) { _ = try GuestSmoke.decode(data, expected: binding) }
        }
        try connection(frame(valid)) { fd in _ = try GuestSmoke.receive(fd: fd, expected: binding) }
        for (name, data, failure) in [
            ("zero length", Data([0, 0, 0, 0]), GuestSmoke.Failure.oversized),
            ("oversize header without body", Data([0, 16, 0, 1]), .oversized),
            ("short header", Data([0, 0]), .truncated),
            ("short body", Data([0, 0, 0, 10, 123]), .truncated),
            ("duplicate terminal", frame(valid) + frame(valid), .extraData),
        ] {
            try connection(data) { fd in
                try expect(failure, name) { _ = try GuestSmoke.receive(fd: fd, expected: binding) }
            }
        }
        try connection(frame(valid), eof: false) { fd in
            try expect(.deadline, "missing EOF") { _ = try GuestSmoke.receive(fd: fd, expected: binding, timeout: 0.02) }
        }
        try connection(Data(), eof: false) { fd in
            try expect(.deadline, "missing header") { _ = try GuestSmoke.receive(fd: fd, expected: binding, timeout: 0.02) }
        }
        for (vmStopped, reaped) in [(false, false), (false, true), (true, false)] {
            var lifecycle = try GuestSmoke.Lifecycle(binding: binding)
            try lifecycle.beginBoot()
            try lifecycle.booted()
            try expect(.invalidTransition, "remove before stop") { try lifecycle.confirmRemoval(pathsAbsent: true) }
            try lifecycle.beginStop()
            try expect(.unknownCleanup, "partial quiescence") {
                try lifecycle.confirmQuiescence(vmStopped: vmStopped, executorReaped: reaped)
            }
            guard !lifecycle.mayRemoveRunMutableData else { throw TestFailure(description: "unsafe removal") }
            try expect(.invalidTransition, "restart quarantined") { try lifecycle.beginBoot() }
        }
        var clean = try GuestSmoke.Lifecycle(binding: binding)
        try clean.beginBoot()
        try clean.booted()
        try clean.beginStop()
        try clean.confirmQuiescence(vmStopped: true, executorReaped: true)
        guard clean.mayRemoveRunMutableData else { throw TestFailure(description: "quiescence not recorded") }
        try clean.confirmRemoval(pathsAbsent: true)
        try expect(.invalidTransition, "reuse removed") { try clean.beginBoot() }
        var missing = try GuestSmoke.Lifecycle(binding: binding)
        try missing.beginStop()
        try missing.confirmQuiescence(vmStopped: true, executorReaped: true)
        try expect(.unknownCleanup, "retained mutable path") { try missing.confirmRemoval(pathsAbsent: false) }
        try expect(.invalidTransition, "reuse failed cleanup") { try missing.beginBoot() }
        print("PASS: isolated synthetic protocol and lifecycle refusal checks; no VM or native guest proof")
    }
}
