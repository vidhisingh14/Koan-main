@echo off
setlocal EnableExtensions
cd /d "%~dp0"

rem ===========================================================================
rem  commit-history.bat
rem
rem  Builds the initial Koan git history as 55 small, themed commits instead of
rem  one 5,800-file dump. Commits are ordered bottom-up:
rem  scaffolding, contracts, backend, agents, frontend, scripts,
rem  research submission, then experiment results.
rem
rem  Usage, from the repo root:
rem    commit-history.bat        asks to confirm
rem    commit-history.bat -y     no prompt
rem
rem  This script only COMMITS. It never pushes and never deletes files.
rem
rem  STYLE NOTE - this is deliberately flat: no CALL, no GOTO, no labels.
rem  Each commit is three plain lines that read top to bottom.
rem
rem  A subroutine-based version hit a real cmd.exe trap worth remembering: an
rem  unquoted %~1 expanded INSIDE a parenthesised block. Subjects here carry a
rem  conventional-commit scope like feat(frontend), and that ")" closed the
rem  block early - "': was unexpected at this time." Quoting the argument, or
rem  avoiding blocks as this version does, both sidestep it.
rem
rem  The "git diff --cached --quiet ||" guard means a group that stages nothing
rem  is skipped rather than failing on an empty commit.
rem ===========================================================================

set "AUTO="
if /I "%~1"=="-y" set "AUTO=1"

git rev-parse --is-inside-work-tree >nul 2>&1 || (echo [ERROR] Not a git repository: "%CD%" & exit /b 1)
if not exist "koan-submission" (echo [ERROR] Run this from the repo root - koan-submission not found. & exit /b 1)

rem Refuse to touch a repo that already has history; this builds an initial
rem import, and resetting a populated index would be destructive.
git rev-parse --verify HEAD >nul 2>&1 && (echo [ERROR] This repository already has commits; commit-history.bat is for the initial import only. & exit /b 1)

echo.
echo   Koan - staged initial import
echo   ----------------------------
echo   Creates 55 themed commits on branch main.
echo   Files are never modified or deleted; only the git index is rebuilt.
echo.
if not defined AUTO set /p "GO=Proceed? [y/N] "
if not defined AUTO if /I not "%GO%"=="y" (echo Aborted. Nothing changed. & exit /b 0)
echo.

rem Start from an empty index so each commit contains only its own group.
git reset -q

rem ===========================================================================
echo == repository foundation ==

echo   [ 1/55] chore: add repository scaffolding and license
git add -- ".gitignore" "LICENSE" "commit-history.bat" >nul 2>&1
git diff --cached --quiet || git commit -q -m "chore: add repository scaffolding and license" -m "Ignore rules covering the Node, Python, Solidity and LaTeX workspaces, the project license, and the script that builds this history."

echo   [ 2/55] docs: add project overview and architecture diagram
git add -- "README.md" "Architecture.png" >nul 2>&1
git diff --cached --quiet || git commit -q -m "docs: add project overview and architecture diagram" -m "High-level description of the no-code DeFi workflow platform and how the frontend, backend and agent services fit together."

rem ===========================================================================
echo == contracts ==

echo   [ 3/55] feat(contracts): protocol interfaces
git add -- "contracts" >nul 2>&1
git diff --cached --quiet || git commit -q -m "feat(contracts): add DeFi protocol contract interfaces" -m "Reference Solidity interfaces for the protocols the workflow nodes target: Uniswap V3, Aave, Maker, Chainlink, Gnosis Safe, Governor Bravo, Timelock, Aragon, Snapshot and the Fusion escrow."

rem ===========================================================================
echo == backend ==

echo   [ 4/55] chore(backend): scaffold service
git add -- "backend/package.json" "backend/package-lock.json" "backend/tsconfig.json" "backend/.gitignore" "backend/.gitkeep" >nul 2>&1
git diff --cached --quiet || git commit -q -m "chore(backend): scaffold TypeScript execution service" -m "Package manifest and TypeScript compiler options for the workflow execution engine. Environment files are never committed; required variables are documented in README.md."

echo   [ 5/55] feat(backend): types, config, logging
git add -- "backend/src/types" "backend/src/utils" >nul 2>&1
git diff --cached --quiet || git commit -q -m "feat(backend): add shared types, config and logging utilities" -m "Common execution types plus configuration loading and structured logging used across the engine and node executors."

