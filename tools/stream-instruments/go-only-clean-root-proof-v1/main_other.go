//go:build !linux

package main

import (
	"fmt"
	"os"
)

func main() {
	fmt.Fprintln(os.Stderr, "clean-root proof requires the admitted Linux receiving container")
	os.Exit(2)
}
