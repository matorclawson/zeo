.id = "ci-review-b3aadce1-v1"
| .repository_path = "/Users/rodbot/code/zeroemployeeorg/zero-employee-r31c-retention-20260923"
| .commands |= map(
    gsub("RELEASE_BASE=f7cd7df654b24b11aa1bd02cf26a2ef2f2693f9e"; "RELEASE_BASE=e0892043629e0d9c1043cea45c1e8937401306ab")
    | gsub("TestServerFailureClasses\\|"; "TestServerRetentionEvictsOldestUnreferencedAndRecords|TestServerRetentionRefusesWhenOptedOutOrNothingEvictable|TestServerRetentionReleasesSupersededBaseAndKeepsItsHistory|TestFreezeServerSourceIsThin|TestFreezeUsesPersistentMirrorIncrementally|TestConcurrentInitialServerChecksCreateOneProviderRun|TestPreAdmissionFailureInvalidatesExistingSuccess|TestServerFailureClasses|")
    | gsub("TestWorkerPhaseDeadlineBlocksWithPhaseNamed\\|"; "TestEvictRequestMovesWholeRequestAndSkipsLiveRuns|TestEvictionOrderOldestFirstSkippingLive|TestAppendEventIsAppendOnly|TestWorkerPhaseDeadlineBlocksWithPhaseNamed|")
  )
