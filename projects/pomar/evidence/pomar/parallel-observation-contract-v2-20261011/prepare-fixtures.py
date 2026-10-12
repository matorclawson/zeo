"""Prepare documentary observation fixtures; does not contact a manager."""
from pathlib import Path
import copy
import hashlib
import json

HERE = Path(__file__).resolve().parent
OLD = HERE.parent / 'parallel-admission-20261011'

def canonical(value):
    return json.dumps(value, sort_keys=True, separators=(',', ':'), ensure_ascii=True).encode()

def digest(value):
    return 'sha256:' + hashlib.sha256(canonical(value)).hexdigest()

def write(name, value):
    path = HERE / name
    path.write_text(json.dumps(value, indent=2) + '\n')
    return path

cap_old = json.loads((OLD / 'capacity-v2-proposal.fixture.json').read_text())
queue_old = json.loads((OLD / 'queue-v1-proposal.fixture.json').read_text())
policy = {
    'revision': 2,
    'purpose': 'PROPOSAL_NOT_INSTALLED',
    'max_bytes': 1048576, 'max_hosts': 32, 'max_jobs_per_page': 256,
    'max_identifier_bytes': 128, 'maximum_counter': 9007199254740991,
    'maximum_sample_age_ms': 15000, 'uncertainty_escalation_ms': 900000,
    'class_ceilings': {'ci-profrod-site': 2, 'ci-zero-employee': 2},
    'managed_eng': {'cpu_millicores': 8000, 'memory_bytes': 21474836480,
                    'disk_bytes': 214748364800},
    'disk_floor': {'minimum_free_bytes': 34359738368,
                   'minimum_free_fraction_bps': 1500},
    'reason_enum': ['CPU_BUDGET', 'MEMORY_BUDGET', 'DISK_BUDGET', 'DISK_FLOOR',
        'PRESSURE', 'CLASS_LIMIT', 'SEAT_SHARE', 'HOST_UNAVAILABLE',
        'CAPABILITY_MISMATCH', 'POLICY_CHANGED', 'NATIVE_COVERAGE_UNKNOWN',
        'METADATA_STORAGE', 'CUSTODY_UNRESOLVED'],
    'action_availability_enum': ['AVAILABLE', 'PROPOSED_NOT_AVAILABLE', 'UNAVAILABLE'],
    'fairness': {'initial_equal_weight': 1, 'coverage': 'NOT_IMPLEMENTED',
        'minimum_vector_kind': 'PER_CLASS_ONLY_COMPONENT_FLOOR_IS_NOT_EXECUTABLE',
        'remainder': 'PERSISTED_SEAT_ORDER_WITH_CARRIED_CURSOR'},
}
policy_bytes = canonical(policy)
(HERE / 'policy.canonical.json').write_bytes(policy_bytes)
policy_hash = digest(policy)
old_policy = copy.deepcopy(policy)
old_policy['revision'] = 1
old_policy['class_ceilings']['ci-profrod-site'] = 1
old_hash = digest(old_policy)
write('historical-policy.fixture.json', old_policy)

authority = {'authority_id': 'fixture-pomar-placement',
    'exporter_id': 'fixture-owner-exporter', 'exporter_incarnation': 2}
observer = {'scope_id': 'fixture-admitted-org-observer',
    'seat_bindings': ['another-seat', 'pomar', 'profrod', 'zeo-rt'],
    'membership_coverage': 'COMPLETE_FOR_AUTHORIZED_FIXTURE_SCOPE'}
