package main

import (
	"context"
	"fmt"
	"github.com/zeroemployeeorg/zero-employee/internal/releasesupport"
	"github.com/zeroemployeeorg/zero-employee/internal/runtimepublication"
	"os"
)

func main() {
	if err := execute(os.Args[1:]); err != nil {
		fmt.Fprintln(os.Stderr, "REFUSED:", err)
		os.Exit(1)
	}
}
func execute(a []string) error {
	if len(a) == 0 {
		return fmt.Errorf("release-support command required")
	}
	switch a[0] {
	case "runtime-publication":
		return runtimepublication.Run(context.Background(), a[1:], os.Stdout)
	case "signing-identifier":
		if len(a) == 3 {
			value, err := releasesupport.SigningIdentifier(a[1], a[2])
			if err == nil {
				fmt.Println(value)
			}
			return err
		}
	case "package-input":
		if len(a) == 5 {
			names, err := releasesupport.PackageInput(a[1], a[2], a[3], a[4])
			if err == nil {
				for _, name := range names {
					fmt.Println(name)
				}
			}
			return err
		}
	case "sha256":
		if len(a) == 2 {
			value, err := releasesupport.FileSHA(a[1])
			if err == nil {
				fmt.Println(value)
			}
			return err
		}
	case "manifest-source":
		if len(a) == 3 || len(a) == 5 {
			goos, arch := "", ""
			if len(a) == 5 {
				goos, arch = a[3], a[4]
			}
			m, err := releasesupport.VerifyManifest(a[1], a[2], goos, arch)
			if err == nil {
				fmt.Println(m.SourceCommit)
			}
			return err
		}
	case "copy-binary":
		if len(a) == 4 {
			return releasesupport.CopyBinary(a[1], a[2], a[3])
		}
	case "signing-record":
		if len(a) == 8 {
			return releasesupport.SigningRecord(a[1], a[2], a[3], a[4], a[5], a[6], a[7])
		}
	case "installer-signature":
		if len(a) == 4 {
			b, err := os.ReadFile(a[1])
			if err != nil {
				return err
			}
			return releasesupport.InstallerSignature(string(b), a[2], a[3])
		}
	case "payload":
		if len(a) == 2 {
			b, err := os.ReadFile(a[1])
			if err != nil {
				return err
			}
			return releasesupport.Payload(string(b))
		}
	case "package-record":
		if len(a) == 7 {
			return releasesupport.PackageRecord(a[1], a[2], a[3], a[4], a[5], a[6])
		}
	}
	return fmt.Errorf("invalid release-support command or arguments")
}