echo   [ 6/55] feat(backend): execution engine
git add -- "backend/src/engine" >nul 2>&1
git diff --cached --quiet || git commit -q -m "feat(backend): add workflow execution engine" -m "Orchestrates a node graph into an ordered execution plan, resolves inputs between connected nodes and streams progress to callers. Includes the generic engine used by dynamically registered node types."

echo   [ 7/55] feat(backend): swap and trading nodes
git add -- "backend/src/nodes/oneinch-quote-executor.ts" "backend/src/nodes/oneinch-swap-executor.ts" "backend/src/nodes/fusion-plus-executor.ts" "backend/src/nodes/fusion-swap-executor.ts" "backend/src/nodes/fusion-monad-bridge-executor.ts" "backend/src/nodes/limit-order-executor.ts" >nul 2>&1
git diff --cached --quiet || git commit -q -m "feat(backend): add swap and trading node executors" -m "1inch quote and swap execution via Pathfinder routing, Fusion gasless and MEV-protected swaps, the Fusion cross-chain Monad bridge, and limit order creation."

echo   [ 8/55] feat(backend): wallet, chain, token nodes
git add -- "backend/src/nodes/wallet-connector-executor.ts" "backend/src/nodes/chain-selector-executor.ts" "backend/src/nodes/token-selector-executor.ts" "backend/src/nodes/erc20-token-executor.ts" "backend/src/nodes/transaction-monitor-executor.ts" "backend/src/nodes/transaction-status-executor.ts" >nul 2>&1
git diff --cached --quiet || git commit -q -m "feat(backend): add wallet, chain and token infrastructure nodes" -m "Executors for the plumbing every workflow needs: wallet connection, network selection, token resolution, ERC20 interaction and transaction tracking."

echo   [ 9/55] feat(backend): analytics nodes
git add -- "backend/src/nodes/portfolio-api-executor.ts" "backend/src/nodes/price-impact-calculator-executor.ts" "backend/src/nodes/defi-dashboard-executor.ts" >nul 2>&1
git diff --cached --quiet || git commit -q -m "feat(backend): add portfolio and analytics node executors" -m "Portfolio position tracking, price impact estimation for a prospective swap, and the aggregated DeFi dashboard data source."

echo   [10/55] feat(backend): Avalanche ICM and L1 nodes
git add -- "backend/src/nodes/icm-sender-executor.ts" "backend/src/nodes/icm-receiver-executor.ts" "backend/src/nodes/l1-config-executor.ts" "backend/src/nodes/l1-simulator-deployer-executor.ts" >nul 2>&1
git diff --cached --quiet || git commit -q -m "feat(backend): add Avalanche ICM and L1 node executors" -m "Inter-chain messaging send and receive nodes plus L1 configuration and simulator deployment for cross-subnet workflows."

echo   [11/55] feat(backend): routes, HTLC, preview server
git add -- "backend/src/routes" "backend/src/services" "backend/src/preview-server.ts" >nul 2>&1
git diff --cached --quiet || git commit -q -m "feat(backend): add 1inch routes, HTLC service and preview server" -m "REST proxy for the 1inch API, hash time-locked contract handling for cross-chain swaps, and the sandbox server that hosts generated app previews."

echo   [12/55] feat(backend): server entry point
git add -- "backend/src/index.ts" >nul 2>&1
git diff --cached --quiet || git commit -q -m "feat(backend): add API server entry point" -m "Wires the HTTP API and WebSocket server together, registers every node executor with the engine and starts the service."

echo   [13/55] chore(backend): Docker and deployment
git add -- "backend/Dockerfile" "backend/docker-compose.yml" "backend/deploy.sh" >nul 2>&1
git diff --cached --quiet || git commit -q -m "chore(backend): add Docker and deployment configuration" -m "Container image, local compose stack and deployment helper for running the execution engine outside development."

echo   [14/55] docs(backend): README
git add -- "backend/README.md" >nul 2>&1
git diff --cached --quiet || git commit -q -m "docs(backend): add execution engine README" -m "Setup, environment variables and the node executor contract for contributors adding new node types."

rem ===========================================================================
echo == agents ==

echo   [15/55] chore(agents): scaffold Python service
git add -- "agents/pyproject.toml" "agents/requirements.txt" "agents/uv.lock" "agents/.gitignore" "agents/.cursorrules" >nul 2>&1
git diff --cached --quiet || git commit -q -m "chore(agents): scaffold Python agent service" -m "Project metadata, pinned dependency lock and the agent authoring rules for the natural-language workflow generator."

