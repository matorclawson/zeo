import Foundation
import Virtualization

let done = DispatchSemaphore(value: 0)
print("host: \(ProcessInfo.processInfo.operatingSystemVersionString), cpus \(ProcessInfo.processInfo.processorCount), mem \(ProcessInfo.processInfo.physicalMemory >> 30) GiB")
print("VZ max cpus \(VZVirtualMachineConfiguration.maximumAllowedCPUCount), max mem \(VZVirtualMachineConfiguration.maximumAllowedMemorySize >> 30) GiB")
VZMacOSRestoreImage.fetchLatestSupported { result in
    switch result {
    case .success(let image):
        print("restore image: \(image.url)")
        print("build \(image.buildVersion), os \(image.operatingSystemVersion.majorVersion).\(image.operatingSystemVersion.minorVersion).\(image.operatingSystemVersion.patchVersion)")
        if let req = image.mostFeaturefulSupportedConfiguration {
            print("min cpus \(req.minimumSupportedCPUCount), min mem \(req.minimumSupportedMemorySize >> 30) GiB, hardware model supported \(req.hardwareModel.isSupported)")
        } else { print("no supported configuration on this host") }
    case .failure(let e): print("fetch failed: \(e)")
    }
    done.signal()
}
done.wait()
