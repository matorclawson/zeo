// macvm: POMAR-CC spike for macOS guests (not shipped code).
//   macvm install DIR IPSW DISK_GB  — a fresh VM bundle (aux storage, hardware model, identifier, disk), then the installer
//   macvm run DIR SECONDS           — boots headless with a vsock device; prints what the guest sends on port 1024
import Foundation
import Virtualization

func die(_ s: String) -> Never { FileHandle.standardError.write((s + "\n").data(using: .utf8)!); exit(1) }
func say(_ s: String) { print(s); fflush(stdout) }
let args = CommandLine.arguments
guard args.count >= 4 else { die("usage: macvm install DIR IPSW DISK_GB | macvm run DIR SECONDS") }
let dir = URL(fileURLWithPath: args[2])
let cpus = 4, mem: UInt64 = 8 << 30

func config(model: VZMacHardwareModel, id: VZMacMachineIdentifier, aux: VZMacAuxiliaryStorage) throws -> VZVirtualMachineConfiguration {
    let platform = VZMacPlatformConfiguration()
    platform.hardwareModel = model; platform.machineIdentifier = id; platform.auxiliaryStorage = aux
    let c = VZVirtualMachineConfiguration()
    c.platform = platform; c.bootLoader = VZMacOSBootLoader()
    c.cpuCount = cpus; c.memorySize = mem
    let g = VZMacGraphicsDeviceConfiguration()
    g.displays = [VZMacGraphicsDisplayConfiguration(widthInPixels: 1920, heightInPixels: 1080, pixelsPerInch: 80)]
    c.graphicsDevices = [g]
    c.storageDevices = [VZVirtioBlockDeviceConfiguration(attachment: try VZDiskImageStorageDeviceAttachment(url: dir.appendingPathComponent("disk.img"), readOnly: false))]
    c.socketDevices = [VZVirtioSocketDeviceConfiguration()]
    c.entropyDevices = [VZVirtioEntropyDeviceConfiguration()]
    c.keyboards = [VZUSBKeyboardConfiguration()]
    c.pointingDevices = [VZUSBScreenCoordinatePointingDeviceConfiguration()]
    // No network device: egress, when added, goes through the vsock relay, as for Linux guests.
    try c.validate()
    return c
}

final class Listener: NSObject, VZVirtioSocketListenerDelegate {
    var conns: [VZVirtioSocketConnection] = []
    func listener(_ l: VZVirtioSocketListener, shouldAcceptNewConnection c: VZVirtioSocketConnection, from d: VZVirtioSocketDevice) -> Bool {
        conns.append(c)
        let fh = FileHandle(fileDescriptor: c.fileDescriptor, closeOnDealloc: false)
        DispatchQueue.global().async {
            let data = fh.readDataToEndOfFile()
            say("vsock:1024 guest says: \(String(data: data, encoding: .utf8) ?? "<\(data.count) bytes>")")
        }
        return true
    }
}

let queue = DispatchQueue.main
switch args[1] {
case "install":
    guard args.count == 5, let gb = UInt64(args[4]) else { die("usage: macvm install DIR IPSW DISK_GB") }
    let ipsw = URL(fileURLWithPath: args[3])
    try? FileManager.default.createDirectory(at: dir, withIntermediateDirectories: true)
    VZMacOSRestoreImage.load(from: ipsw) { result in
        guard case .success(let image) = result, let req = image.mostFeaturefulSupportedConfiguration, req.hardwareModel.isSupported else { die("restore image unusable: \(result)") }
        queue.async {
            do {
                let disk = dir.appendingPathComponent("disk.img")
                FileManager.default.createFile(atPath: disk.path, contents: nil)
                let h = try FileHandle(forWritingTo: disk); try h.truncate(atOffset: gb << 30); try h.close()
                let aux = try VZMacAuxiliaryStorage(creatingStorageAt: dir.appendingPathComponent("aux.img"), hardwareModel: req.hardwareModel, options: [])
                let id = VZMacMachineIdentifier()
                try req.hardwareModel.dataRepresentation.write(to: dir.appendingPathComponent("hardware-model.bin"))
                try id.dataRepresentation.write(to: dir.appendingPathComponent("machine-id.bin"))
                let vm = VZVirtualMachine(configuration: try config(model: req.hardwareModel, id: id, aux: aux), queue: queue)
                let installer = VZMacOSInstaller(virtualMachine: vm, restoringFromImageAt: ipsw)
                var last = -1
                let obs = installer.progress.observe(\.fractionCompleted) { p, _ in
                    let pct = Int(p.fractionCompleted * 100); if pct / 10 != last / 10 { last = pct; say("install \(pct)%") }
                }
                installer.install { r in
                    _ = obs
                    switch r { case .success: say("install complete: build \(image.buildVersion)"); exit(0)
                    case .failure(let e): die("install failed: \(e)") }
                }
            } catch { die("install setup: \(error)") }
        }
    }
    dispatchMain()
case "run":
    guard let secs = Double(args[3]) else { die("usage: macvm run DIR SECONDS") }
    do {
        guard let model = VZMacHardwareModel(dataRepresentation: try Data(contentsOf: dir.appendingPathComponent("hardware-model.bin"))),
              let id = VZMacMachineIdentifier(dataRepresentation: try Data(contentsOf: dir.appendingPathComponent("machine-id.bin"))) else { die("bad bundle") }
        let aux = VZMacAuxiliaryStorage(url: dir.appendingPathComponent("aux.img"))
        let vm = VZVirtualMachine(configuration: try config(model: model, id: id, aux: aux), queue: queue)
        let listener = Listener()
        queue.async {
            let l = VZVirtioSocketListener(); l.delegate = listener
            (vm.socketDevices.first as! VZVirtioSocketDevice).setSocketListener(l, forPort: 1024)
            vm.start { r in
                if case .failure(let e) = r { die("start failed: \(e)") }
                say("started; running \(Int(secs)) s")
            }
            queue.asyncAfter(deadline: .now() + secs) {
                say("time up; state \(vm.state.rawValue); stopping")
                vm.stop { _ in say("stopped"); exit(0) }
            }
        }
        dispatchMain()
    } catch { die("run: \(error)") }
default:
    die("unknown command")
}