echo   [16/55] feat(agents): mapper and generator
git add -- "agents/src" >nul 2>&1
git diff --cached --quiet || git commit -q -m "feat(agents): add architecture mapping agent and workflow generator" -m "FastAPI service that turns a natural-language request into an executable node graph: the architecture mapper interprets intent, the generator emits node and edge definitions, and the backend client hands them to the execution engine."

echo   [17/55] test(agents): integration tests
git add -- "agents/test_integration.py" "agents/test_openai_integration.py" >nul 2>&1
git diff --cached --quiet || git commit -q -m "test(agents): add agent integration tests" -m "End-to-end checks that generated workflows are well-formed and that the model provider integration behaves as expected."

echo   [18/55] docs(agents): README
git add -- "agents/README.md" >nul 2>&1
git diff --cached --quiet || git commit -q -m "docs(agents): add agent service README" -m "Virtual environment setup with uv, required API keys and how to run the service locally."

rem ===========================================================================
echo == frontend ==

echo   [19/55] chore(frontend): scaffold Next.js app
git add -- "frontend/package.json" "frontend/package-lock.json" "frontend/pnpm-lock.yaml" "frontend/tsconfig.json" "frontend/next.config.mjs" "frontend/postcss.config.mjs" "frontend/tailwind.config.ts" "frontend/components.json" "frontend/.gitignore" >nul 2>&1
git diff --cached --quiet || git commit -q -m "chore(frontend): scaffold Next.js application" -m "Next.js, Tailwind and TypeScript configuration plus the shadcn/ui component registry settings."

echo   [20/55] feat(frontend): design system and UI primitives
git add -- "frontend/app/globals.css" "frontend/styles" "frontend/components/ui" "frontend/components/theme-provider.tsx" "frontend/lib/utils.ts" "frontend/hooks" "frontend/types" >nul 2>&1
git diff --cached --quiet || git commit -q -m "feat(frontend): add design system and UI primitives" -m "Global styling, theme provider, shared hooks, ambient wallet types and the shadcn/ui primitive set the builder is composed from."

echo   [21/55] feat(frontend): plugin system
git add -- "frontend/lib/plugin-system" >nul 2>&1
git diff --cached --quiet || git commit -q -m "feat(frontend): add plugin system core" -m "Plugin registry, connection validator, node templates and the client-side execution engine that lets node types be registered and versioned without touching the canvas."

echo   [22/55] feat(frontend): DeFi component library
git add -- "frontend/lib/components" >nul 2>&1
git diff --cached --quiet || git commit -q -m "feat(frontend): add reusable DeFi component library" -m "Typed building blocks for the swap interface, Fusion, Fusion+ and the Monad bridge, sharing a common base component contract."

echo   [23/55] feat(frontend): code generators and templates
git add -- "frontend/lib/code-generator.ts" "frontend/lib/workflow-code-generator.ts" "frontend/lib/oneinch-code-generator.ts" "frontend/lib/icm-code-generator.ts" "frontend/lib/templates.ts" "frontend/lib/unite-plugin-system.ts" >nul 2>&1
git diff --cached --quiet || git commit -q -m "feat(frontend): add workflow code generators and templates" -m "Turns a canvas graph into a deployable application: per-protocol generators for 1inch and ICM workflows, plus the prebuilt templates for swap, aggregator, bridge and portfolio apps."

echo   [24/55] feat(frontend): execution clients
git add -- "frontend/lib/execution-client.ts" "frontend/lib/code-execution-client.ts" "frontend/lib/workflow-execution-client.ts" >nul 2>&1
git diff --cached --quiet || git commit -q -m "feat(frontend): add backend execution clients" -m "WebSocket and HTTP clients that run workflows against the backend engine and stream per-node status back into the canvas."

echo   [25/55] feat(frontend): GitHub publishing
git add -- "frontend/lib/github-integration.ts" "frontend/lib/github-oauth.ts" "frontend/lib/github-publisher.ts" >nul 2>&1
git diff --cached --quiet || git commit -q -m "feat(frontend): add GitHub publishing integration" -m "OAuth flow and repository publisher that pushes a generated application to a new GitHub repository."

echo   [26/55] feat(frontend): Supabase persistence
git add -- "frontend/lib/supabase.ts" "frontend/scripts" >nul 2>&1
git diff --cached --quiet || git commit -q -m "feat(frontend): add Supabase client and database schema" -m "Persistence for saved projects, with the SQL used to provision the tables."