bindings = {
    'ENG-UK-0006': {'manager_id': 'fixture-eng-manager',
        'manager_incarnation': 2, 'policy_digest': policy_hash},
    'matormini': {'manager_id': 'fixture-mat-manager',
        'manager_incarnation': 2, 'policy_digest': policy_hash},
}
hosts = copy.deepcopy(cap_old['hosts'])
for host in hosts:
    node = host['node_id']
    for key in ['manager_incarnation', 'policy_revision']:
        host.pop(key, None)
    host['current_binding'] = bindings[node]
    host['binding_coverage'] = 'SYNTHETIC_ADMITTED_CATALOGUE_ONLY'
    host['sample_age_ms_at_cut'] = 1000 if node == 'ENG-UK-0006' else None
    host['sample_coverage'] = 'COMPLETE' if node == 'ENG-UK-0006' else 'UNKNOWN'
    host['disk_floor'] = dict(policy['disk_floor'],
        filesystem_total_bytes=1099511627776 if node == 'ENG-UK-0006' else None,
        effective_floor_bytes=164926744167 if node == 'ENG-UK-0006' else None,
        observed_free_bytes=375809638400 if node == 'ENG-UK-0006' else None,
        coverage='COMPLETE' if node == 'ENG-UK-0006' else 'UNKNOWN')
    host['pressure'] = dict(host.get('pressure', {}), sample_age_ms_at_cut=1000) if node == 'ENG-UK-0006' else None
    if host['pressure']:
        host['pressure'].pop('sample_age_seconds', None)
    if node == 'ENG-UK-0006':
        host['fairness_coverage'] = 'NOT_IMPLEMENTED'
    else:
        host['coverage'] = 'UNKNOWN_HOST_RESOURCES_KNOWN_RETAINED_SUBTOTAL'
        host.pop('wait_reasons', None)

def failed(resource, node, demand=None, available=None, since='2026-10-11T05:30:00Z'):
    return {'resource': resource, 'host': node, 'since': since,
        'clock_id': 'fixture-owner-retained-receiver-clock-1',
        'occurrence_id': 'fixture-' + resource.lower() + '-' + node,
        'demand': demand, 'available': available,
        'deficit': demand - available if demand is not None and available is not None else None}

jobs = copy.deepcopy(queue_old['jobs'])
for index, job in enumerate(jobs):
    node = job['host']
    job['revision'] = 1
    job['placement_epoch'] = 1 if node else None
    job['timestamp_clock_id'] = 'fixture-owner-retained-receiver-clock-1'
    job['submitted_at'] = '2026-10-11T05:10:00Z'
    job['reserved_at'] = '2026-10-11T05:11:00Z' if node else None
    job['dispatch_intent_at'] = '2026-10-11T05:12:00Z' if node else None
    job['last_progress_at'] = '2026-10-11T05:14:00Z' if node else None
    job['terminal_at'] = job['released_at'] = None
    job['reconciliation_state'] = 'NONE'
    job['reserved_vector'] = copy.deepcopy(job.get('demand')) if node else None
    job['current_binding'] = bindings[node] if node else None
    job['allocation_binding'] = dict(bindings[node], placement_epoch=1) if node else None
    job['host_selection'] = {
        'catalogue_hosts': ['ENG-UK-0006', 'matormini'],
        'catalogue_coverage': 'COMPLETE_FOR_AUTHORIZED_FIXTURE_SCOPE',
        'eligible_hosts': ['ENG-UK-0006'], 'eligibility_unknown_hosts': ['matormini'],
        'evaluation_coverage': 'COMPLETE_WITH_UNKNOWN_PREDICATES',
        'considered_hosts': [
            {'node_id': 'ENG-UK-0006', 'current_binding': bindings['ENG-UK-0006'],
             'outcome': 'SELECTED' if node == 'ENG-UK-0006' else 'NOT_SELECTED', 'failures': []},
            {'node_id': 'matormini', 'current_binding': bindings['matormini'],
             'outcome': 'UNKNOWN', 'failures': [failed('HOST_UNAVAILABLE', 'matormini')]},
        ]}
    job['wait_reasons'] = []

third = jobs[2]
third['wait_reasons'] = [
    failed('CPU_BUDGET', 'ENG-UK-0006', 4000, 2000),
    failed('MEMORY_BUDGET', 'ENG-UK-0006', 6757023744, 5813305344),
    failed('HOST_UNAVAILABLE', 'matormini')]
third['host_selection']['considered_hosts'][0].update(
    outcome='REFUSED', failures=third['wait_reasons'][:2])

uncertain = jobs[3]
retained = {'cpu_millicores': 4000, 'memory_bytes': 6757023744,
            'disk_bytes': 13958643712}
uncertain['class'] = 'ci-zero-employee'
uncertain['demand'] = copy.deepcopy(retained)
uncertain['reserved_vector'] = copy.deepcopy(retained)
uncertain['coverage'] = 'KNOWN_RETAINED_VECTOR_UNKNOWN_EXTERNAL_CUSTODY'
uncertain['allocation_binding'] = {
    'manager_id': 'fixture-mat-manager', 'manager_incarnation': 1,
    'policy_digest': old_hash, 'placement_epoch': 1}
