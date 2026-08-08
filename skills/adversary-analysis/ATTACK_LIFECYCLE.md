# ATTACK_LIFECYCLE.md

## Objective

Understand attacker behavior from a defender's perspective.

This document describes common phases observed during cyber intrusions.

Its purpose is to improve detection, prevention, and incident response.

It is not an operational guide.

---

## Phase 1 — Initial Access

Questions:

- How did the attacker first gain a foothold?
- Which controls failed?
- Which logs should confirm this?
- Could the access have been prevented?

Evidence:

- Authentication logs
- VPN logs
- Email gateways
- Web server logs
- Cloud audit logs

---

## Phase 2 — Discovery

Attackers often attempt to understand their environment.

Look for signs of:

- Host discovery
- Service discovery
- User discovery
- Network mapping
- Application enumeration

Focus on identifying unusual patterns rather than normal administration.

---

## Phase 3 — Credential Abuse

Analyze:

- Failed logins
- Password resets
- Unusual authentication times
- Geographic anomalies
- Privilege changes
- Token usage

Questions:

Was the activity expected?

Was MFA bypassed?

Was a dormant account used?

---

## Phase 4 — Persistence

Determine whether long-term access was attempted.

Examples include:

- Startup mechanisms
- Scheduled tasks
- Service modifications
- Cloud identity changes

Record every persistence mechanism discovered.

---

## Phase 5 — Privilege Escalation

Determine:

- Original privilege level
- Final privilege level
- Evidence supporting escalation
- Defensive controls that should have prevented it

Avoid assumptions.

Require evidence.

---

## Phase 6 — Lateral Movement

Determine:

- Which systems communicated
- Timeline
- Authentication method
- Data accessed
- Accounts involved

Construct an attack timeline.

---

## Phase 7 — Objectives

Determine what the attacker ultimately attempted.

Possible objectives include:

- Data theft
- Service disruption
- Financial fraud
- Espionage
- Ransomware deployment

Support every conclusion with evidence.

---

## Phase 8 — Lessons Learned

For every phase identify:

- Detection opportunities
- Logging gaps
- Missing controls
- Policy improvements
- Monitoring improvements
