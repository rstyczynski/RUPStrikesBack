# Downstream regression grouping

The originating policy audits regression groups against requirements, risks,
dependencies, environmental prerequisites, cost and overlap before
construction. The design reconciles the plan's test levels and scope with
the exact checks, distinguishes quick development feedback from final
qualification and identifies when affected checks must run again.

Two later sprints demonstrate the grouping. The complete component registry
is split between the new-code and regression manifests. The selections share
no assertions and together cover the approved component. Gate order, evidence
and cleanup still apply. The test runner can list and validate exact
selections before it prepares fixtures. Each project owns those selectors,
fixtures and native execution.
