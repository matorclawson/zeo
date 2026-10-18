import Foundation
import Containerization
import PomarHostCore

final class LogWriter: Writer, @unchecked Sendable {
    let handle: FileHandle
    let lock = NSLock()
    init(_ path: String) throws {
        guard !FileManager.default.fileExists(atPath: path), FileManager.default.createFile(atPath: path, contents: nil, attributes: [.posixPermissions: 0o600]) else { throw CocoaError(.fileWriteFileExists) }
        handle = try FileHandle(forWritingTo: URL(fileURLWithPath: path))
    }
    func write(_ data: Data) throws { lock.lock(); defer { lock.unlock() }; try handle.write(contentsOf: data) }
    func close() throws { try handle.synchronize() }
}

@main struct Maintenance {
    static func main() async throws {
        signal(SIGPIPE, SIG_IGN)
        guard CommandLine.arguments.count == 4 else { exit(2) }
        let base = CommandLine.arguments[1]
        let working = CommandLine.arguments[2]
        let mode = CommandLine.arguments[3]
        guard mode == "inspect" || mode == "repair" || mode == "workspace" else { exit(2) }
        let config = try JSONSerialization.jsonObject(with: Data(contentsOf: URL(fileURLWithPath: base + "/artifacts/host-config-reconcile-v3.json"))) as! [String: Any]
        let store = config["store"] as! String
        let id = "agent-disk-maintenance-" + UUID().uuidString.lowercased()
        let rootfs = working + "/maintenance-rootfs-" + mode + ".ext4"
        guard !FileManager.default.fileExists(atPath: rootfs) else { throw CocoaError(.fileWriteFileExists) }
        _ = try Rootfs.clone(base: config["base"] as! String, to: rootfs)
        var manager = try await ContainerManager(kernel: HostInfo.kernel(atPath: config["kernel"] as! String), initfsReference: config["initRef"] as! String, root: URL(fileURLWithPath: store), network: nil)
        let image = try await manager.imageStore.get(reference: config["imageRef"] as! String)
        guard image.digest == config["imageDigest"] as! String else { exit(2) }
        try FileManager.default.createDirectory(atPath: store + "/containers/" + id, withIntermediateDirectories: false, attributes: [.posixPermissions: 0o700])
        let output = try LogWriter(working + "/" + mode + ".log")
        let script: String
        if mode == "inspect" {
            script = "set -eu; id; uname -r; command -v e2fsck; e2fsck -V; e2fsck -fn /recovery/candidate.ext4"
        } else if mode == "repair" {
            script = "set -eu; id; e2fsck -V; set +e; e2fsck -fy /recovery/candidate.ext4; code=$?; set -e; sync; echo repair_exit_code=$code; test $code -le 1; e2fsck -fn /recovery/candidate.ext4"
        } else {
            script = "set -eu; id; e2fsck -fn /recovery/candidate.ext4; command -v debugfs; mkdir /tmp/approved-workspace-export; debugfs -R 'rdump /work /tmp/approved-workspace-export' /recovery/candidate.ext4; git -C /tmp/approved-workspace-export/work config --global --add safe.directory /tmp/approved-workspace-export/work; git -C /tmp/approved-workspace-export/work rev-parse HEAD; git -C /tmp/approved-workspace-export/work fsck --full; echo workspace_status_begin; git -C /tmp/approved-workspace-export/work status --porcelain; echo workspace_status_end; git -C /tmp/approved-workspace-export/work diff --no-ext-diff --no-textconv --binary HEAD; if test -f /tmp/approved-workspace-export/work/POMAR-GUEST-RESULT.md; then cat /tmp/approved-workspace-export/work/POMAR-GUEST-RESULT.md; else echo result_note=absent; fi; echo rollout_file_metadata_only; debugfs -R 'ls -l /pomar/job/.codex/sessions/2026/10/04' /recovery/candidate.ext4"
        }
        let container = try await manager.create(id, image: image, rootfs: Rootfs.mount(rootfs), networking: false) { c in
            c.cpus = 2; c.memoryInBytes = 4 * 1024 * 1024 * 1024
            c.interfaces = []; c.dns = Helper.noResolver
            c.mounts.append(.share(source: working + "/input", destination: "/recovery", options: mode == "repair" ? [] : ["ro"]))
            c.process.arguments = ["/bin/sh", "-c", script]
            c.process.stdout = output; c.process.stderr = output
        }
        var code: Int32 = 1
        do {
            try await container.create(); try await container.start()
            code = try await container.wait(timeoutInSeconds: 120).exitCode
            try await container.stop()
            print("maintenance_vm_stopped=true exit_code=\(code) mode=\(mode)")
        } catch {
            try await container.stop()
            throw error
        }
        // Retain boot logs and the candidate; no auth/profile data is exported.
        exit(code)
    }
}