echo   [27/55] feat(frontend): canvas and node components
git add -- "frontend/components/flow-canvas.tsx" "frontend/components/enhanced-flow-canvas.tsx" "frontend/components/custom-nodes.tsx" "frontend/components/dynamic-node.tsx" "frontend/components/nodes" "frontend/components/enhanced-node-handles.tsx" "frontend/components/interactive-handles.tsx" "frontend/components/enhanced-canvas-interactions.tsx" "frontend/components/enhanced-node-templates.tsx" "frontend/components/component-palette.tsx" "frontend/components/flow-toolbar.tsx" "frontend/components/context-menus.tsx" "frontend/components/grid-background.tsx" "frontend/components/static-flow-preview.tsx" >nul 2>&1
git diff --cached --quiet || git commit -q -m "feat(frontend): add workflow canvas and node components" -m "The React Flow canvas itself: node renderers, connection handles, drag-and-drop palette, toolbar, context menus and the read-only graph preview."

echo   [28/55] feat(frontend): node configuration panels
git add -- "frontend/components/node-config-panel.tsx" "frontend/components/dynamic-node-config.tsx" "frontend/components/enhanced-node-config-panel.tsx" "frontend/components/enhanced-node-configuration.tsx" "frontend/components/floating-panel.tsx" >nul 2>&1
git diff --cached --quiet || git commit -q -m "feat(frontend): add node configuration panels" -m "Schema-driven parameter editors that render the right form for whichever node is selected on the canvas."

echo   [29/55] feat(frontend): preview and publishing panels
git add -- "frontend/components/code-preview-modal.tsx" "frontend/components/embedded-preview-panel.tsx" "frontend/components/functional-preview-panel.tsx" "frontend/components/live-dashboard-preview.tsx" "frontend/components/real-testnet-preview.tsx" "frontend/components/github-publish-modal.tsx" >nul 2>&1
git diff --cached --quiet || git commit -q -m "feat(frontend): add live preview and publishing panels" -m "Generated-code preview, embedded and functional runtime previews, testnet preview and the GitHub publish dialog."

echo   [30/55] feat(frontend): chat, templates, projects
git add -- "frontend/components/ai-chatbot-panel.tsx" "frontend/components/template-selector.tsx" "frontend/components/project-selector.tsx" "frontend/components/plugin-management-panel.tsx" "frontend/components/landing-hero.tsx" "frontend/components/demo-notice.tsx" "frontend/components/EnhancedSwapDemo.tsx" >nul 2>&1
git diff --cached --quiet || git commit -q -m "feat(frontend): add AI chat, template and project management UI" -m "Natural-language workflow chat backed by the agent service, template and project pickers, plugin management, and the landing and demo surfaces."

echo   [31/55] feat(frontend): API routes
git add -- "frontend/app/api" >nul 2>&1
git diff --cached --quiet || git commit -q -m "feat(frontend): add API routes" -m "Server routes proxying 1inch, Fusion+ and the Monad bridge, plus node execution, plugin registry lookups, GitHub OAuth token exchange and preview instance lifecycle."

echo   [32/55] feat(frontend): pages and layouts
git add -- "frontend/app" >nul 2>&1
git diff --cached --quiet || git commit -q -m "feat(frontend): add application pages and layouts" -m "Root layout and builder page, the demo and preview routes, tooling selection and the GitHub OAuth callback."

echo   [33/55] feat(frontend): static assets
git add -- "frontend/public" >nul 2>&1
git diff --cached --quiet || git commit -q -m "feat(frontend): add static assets" -m "Logo and placeholder imagery served by the builder."

echo   [34/55] docs(frontend): interactivity notes
git add -- "frontend/ENHANCED_INTERACTIVITY_README.md" >nul 2>&1
git diff --cached --quiet || git commit -q -m "docs(frontend): add canvas interactivity notes" -m "Notes on the enhanced canvas interaction model and node handle behaviour."

echo   [35/55] chore: ICM dashboard template
git add -- "icm-dashboard-template.json" >nul 2>&1
git diff --cached --quiet || git commit -q -m "chore: add ICM dashboard template definition" -m "Prebuilt node graph for the inter-chain messaging dashboard template."

rem ===========================================================================
echo == scripts ==

