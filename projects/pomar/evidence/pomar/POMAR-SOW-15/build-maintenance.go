package main

import (
	"fmt"
	"os"
	"os/exec"
	"path/filepath"
	"strings"
)

func main() {
	base, err := os.Getwd()
	if err != nil {
		panic(err)
	}
	products := base + "/pomar/host/.build/out/Products/Debug"
	args := []string{"-parse-as-library", "-target", "arm64-apple-macosx26.0", "-I", products, "-o", base + "/reconciliation-20261004/disk-maintenance", base + "/reconciliation-20261004/disk-maintenance.swift"}
	for _, p := range []string{"swift-numerics/Sources/_NumericsShims", "swift-atomics/Sources/_AtomicsShims", "swift-system/Sources/CSystem", "swift-crypto/Sources/CCryptoBoringSSL", "swift-crypto/Sources/CCryptoBoringSSLShims", "swift-nio-ssl/Sources/CNIOBoringSSL", "swift-nio/Sources/CNIOWindows"} {
		args = append(args, "-Xcc", "-fmodule-map-file="+base+"/pomar/host/.build/checkouts/"+p+"/include/module.modulemap")
	}
	err = filepath.WalkDir(base+"/pomar/host/.build/out/Intermediates.noindex/GeneratedModuleMaps", func(p string, d os.DirEntry, e error) error {
		if e != nil {
			return e
		}
		if !d.IsDir() && strings.HasSuffix(p, ".modulemap") {
			data, err := os.ReadFile(p)
			if err != nil { return err }
			if !strings.Contains(string(data), "-Swift.h") { args = append(args, "-Xcc", "-fmodule-map-file="+p) }
		}
		return nil
	})
	if err != nil {
		panic(err)
	}
	objs, e := filepath.Glob(products + "/*.o")
	if e != nil {
		panic(e)
	}
	args = append(args, objs...)
	args = append(args, "-larchive", "-lz", "-framework", "Virtualization", "-framework", "vmnet", "-framework", "Security")
	c := exec.Command("/usr/bin/swiftc", args...)
	c.Stdout = os.Stdout
	c.Stderr = os.Stderr
	if e = c.Run(); e != nil {
		panic(e)
	}
	fmt.Println("maintenance build complete from resolved local objects")
}