uncertain['reconciliation_state'] = 'RECONCILIATION_REQUIRED'
uncertain['uncertainty_origin_at'] = '2026-10-11T05:15:00Z'
uncertain['reconciliation_required_at'] = '2026-10-11T05:30:00Z'
uncertain['action'] = {
    'kind': 'pomar.placement-reconciliation/v1', 'producer': 'pomar',
    'action_owner': 'OPERATOR', 'availability': 'PROPOSED_NOT_AVAILABLE',
    'packet_id': None, 'packet_digest': None,
    'origin_at': '2026-10-11T05:15:00Z',
    'origin_clock_id': 'fixture-owner-retained-receiver-clock-1',
    'deadline_at': '2026-10-11T05:30:00Z', 'deadline_ms': 900000,
    'allocation_binding': copy.deepcopy(uncertain['allocation_binding'])}
uncertain['wait_reasons'] = [failed('CUSTODY_UNRESOLVED', 'matormini', since='2026-10-11T05:15:00Z')]
uncertain['host_selection']['eligible_hosts'] = []
uncertain['host_selection']['evaluation_coverage'] = 'HISTORICAL_SELECTION_CURRENT_PLACEMENT_HELD'
uncertain['host_selection']['considered_hosts'][0]['outcome'] = 'NOT_RECONSIDERED_CUSTODY_HELD'
uncertain['host_selection']['considered_hosts'][1]['outcome'] = 'HISTORICAL_ALLOCATION_UNRESOLVED'
hosts[1]['known_charged_subtotal'] = copy.deepcopy(retained)
hosts[1]['known_allocation_ids'] = [uncertain['allocation_id']]
hosts[1]['retained_membership_coverage'] = 'UNKNOWN_MAY_HAVE_OTHER_CLAIMS'
# Full resource totals/free stay null despite the explicit known retained vector.

preimage = {'authority': authority, 'observer_scope': observer, 'policy_digest': policy_hash,
    'snapshot_id': 'fixture-sow54-cut-42', 'snapshot_sequence': 42,
    'hosts': hosts, 'jobs': jobs}
write('cut-preimage.fixture.json', preimage)
cut_hash = digest(preimage)
common = {'purpose': 'CONTRACT_FIXTURE_ONLY_NOT_LIVE_ENDPOINT',
    'packet_revision': 2, 'authority': authority, 'observer_scope': observer,
    'policy_digest': policy_hash, 'snapshot_id': preimage['snapshot_id'],
    'snapshot_sequence': 42, 'cut_digest': cut_hash,
    'fixture_owner_cut_at': '2026-10-11T05:31:00Z'}
capacity = dict(common, schema='pomar.capacity/v2',
    coverage={'host_inventory': 'COMPLETE_FOR_AUTHORIZED_FIXTURE_SCOPE',
              'resource_vectors': 'PARTIAL'}, hosts=hosts)
write('capacity-v2.fixture.json', capacity)
for page_index in range(2):
    queue = dict(common, schema='pomar.queue/v1',
        coverage={'membership': 'COMPLETE_CUT_PARTIAL_PAGE', 'resource_vectors': 'PARTIAL'},
        jobs=jobs[page_index*2:page_index*2+2],
        pagination={'page_index': page_index, 'page_size': 2, 'total_rows': 4,
            'current_cursor': None if page_index == 0 else 'fixture-cut42-scope1-next-page1',
            'next_cursor': 'fixture-cut42-scope1-next-page1' if page_index == 0 else None,
            'exhausted': page_index == 1, 'membership_coverage': 'COMPLETE_CUT'})
    write('queue-v1-page' + str(page_index) + '.fixture.json', queue)

