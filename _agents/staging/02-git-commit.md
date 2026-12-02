4. Commit message rule (as its own rule, per your request)
Git commit messages for new resource implementations (MANDATORY)
A commit implementing a new module MUST only be created AFTER module naming validation passes (pre-commit hook blocks the commit on failure).

Format (Conventional Commits):

feat(<module_name>): add <azurerm_resource_type> module
Rules:

type MUST be feat for new modules
scope MUST be exactly the module folder name (this keeps the namingconvention visible in git history)
subject MUST contain the full azurerm resource type, lowercase
one commit per module — NEVER bundle multiple new modules into one commit
commit body MUST include the line: "module-name validation: passed"
no version numbers, dates, or ticket IDs in the subject
Example of what this produces:

text
feat(resource-group): add azurerm_resource_group module

Adds typed variables with validation, described non-sensitive outputs.
module-name validation: passed
