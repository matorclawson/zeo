.properties.work_ledger_admission = {"$ref":"#/$defs/work_ledger_admission"} |
."$defs".work_ledger_admission = {
 "type":"object", "additionalProperties":false, "required":["schema","scope","verbs"],
 "properties":{
  "schema":{"const":"zeo.work-ledger-admission/v1"},
  "scope":{"$ref":"#/$defs/work_ledger_scope"},
  "verbs":{"type":"array","minItems":1,"maxItems":10,"uniqueItems":true,"items":{"enum":["open","transition","claim","bind","say","ask","rule","find","distill","close"]}}
 }
} |
."$defs".work_ledger_scope = {
 "type":"object","additionalProperties":false,
 "required":["organization","project","stream","number","work_repository","record_repository","issues"],
 "properties":{
  "organization":{"type":"string","pattern":"^[A-Za-z0-9][A-Za-z0-9_.:-]{0,127}$"},
  "project":{"type":"string","maxLength":64,"pattern":"^[a-z0-9]+(?:-[a-z0-9]+)*$"},
  "stream":{"type":"string","maxLength":64,"pattern":"^[a-z0-9]+(?:-[a-z0-9]+)*$"},
  "number":{"type":"integer","minimum":1,"maximum":999999},
  "work_repository":{"type":"string","pattern":"^[A-Za-z0-9][A-Za-z0-9_.-]{0,127}/[A-Za-z0-9][A-Za-z0-9_.-]{0,127}$"},
  "record_repository":{"type":"string","pattern":"^[A-Za-z0-9][A-Za-z0-9_.-]{0,127}/[A-Za-z0-9][A-Za-z0-9_.-]{0,127}$"},
  "issues":{"type":"array","minItems":1,"maxItems":128,"uniqueItems":true,"items":{"type":"integer","minimum":1}}
 }
}
