Prepared head e5f75e4f5159aa629a9ebd179037365ab2e09882, not yet qualified/published.
Includes prior ae845935 request/socket changes plus exact Architect grant6c2fdc8f,
read provenance2eb1eb5a, durableaudit test3146bde9 anddocse5f75e4f.

RulingAdmission pins complete requestScope/contentdigest andQuestionID. It is an
optional omitempty WorkPacket field, preserving old serialized packets. Validation
requires canonical v2 @organization topology and OwnerSeatarchitect; rejects
operator/project/legacy/foreignorganization grants. Exact-bound callback uses
existing guarded canonical session, binding/provider equality and held ownership,
compares exact request/question, supplies copiedcanonicalgrant+recheck. No change
to normal project ledger grant. Source grant doesnot prove actual request existence;
the future answer writer must check its kind/openquestion before durableintent.

Architect ledger reads may use the canonical ruling grant when no normal project
grant exists, within its organization/recordrepository. LedgerReader/ReadIdentity
retain optional full RulingAdmission in durableaudit. Audit validatesarchitectseat,
requestscope==readerLane,grantshape; deepcopies issue lists. Oldaudits unchangedwhen
field absent. Service forwards onlycanonicalgrant. Tests exercise exactselectors,
provider/binding/capsule/subject/closed-session refusals, restrictedrole/topology,
readscope,grantcopy, durableaudit/readback andinvalidprovenancerefusal.

No ledger.rule method enabled, answerrecord generated, grantinstalledlive orprovider
called. Nextanswer work must preserve existingRULINGcorpusshape/numbering/relationships
and atomic answer+SOW receipt closure. Current single-record transaction requires
extension/recovery before that coupledchange can be implemented honestly.
Full717719scope including otherkinds/queries/mirrors/distillation/reusableindexes/
operational/nativewindows remainsincomplete. Existingzeocidelegation persists.