echo   [36/55] chore(scripts): integration test scripts
git add -- "scripts/test-1inch-api.js" "scripts/test-1inch-fixed.js" "scripts/test-quote-calculation.js" "scripts/test-swap-flow.ts" "scripts/test-swap-transaction.js" "scripts/test-fusion-swap-execution.ts" "scripts/test-fusion-monad-bridge.ts" "scripts/test-all-nodes.ts" "scripts/test-executable-nodes.ts" "scripts/test-auto-connection.ts" "scripts/test-plugin-system.ts" "scripts/test-code-generation.ts" "scripts/test-github-publishing.ts" "scripts/test-frontend-fixed.js" "scripts/test-frontend-proxy.js" "scripts/test-your-use-case.js" "scripts/run-complete-test-suite.ts" >nul 2>&1
git diff --cached --quiet || git commit -q -m "chore(scripts): add integration test scripts" -m "Manual verification scripts covering the 1inch API, swap and Fusion execution paths, node wiring, code generation and GitHub publishing."

echo   [37/55] chore(scripts): demo and debugging scripts
git add -- "scripts" >nul 2>&1
git diff --cached --quiet || git commit -q -m "chore(scripts): add demo and debugging scripts" -m "Template showcase and Monad bridge demos, plus token address and API response debugging helpers."

rem ===========================================================================
echo == research submission ==

echo   [38/55] docs(research): submission overview
git add -- "koan-submission/README.md" "koan-submission/STATUS.md" "koan-submission/.gitignore" "koan-submission/venues" "koan-submission/artifacts" >nul 2>&1
git diff --cached --quiet || git commit -q -m "docs(research): add submission overview and venue notes" -m "Scope and current status of the safety-constrained DeFi workflow synthesis benchmark, with per-venue requirements for the two target conferences."

echo   [39/55] feat(bench): harness and prompt sources
git add -- "koan-submission/code/benchmark" >nul 2>&1
git diff --cached --quiet || git commit -q -m "feat(bench): add benchmark harness and prompt sources" -m "Dataset builder, prompt sources for the main, held-out and metamorphic splits, the workflow normalizer and metric definitions, plus dataset validation, inter-annotator agreement and the rescorer that re-derives scores from saved raw outputs."

echo   [40/55] feat(bench): dataset, schemas, splits
git add -- "koan-submission/data" >nul 2>&1
git diff --cached --quiet || git commit -q -m "feat(bench): add benchmark dataset, schemas and splits" -m "Prompts, gold workflows, split manifests and JSON schemas for prompts, gold workflows and run outputs. Includes the inter-annotator agreement subset."

echo   [41/55] feat(bench): baseline systems
git add -- "koan-submission/code/baselines" >nul 2>&1
git diff --cached --quiet || git commit -q -m "feat(bench): add baseline system implementations" -m "The systems under comparison: direct, few-shot and constrained LLM baselines, the Koan rule-based pipeline and its safety-aware hybrid variants, plus null, random, oracle and template controls."

echo   [42/55] feat(bench): Koan workflow adapter
git add -- "koan-submission/code/koan_adapter" >nul 2>&1
git diff --cached --quiet || git commit -q -m "feat(bench): add Koan workflow adapter" -m "Bridges the production workflow generator into the benchmark and normalizes its output into the comparison format."

echo   [43/55] feat(bench): safety checks and fork simulation
git add -- "koan-submission/code/safety" >nul 2>&1
git diff --cached --quiet || git commit -q -m "feat(bench): add safety checks and EVM fork simulation" -m "Executable safety predicates derived uniformly from each system's workflow, an in-process py-EVM fork that executes swaps against a constant-product AMM, and the read-only mainnet fidelity check against Uniswap V2."

echo   [44/55] feat(bench): analysis and reporting
git add -- "koan-submission/code/analysis" >nul 2>&1
git diff --cached --quiet || git commit -q -m "feat(bench): add analysis and reporting scripts" -m "Score aggregation, significance testing, cost accounting, metamorphic consistency analysis and the table and figure generators consumed by the paper build."

echo   [45/55] chore(bench): run scripts
git add -- "koan-submission/code/run_benchmark.sh" "koan-submission/code/run_pilot.sh" "koan-submission/code/README.md" >nul 2>&1
git diff --cached --quiet || git commit -q -m "chore(bench): add benchmark run scripts" -m "End-to-end pilot and full benchmark drivers, with notes on the deterministic execution model."

