#!/usr/bin/env python3
# PROVES: an explicitly synthetic captured source has an exact grounded host interpretation.
# PAID-FAILURE: a saved transcript alone does not establish the understanding shown by the app.
# proven-at: candidate; no real business task or external effect is commissioned.
import hashlib,json,pathlib,socket,struct,sys,uuid
root = pathlib.Path.home() / ".local/share/zeo/operator-live-20260909"
def call(method, params):
    request_id = str(uuid.uuid4())
    frame = json.dumps({"api_version": 1, "request_id": request_id, "method": method, "params": params}).encode()
    with socket.socket(socket.AF_UNIX) as channel:
        channel.settimeout(40)
        channel.connect(str(root / "service/zeo.sock"))
        channel.sendall(struct.pack(">I", len(frame)) + frame)
        def read(n):
            data = b""
            while len(data) < n:
                part = channel.recv(n - len(data))
                assert part, "runtime channel ended before the reply"
                data += part
            return data
        n = struct.unpack(">I", read(4))[0]
        assert 0 < n <= 1 << 20
        reply = json.loads(read(n))
    assert reply["request_id"] == request_id and reply["api_version"] == 1
    if reply.get("error"):
        raise RuntimeError(json.dumps(reply["error"]))
    return reply["result"]

receipt = json.loads(pathlib.Path(sys.argv[1]).read_text())
source = receipt["transcript"].encode()
assert hashlib.sha256(source).hexdigest() == receipt["artifact_sha256"]
request = {"schema_version":1,"interpretation_id":"interpretation_synthetic20260909sow40","meeting_id":receipt["meeting_id"],"artifact_sha256":receipt["artifact_sha256"],"summary":{"text":"The synthetic recording mentions remembering the Windsor quotation.","source_spans":[{"start":0,"end":len(source)}]},"action_candidates":[{"schema_version":1,"action_id":"action_synthetic20260909sow40","meeting_id":receipt["meeting_id"],"source_spans":[{"start":0,"end":len(source)}],"proposed_outcome":"Prepare a Windsor quotation note for this synthetic qualification only.","proposed_project_id":"zero-employee","suggested_owner_seat":"principal","effect_class":"DRAFT_ONLY","state":"PROPOSED"}],"model_provenance":"Principal qualification interpretation of synthetic Daniel TTS; no real customer task","runtime_version":"fdcd841"}
result=call("meeting.interpretation.admit",request)
print(json.dumps({"request":request,"receipt":result},indent=2))
