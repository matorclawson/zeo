package main

import (
	"context"
	"errors"
	"flag"
	"os"
	"os/signal"
	"syscall"
	"time"

	"github.com/zeroemployeeorg/zero-employee/internal/delivery"
)

func serverCICommand(args []string) error {
	if len(args) == 0 {
		return errors.New("usage: zeo ci server <install|tick|serve> --runtime-root ROOT --policy ID")
	}
	flags := flag.NewFlagSet("ci server", flag.ContinueOnError)
	root := flags.String("runtime-root", "", "private CI runtime root")
	id := flags.String("policy", "", "installed lifecycle policy ID")
	file := flags.String("file", "", "private lifecycle policy JSON")
	interval := flags.Int("interval", 15, "seconds between lifecycle reconciliations")
	pull := flags.Int("pull", -1, "current PR number; zero requests current main")
	generation := flags.String("generation", "", "explicit manual attempt name")
	if err := flags.Parse(args[1:]); err != nil {
		return err
	}
	if flags.NArg() != 0 || *root == "" || *interval < 5 || *interval > 300 {
		return errors.New("ci.server_options_invalid")
	}
	if args[0] == "install" {
		var p delivery.ServerLifecyclePolicy
		if err := readSingleJSON(*file, &p); err != nil {
			return err
		}
		if err := delivery.InstallServerLifecycle(*root, p); err != nil {
			return err
		}
		return writeBufferedJSON(map[string]string{"id": p.ID, "state": "CONFIGURED"})
	}
	if args[0] == "retry" {
		return delivery.RetryServerLifecycle(*root, *id)
	}
	if args[0] == "request" {
		ctx, cancel := signal.NotifyContext(context.Background(), os.Interrupt, syscall.SIGTERM)
		defer cancel()
		result, err := delivery.RequestServerQualification(ctx, *root, *id, *pull, *generation)
		if err != nil {
			return err
		}
		return writeBufferedJSON(result)
	}
	if args[0] != "tick" && args[0] != "serve" {
		return errors.New("ci.server_command_invalid")
	}
	ctx, cancel := signal.NotifyContext(context.Background(), os.Interrupt, syscall.SIGTERM)
	defer cancel()
	for {
		report, err := delivery.TickServerLifecycle(ctx, *root, *id)
		if ctx.Err() != nil {
			return nil
		}
		if err != nil {
			if args[0] == "serve" {
				return writeBufferedJSON(map[string]string{"state": "BLOCKED", "reason": err.Error(), "policy_id": *id})
			}
			return err
		}
		if err := writeBufferedJSON(report); err != nil {
			return err
		}
		if args[0] == "tick" {
			return nil
		}
		select {
		case <-ctx.Done():
			return nil
		case <-time.After(time.Duration(*interval) * time.Second):
		}
	}
}
