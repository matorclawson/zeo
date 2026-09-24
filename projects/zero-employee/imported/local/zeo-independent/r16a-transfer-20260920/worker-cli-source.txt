package main

import (
	"context"
	"errors"
	"flag"
	"os"
	"os/signal"
	"syscall"

	"github.com/zeroemployeeorg/zero-employee/internal/localci"
)

func workerCICommand(args []string) error {
	if len(args) == 0 {
		return errors.New("usage: zeo ci worker <install|serve|reconcile|transition> --runtime-root ROOT --plan ID")
	}
	f := flag.NewFlagSet("ci worker", flag.ContinueOnError)
	root := f.String("runtime-root", "", "private host runtime root")
	id := f.String("plan", "", "installed worker policy ID")
	next := f.String("next", "", "transition: already-installed incoming worker policy ID")
	file := f.String("file", "", "private worker policy for installation")
	migrateLabels := f.Bool("migrate-labels", false, "transition: atomically migrate the pinned guest labels and authenticate while paused")
	restingExit := f.Bool("resting-exit", false, "serve: report BLOCKED and exit normally so a service manager does not retry a missing prerequisite")
	if err := f.Parse(args[1:]); err != nil {
		return err
	}
	if f.NArg() != 0 || *root == "" {
		return errors.New("ci.worker_options_invalid")
	}
	if (*restingExit && args[0] != "serve") || (*migrateLabels && args[0] != "transition") {
		return errors.New("ci.worker_options_invalid")
	}
	if (*next != "") != (args[0] == "transition") {
		return errors.New("ci.worker_options_invalid")
	}
	s := localci.Store{Root: *root}
	ctx, cancel := signal.NotifyContext(context.Background(), os.Interrupt, syscall.SIGTERM)
	defer cancel()
	switch args[0] {
	case "install":
		var p localci.WorkerPolicy
		if err := readSingleJSON(*file, &p); err != nil {
			return err
		}
		if err := s.InstallWorker(p); err != nil {
			return err
		}
		return writeBufferedJSON(map[string]string{"id": p.ID, "state": "CONFIGURED", "policy_digest": localci.Digest(p)})
	case "serve":
		err := s.ServeWorker(ctx, *id)
		if err != nil && *restingExit {
			return writeBufferedJSON(map[string]string{"state": "BLOCKED", "reason": err.Error(), "plan_id": *id})
		}
		return err
	case "reconcile":
		return s.ReconcileWorker(ctx, *id)
	case "transition":
		if *migrateLabels {
			return s.TransitionWorkerLabels(ctx, *id, *next)
		}
		return s.TransitionWorker(ctx, *id, *next)
	default:
		return errors.New("ci.worker_command_invalid")
	}
}
