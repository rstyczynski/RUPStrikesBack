# YOLO speed and time limit

The maintainer requested this shared change after observing the manager's
blanket YOLO time limit in a downstream sprint. The originating method
revision was the published 2.6.1 commit
`54556d07243e0d6a71c5bd598e47136d7b8e14a0`.

| ID | Classification | Accepted behavior | Verification |
|----|----------------|-------------------|--------------|
| YSL-1 | PATCH | Remove the manager's blanket time limit and resolve the documented Speed profile | Manager displays the chosen profile. Existing YOLO entries without a speed resolve to NORMAL. |
| YSL-2 | MINOR | Persist Speed when configuring YOLO. FAST and NORMAL default to unit tests and omit regression. DETAILED supports regression. | Inspect creation, execution and migration rules together. Existing explicitly recorded coverage remains binding. |
| YSL-3 | MINOR | Add an optional elapsed-time limit to sprint configuration and the finalizer | Check validation, one deadline across attempts, capped broker calls and a resumable state on expiry. |

YSL-1 and YSL-2 share the profile definition. YSL-3 applies at any speed.
The [2.7.0 release plan](../releases/2.7.0.md) records the approval and
verification. See [RSB-26](../../RSB_BACKLOG.md#rsb-26-configure-yolo-speed-and-elapsed-time).