echo   [46/55] docs(research): reproducibility and methodology
git add -- "koan-submission/docs" >nul 2>&1
git diff --cached --quiet || git commit -q -m "docs(research): add reproducibility and methodology docs" -m "Experiment plan, datasheet, reproducibility and contamination notes, annotation guides, licensing, worked examples and the decision log."

echo   [47/55] feat(paper): shared LaTeX sources
git add -- "koan-submission/paper/shared" "koan-submission/paper/build_icdlt.sh" >nul 2>&1
git diff --cached --quiet || git commit -q -m "feat(paper): add shared LaTeX sources and build script" -m "Venue-independent paper sections and the build script that regenerates tables and figures from saved results before compiling."

echo   [48/55] feat(paper): ICDLT 2026
git add -- "koan-submission/paper/icdlt2026" >nul 2>&1
git diff --cached --quiet || git commit -q -m "feat(paper): add ICDLT 2026 paper" -m "Venue-specific LaTeX entry point, bibliography and the generated result tables and figure."

echo   [49/55] feat(paper): ICSTCEE 2026
git add -- "koan-submission/paper/icstcee2026" >nul 2>&1
git diff --cached --quiet || git commit -q -m "feat(paper): add ICSTCEE 2026 paper" -m "Second venue variant sharing the common sections."

rem ===========================================================================
echo == experiment results ==
echo          large; committed per split so history stays reviewable

echo   [50/55] results: pilot split
git add -- "koan-submission/results/raw/pilot" "koan-submission/results/processed/pilot" "koan-submission/results/fork/pilot" >nul 2>&1
git diff --cached --quiet || git commit -q -m "results: add pilot run outputs" -m "Raw temperature-0 model outputs, derived metrics and fork simulation results for the pilot split."

echo   [51/55] results: main split
git add -- "koan-submission/results/raw/main" "koan-submission/results/processed/main" "koan-submission/results/fork/main" "koan-submission/results/analysis/main" "koan-submission/results/tables/main" "koan-submission/results/figures/main" >nul 2>&1
git diff --cached --quiet || git commit -q -m "results: add main split run outputs" -m "Full evaluation on the main split: raw model outputs, per-system metrics, fork execution results and the derived tables and figure."

echo   [52/55] results: held-out split
git add -- "koan-submission/results/raw/heldout" "koan-submission/results/processed/heldout" "koan-submission/results/fork/heldout" "koan-submission/results/analysis/heldout" "koan-submission/results/tables/heldout" "koan-submission/results/figures/heldout" >nul 2>&1
git diff --cached --quiet || git commit -q -m "results: add held-out split run outputs" -m "Held-out evaluation used as the primary reported result, mirroring the main split layout."

echo   [53/55] results: metamorphic split
git add -- "koan-submission/results/raw/metamorphic" "koan-submission/results/processed/metamorphic" "koan-submission/results/fork/metamorphic" "koan-submission/results/analysis/metamorphic" "koan-submission/results/tables/metamorphic" >nul 2>&1
git diff --cached --quiet || git commit -q -m "results: add metamorphic run outputs" -m "Metamorphic consistency runs checking that semantically equivalent prompts yield equivalent workflows."

echo   [54/55] results: mainnet fidelity and summaries
git add -- "koan-submission/results" >nul 2>&1
git diff --cached --quiet || git commit -q -m "results: add mainnet fidelity check and summary tables" -m "Read-only Uniswap V2 fidelity validation at a pinned block, plus the cross-split summary tables and figure."

rem ===========================================================================
rem Safety net: anything not matched by a group above is still committed
rem rather than silently left behind.
echo == final sweep ==

echo   [55/55] chore: remaining files
git add -A >nul 2>&1
git diff --cached --quiet || git commit -q -m "chore: add remaining project files" -m "Files not covered by an earlier themed commit."

rem ===========================================================================
echo.
git --no-pager log --oneline
echo.
for /f %%C in ('git rev-list --count HEAD') do echo   %%C commits created on branch main.
for /f %%C in ('git status --porcelain ^| find /c /v ""') do set "LEFT=%%C"
if "%LEFT%"=="0" (echo   Working tree clean - every file is committed.) else (echo   [warn] %LEFT% path^(s^) still uncommitted - run: git status)
echo.
echo   Nothing has been pushed. To publish:
echo     git remote add origin ^<your-repo-url^>
echo     git push -u origin main
echo.
exit /b 0
