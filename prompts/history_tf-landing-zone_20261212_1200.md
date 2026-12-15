# Session History Refined Prompts
# Date: 2026-12-12

## 1. Module Implementation Strategy
**Original**: "want to ask agent to implement @src/modules/connectivity/vpn_gateway\ module, what's the recommended way to be specific and concise"
**Refined**: "Provide a specific and concise prompt template for implementing a Terraform module at `src/modules/connectivity/vpn_gateway`. Ensure the template addresses naming, tagging, and architectural constraints defined in `CLAUDE.md`."

## 2. Generalizing the Template
**Original**: "will this work on any resource besides vpn since the \"Task: ... the vpn_gateway module .../vpn_gateway\""
**Refined**: "Generalize the module implementation prompt to be resource-agnostic. Include a 'Zone' variable (Platform or Workload) to ensure the agent correctly applies architectural rules (e.g., Zone Separation) regardless of the specific resource type."

## 3. Contextual Optimization (Zone Logic)
**Original**: "can you future optimize template to have in it context if its 1. implmenting platform or 2. implementing workload? either as a follow-up for the agent to ask or a variable to specify platform or workload"
**Refined**: "Optimize the module implementation template by adding a 'Zone' parameter. Define logic where 'Platform' indicates foundational infrastructure and 'Workload' enforces the critical rule that Workload modules must only consume Platform outputs and never modify Platform resources."

## 4. Tooling and Automation
**Original**: "create a command and skill for the module template in the project's appropriate .claude path"
**Refined**: "Create a command and a skill within the `.claude` directory to automate the module implementation workflow. The command should provide the structured prompt template, and the skill should define a step-by-step execution plan (Requirement Gathering -> Architecture Check -> Common Logic -> Drafting -> Verification)."
