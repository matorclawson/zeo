def settings:
  with_entries(select(.key | IN("allow_merge_commit", "allow_squash_merge", "allow_rebase_merge", "allow_auto_merge", "delete_branch_on_merge", "allow_update_branch", "web_commit_signoff_required", "has_issues", "has_projects", "has_wiki", "has_discussions", "squash_merge_commit_title", "squash_merge_commit_message", "merge_commit_title", "merge_commit_message", "use_squash_pr_title_as_default")));
def ruleset:
  {name, target, enforcement, bypass_actors:(.bypass_actors // []), conditions,
   rules:(.rules|map(if .type=="pull_request" then
     .parameters=({required_reviewers:[],require_extra_approval_for_unattributed_changes:true,
       dismissal_restriction:{enabled:false,allowed_actors:[]}} + .parameters)
     else . end))};
def comparable:
  if type=="object" and has("rules") and has("enforcement") and has("target")
  then ruleset else . end;
def actors:
  {users:[.users[]?.login], teams:[.teams[]?.slug], apps:[.apps[]?.slug]};
def reviews:
  if . == null then null else
    {dismiss_stale_reviews, require_code_owner_reviews, required_approving_review_count,
     require_last_push_approval:(.require_last_push_approval // false)}
    + (if .dismissal_restrictions != null then {dismissal_restrictions:(.dismissal_restrictions | actors)} else {} end)
    + (if .bypass_pull_request_allowances != null then {bypass_pull_request_allowances:(.bypass_pull_request_allowances | actors)} else {} end)
  end;
def protection:
  . as $raw | {required_status_checks:(if .required_status_checks == null then null else
      {strict:.required_status_checks.strict,
       checks:[.required_status_checks.checks[]? | {context, app_id:(.app_id // -1)}]} end),
   enforce_admins:(.enforce_admins.enabled // false),
   required_pull_request_reviews:(.required_pull_request_reviews | reviews),
   restrictions:(if .restrictions == null then null else (.restrictions | actors) end)}
  + (reduce ["required_linear_history", "allow_force_pushes", "allow_deletions", "block_creations", "required_conversation_resolution", "lock_branch", "allow_fork_syncing"][] as $k
       ({}; if $raw | has($k) then .[$k] = ($raw[$k].enabled // false) else . end))
  ;