scenarios = {
    'purpose': 'PROJECTION_CONTRACT_EXAMPLES_NOT_PRODUCTION_TEST_RESULTS',
    'cases': [
        {'name': 'partial-page', 'responses': ['capacity-v2.fixture.json','queue-v1-page0.fixture.json'],
         'expected': 'queue membership count UNKNOWN; partial observed2; host ENG vectors usable if authenticated/fresh, mat totals/free UNKNOWN'},
        {'name': 'complete-membership-partial-resource', 'responses': ['queue-v1-page0.fixture.json','queue-v1-page1.fixture.json'],
         'expected': '4 unique jobs countable; mat known subtotal explicit, host complete reserved/free remains UNKNOWN'},
        {'name': 'same-sequence-replay', 'response': 'queue-v1-page0.fixture.json',
         'repeat_after_ms': 16000, 'expected': 'idempotent, NO refreshed receiver contact/progress/sample freshness'},
        {'name': 'same-sequence-conflict', 'response': 'queue-v1-page0.fixture.json',
         'mutation': {'path': 'jobs[0].reserved_vector.cpu_millicores','value': 9999},
         'expected': 'CONFLICT, retain previous valid evidence; never accept altered budget'},
        {'name': 'old-sequence', 'mutation': {'path':'snapshot_sequence','value':41},
         'expected':'cannot replace current42 evidence or refresh contact'},
        {'name': 'predecessor-exporter', 'mutation': {'path':'authority.exporter_incarnation','value':1},
         'expected':'historical-only, no current replacement/effect authority'},
        {'name': 'different-observer-page', 'mutation': {'path':'observer_scope.scope_id','value':'another-scope'},
         'expected':'scope/cursor/cut conflict, cannot assemble the queue'},
        {'name': 'duplicate-distinct-page-row', 'mutation': {'path':'page1.jobs[0]','copy':'page0.jobs[0]'},
         'expected':'reject cut membership, retain healthy last evidence, no zero conversion'},
        {'name': 'metadata-exhaustion', 'resource':'METADATA_STORAGE','host':'ENG-UK-0006',
         'demand_bytes':16384,'available_bytes':0,'deficit_bytes':16384,
         'expected':'refuse NEW placement; preserve incumbent and UNKNOWN reservations'},
        {'name': 'overdue-uncertainty', 'job':'fixture-uncertain',
         'expected':'UNKNOWN + RECONCILIATION_REQUIRED, explicit retained4000/6757023744/13958643712; no release/replay; action not runnable'},
        {'name':'fairness-N3-remainder','budget_cpu_millicores':8000,'N':3,
         'shares':[2667,2667,2666],'next_remainder_cursor':2,
         'expected':'sum8000; next fairness round carries cursor, no extra name/requests create shares'},
        {'name':'fairness-N4-minimum','N':4,'memory_share_bytes':5368709120,
         'minimum_actual_class_memory_bytes':6757023744,
         'expected':'fair feasible whole-job rotation; no simultaneous minimum guarantee'},
    ]}
write('projection-scenarios.fixture.json', scenarios)

# Meaningful consistency assertions on this packet, not software acceptance claims.
assert capacity['snapshot_sequence'] == 42 and isinstance(authority['exporter_incarnation'], int)
for key in ['cpu_millicores','memory_bytes','disk_bytes']:
    assert hosts[0]['managed_total'][key]-hosts[0]['reserved'][key]==hosts[0]['free'][key]
    assert sum(j['reserved_vector'][key] for j in jobs if j['host']=='ENG-UK-0006')==hosts[0]['reserved'][key]
    assert uncertain['reserved_vector'][key]==hosts[1]['known_charged_subtotal'][key]
assert uncertain['reconciliation_state']=='RECONCILIATION_REQUIRED'
assert uncertain['action']['availability']=='PROPOSED_NOT_AVAILABLE'
assert uncertain['current_binding']['manager_incarnation']!=uncertain['allocation_binding']['manager_incarnation']
assert hosts[1]['reserved'] is None and hosts[1]['free'] is None
assert 60000 + uncertain['action']['deadline_ms'] == 960000
assert third['wait_reasons'][1]['deficit']==943718400
assert (1099511627776*1500+9999)//10000==hosts[0]['disk_floor']['effective_floor_bytes']
assert sum(scenarios['cases'][-2]['shares'])==8000
assert digest(json.loads((HERE/'cut-preimage.fixture.json').read_text()))==cut_hash
for path in HERE.glob('*.fixture.json'):
    assert path.stat().st_size<1048576
write('validation-receipt.json', {'kind':'DOCUMENTARY_CONSISTENCY_ONLY',
    'result':'PASS','policy_digest':policy_hash,'cut_digest':cut_hash,
    'checks':['integer epochs','ENG all three vector sums/free','explicit unknown retained vector/subtotal',
        'overdue UNKNOWN escalation','historical/current manager mismatch retained','mat free remains unknown',
        'exact memory deficit','rounded-up disk floor','N3 shares sum','cut commitment','bounded JSON parse'],
    'live_endpoint_or_parallel_execution_tested':False})
print('Prepared packet revision2, documentary consistency PASS; no live request')
