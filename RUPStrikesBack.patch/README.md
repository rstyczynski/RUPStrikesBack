# Project-owned RUP Strikes Back patch

Create `RUPStrikesBack.patch/` in the root of your project, alongside the
`RUPStrikesBack/` submodule, when you have local method changes to try or
keep. Record adopted rules in `RUPStrikesBack.patch/RUP_patch.md`. Describe
which shared rule each change refines and where the change applies. Record
your durable writing and presentation choices in
`RUPStrikesBack.patch/USER_PREFERENCES.md`. Existing projects can keep their
root `RUP_patch.md` entry point.

To propose an improvement to the shared method, invoke `$rup-register-patch`
from the project root and identify the files or sections to submit. You can
review the proposal locally before submitting it upstream. Follow the
[contribution guide](../CONTRIBUTING.md) for proposal intake and review.

For setup or a version change, use the [bootstrap prompt](../bootstrap/BOOTSTRAP_PROMPT.md)
or the [upgrade guide](../UPGRADE.md).
