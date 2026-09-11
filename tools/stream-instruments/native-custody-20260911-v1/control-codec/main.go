// PROVES: exact native controller frame and log bindings using the production codec.
// PAID-FAILURE: RULING-436 and native-worker SOW-16 producer versus consumer boundary.
// proven-at: UNPROVEN; requires isolated controls against the recorded runtime source.
package main

import (
	"bytes"
	"encoding/json"
	"errors"
	"flag"
	"fmt"
	"io"
	"os"

	"github.com/zeroemployeeorg/zero-employee/internal/nativecontroller"
	"github.com/zeroemployeeorg/zero-employee/internal/operator"
)

func readBounded(path string, limit int64) ([]byte, error) {
	f, err := os.Open(path)
	if err != nil {
		return nil, err
	}
	defer f.Close()
	i, err := f.Stat()
	if err != nil || !i.Mode().IsRegular() || i.Size() > limit {
		return nil, errors.New("regular bounded input required")
	}
	b, err := io.ReadAll(io.LimitReader(f, limit+1))
	if int64(len(b)) > limit {
		return nil, errors.New("input limit exceeded")
	}
	return b, err
}

func request(path string) (nativecontroller.Request, error) {
	var r nativecontroller.Request
	b, err := readBounded(path, operator.MaxFrameBytes)
	if err != nil {
		return r, err
	}
	if err = operator.Decode(b, &r); err != nil {
		return r, err
	}
	return r, r.Validate()
}

func encode(r nativecontroller.Request, source []byte) ([]byte, error) {
	if err := r.Validate(); err != nil {
		return nil, err
	}
	if int64(len(source)) != r.SourceBytes || (r.Action == "run" && nativecontroller.Digest(source) != r.SourceSHA256) {
		return nil, errors.New("source size or digest differs")
	}
	var b bytes.Buffer
	if err := nativecontroller.WriteJSON(&b, r); err != nil {
		return nil, err
	}
	b.Write(source)
	return b.Bytes(), nil
}

func decode(r nativecontroller.Request, response []byte) (nativecontroller.Outcome, []byte, error) {
	var o nativecontroller.Outcome
	if err := r.Validate(); err != nil {
		return o, nil, err
	}
	b := bytes.NewReader(response)
	if err := nativecontroller.ReadJSON(b, &o); err != nil {
		return o, nil, err
	}
	if err := o.Validate(r); err != nil {
		return o, nil, err
	}
	if int64(b.Len()) != o.LogBytes {
		return o, nil, errors.New("response log length or trailing bytes differ")
	}
	log, err := io.ReadAll(b)
	if err != nil || nativecontroller.Digest(log) != o.LogSHA256 {
		return o, nil, errors.New("response log digest differs")
	}
	return o, log, nil
}

// Exclusive outputs refuse an accidental replay; no existing evidence is replaced.
// Partial writes remain diagnostic artifacts, never successful output.
func exclusive(path string, b []byte) error {
	f, err := os.OpenFile(path, os.O_WRONLY|os.O_CREATE|os.O_EXCL, 0600)
	if err != nil {
		return err
	}
	_, err = f.Write(b)
	if err == nil {
		err = f.Sync()
	}
	closeErr := f.Close()
	if err != nil {
		return err
	}
	return closeErr
}

func run(args []string, stdout io.Writer) error {
	if len(args) == 0 {
		return errors.New("usage: control-codec <frame|decode|canonical-config> options")
	}
	f := flag.NewFlagSet(args[0], flag.ContinueOnError)
	f.SetOutput(io.Discard)
	rpath := f.String("request", "", "strict unframed Request JSON")
	sourcePath := f.String("source", "", "run source bundle only")
	responsePath := f.String("response", "", "raw complete controller response")
	out := f.String("out", "", "new output file")
	logOut := f.String("log-out", "", "new decoded log file")
	configPath := f.String("config", "", "strict Config JSON")
	transportExit := f.Int("transport-exit", -1, "recorded SSH exit status; zero required for decode")
	if err := f.Parse(args[1:]); err != nil {
		return err
	}
	if f.NArg() != 0 || *out == "" {
		return errors.New("output and named options required")
	}
	if args[0] == "canonical-config" {
		if *configPath == "" || *rpath != "" || *sourcePath != "" || *responsePath != "" || *logOut != "" || *transportExit != -1 {
			return errors.New("config options invalid")
		}
		b, err := readBounded(*configPath, operator.MaxFrameBytes)
		if err != nil {
			return err
		}
		var c nativecontroller.Config
		if err = operator.Decode(b, &c); err != nil {
			return err
		}
		if err = c.Validate(); err != nil {
			return err
		}
		b, err = json.Marshal(c)
		if err != nil {
			return err
		}
		if err = exclusive(*out, b); err != nil {
			return err
		}
		return json.NewEncoder(stdout).Encode(map[string]string{"config_sha256": nativecontroller.Digest(b), "policy_sha256": nativecontroller.ObjectDigest(c.Policy)})
	}
	if *configPath != "" || *rpath == "" {
		return errors.New("request options invalid")
	}
	r, err := request(*rpath)
	if err != nil {
		return err
	}
	switch args[0] {
	case "frame":
		if *responsePath != "" || *logOut != "" || *transportExit != -1 || (r.Action == "run") != (*sourcePath != "") {
			return errors.New("frame options invalid")
		}
		var source []byte
		if *sourcePath != "" {
			source, err = readBounded(*sourcePath, nativecontroller.MaxSourceBytes)
			if err != nil {
				return err
			}
		}
		b, err := encode(r, source)
		if err != nil {
			return err
		}
		return exclusive(*out, b)
	case "decode":
		if *transportExit != 0 {
			return errors.New("transport exit absent or nonzero; outcome UNKNOWN")
		}
		if *sourcePath != "" || *responsePath == "" || *logOut == "" || *out == *logOut {
			return errors.New("decode options invalid")
		}
		b, err := readBounded(*responsePath, nativecontroller.MaxLogBytes+operator.MaxFrameBytes+4)
		if err != nil {
			return err
		}
		o, log, err := decode(r, b)
		if err != nil {
			return err
		}
		// The result is published last. A log alone is never a decoded verdict.
		if err = exclusive(*logOut, log); err != nil {
			return err
		}
		b, err = json.Marshal(o)
		if err != nil {
			return err
		}
		return exclusive(*out, append(b, '\n'))
	default:
		return errors.New("unknown action")
	}
}

func main() {
	if err := run(os.Args[1:], os.Stdout); err != nil {
		fmt.Fprintln(os.Stderr, err)
		os.Exit(1)
	}
}
