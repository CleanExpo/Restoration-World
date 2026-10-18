Reading additional input from stdin...
OpenAI Codex v0.160.0
--------
workdir: C:\Users\Disaster Recovery 4\restoration-world-r0\.claude\worktrees\rw-full-history
model: gpt-6.1-sol
provider: openai
approval: never
sandbox: read-only
reasoning effort: high
reasoning summaries: none
session id: 01a14ca5-f5b6-7911-be87-53c56688c95d
--------
user
Read C:/Users/DISAST~1/AppData/Local/Temp/claude/C--Users-Disaster-Recovery-4-restoration-world-r0--claude-worktrees-restoration-world-check-report-40baff/4cd59637-16a4-44bc-b56a-5a5a5bccd6ac/scratchpad/push-review-prompt.md and follow it exactly.
2026-10-18T01:35:09.089013Z ERROR rmcp::transport::worker: worker quit with fatal: Transport channel closed, when AuthRequired(AuthRequiredError { www_authenticate_header: "Bearer resource_metadata=\"https://openai-mcp.higgsfield.ai/.well-known/oauth-protected-resource/mcp\", scope=\"openid email profile\"" })
2026-10-18T01:35:09.476423Z ERROR rmcp::transport::worker: worker quit with fatal: Transport channel closed, when AuthRequired(AuthRequiredError { www_authenticate_header: "Bearer resource_metadata=\"https://mcp.firecrawl.dev/.well-known/oauth-protected-resource/v2/mcp-oauth\", error=\"invalid_token\", error_description=\"Firecrawl credentials required: OAuth access token (Authorization: Bearer fco_...) or API key (x-firecrawl-api-key)\"" })
codex
I’ll read the prompt and follow its review instructions.
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command "Get-Content -LiteralPath 'C:/Users/DISAST~1/AppData/Local/Temp/claude/C--Users-Disaster-Recovery-4-restoration-world-r0--claude-worktrees-restoration-world-check-report-40baff/4cd59637-16a4-44bc-b56a-5a5a5bccd6ac/scratchpad/push-review-prompt.md'" in C:\Users\Disaster Recovery 4\restoration-world-r0\.claude\worktrees\rw-full-history
 succeeded in 344ms:
C:\Users\Disaster Recovery 4\Documents\WindowsPowerShell\Microsoft.PowerShell_profile.ps1 : Cannot dot-source this 
command because it was defined in a different language mode. To invoke this command without importing its contents, 
omit the '.' operator.
At line:1 char:1
+ . 'C:\Users\Disaster Recovery 4\Documents\WindowsPowerShell\Microsoft ...
+ ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
    + CategoryInfo          : InvalidOperation: (:) [Microsoft.PowerShell_profile.ps1], NotSupportedException
    + FullyQualifiedErrorId : DotSourceNotSupported,Microsoft.PowerShell_profile.ps1
 
# Publication review: push commit 395c73b to the private GitHub repo as a new branch

You are an independent reviewer. You did not write this repository. Do not modify any file.
Work in the current directory (a git checkout at HEAD 395c73bc58611d3b1924cfd1dc2c204a4061ec85).

Action under review: push the full local history ending at HEAD 395c73bc58611d3b1924cfd1dc2c204a4061ec85
to https://github.com/CleanExpo/Restoration-World (a PRIVATE repository) as a NEW branch named rw/full-history.
Nothing on GitHub is overwritten. GitHub main today holds only one unrelated "Initial commit" with a README.
Purpose: the work exists only on one PC; this push is the off-machine copy so other machines and sandboxes can use it.

Check, using git and the files in this checkout:

1. Coverage. The last cleared review is receipts/R5/round4-codex.md, stamped REVIEWED-HEAD 9b2265cc66f5f38eaeb00b1597811e0350c90ef8.
   Run `git log --oneline 9b2265c..HEAD` and `git diff --stat 9b2265c HEAD`. Confirm the commits after it change only
   receipts and handoff text, and no code, gate, check or test file. If they change code, review that code.
2. Secrets. Search the tracked tree at HEAD AND every blob reachable from HEAD (`git rev-list --objects HEAD`)
   for credentials: API keys, tokens, passwords, private keys (BEGIN ... PRIVATE KEY), .env files, OAuth secrets,
   a gate signing key. A placeholder or an obviously fake test value is not a finding; say why you judged it fake.
3. Size. Confirm no blob reachable from HEAD is 100 MB or larger (GitHub rejects those).
4. Gate integrity. Confirm docs/governance/enforcer at HEAD is the same as at 9b2265c (or review any change), and run
   `python -m unittest discover -s docs/governance/enforcer/tests -p test_gate.py`. If the sandbox stops you, say so.
5. Anything else in the history that must not be stored on GitHub, even privately (personal data, client data, licensed
   assets with a no-redistribution term).

Output: numbered findings, each tagged BLOCKING or NON-BLOCKING, each with the file, the commit or blob, and the evidence.
BLOCKING = a real secret, a file GitHub will refuse, a code change after 9b2265c that no review covered, or data that must
not leave this PC. Then end with exactly one final line, nothing after it:
VERDICT: CLEARED FOR USE   (no blocking findings)
or
VERDICT: BLOCKED           (one or more blocking findings)

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command 'git status --short; git rev-parse HEAD; git log --oneline 9b2265c..HEAD; git diff --stat 9b2265c HEAD; git diff --name-status 9b2265c HEAD; git diff --stat 9b2265c HEAD -- docs/governance/enforcer' in C:\Users\Disaster Recovery 4\restoration-world-r0\.claude\worktrees\rw-full-history
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "rg --files --hidden -g AGENTS.md -g '"'!node_modules'"' -g '"'!.git'"'; git ls-tree -r --name-only HEAD; git rev-list --count HEAD; git count-objects -v" in C:\Users\Disaster Recovery 4\restoration-world-r0\.claude\worktrees\rw-full-history
 succeeded in 478ms:
?? receipts/push-full-history/
395c73bc58611d3b1924cfd1dc2c204a4061ec85
395c73b HANDOFF: R5 cleared by review round 4
9575642 R5 review round 4 receipt (reviewed head 9b2265c): VERDICT CLEARED FOR USE
 docs/HANDOFF.md             |     1 +
 receipts/R5/round4-codex.md | 32297 ++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 32298 insertions(+)
M	docs/HANDOFF.md
A	receipts/R5/round4-codex.md

 succeeded in 469ms:
.claude/done/ACTIVE.json
.claude/done/work/w_0aff42f806d3/contract.json
.claude/done/work/w_0aff42f806d3/lock.json
.claude/done/work/w_207b1d16370b/contract.json
.claude/done/work/w_207b1d16370b/lock.json
.claude/done/work/w_2a248b5175ae/contract.json
.claude/done/work/w_2a248b5175ae/lock.json
.claude/done/work/w_30d324a55062/contract.json
.claude/done/work/w_30d324a55062/lock.json
.claude/done/work/w_414f5155ae49/contract.json
.claude/done/work/w_414f5155ae49/lock.json
.claude/done/work/w_414f5155ae49/state.json
.claude/done/work/w_4989e0e3de9c/contract.json
.claude/done/work/w_4989e0e3de9c/lock.json
.claude/done/work/w_4c3916cc69e7/contract.json
.claude/done/work/w_4c3916cc69e7/lock.json
.claude/done/work/w_4c3916cc69e7/state.json
.claude/done/work/w_53cfabe1dcef/contract.json
.claude/done/work/w_53cfabe1dcef/lock.json
.claude/done/work/w_bf94c672e16a/contract.json
.claude/done/work/w_bf94c672e16a/lock.json
.claude/done/work/w_dd3e07cb98fb/contract.json
.claude/done/work/w_dd3e07cb98fb/lock.json
.claude/done/work/w_dd3e07cb98fb/state.json
.claude/done/work/w_f5fa2fdf8f6c/contract.json
.claude/done/work/w_f5fa2fdf8f6c/lock.json
.claude/done/work/w_f5fa2fdf8f6c/state.json
.claude/done/work/w_fe1c98fbe3a8/contract.json
.claude/done/work/w_fe1c98fbe3a8/lock.json
.claude/settings.json
.gitignore
client/addons/gdUnit4/LICENSE
client/addons/gdUnit4/bin/GdUnitCmdTool.gd
client/addons/gdUnit4/bin/GdUnitCmdTool.gd.uid
client/addons/gdUnit4/bin/GdUnitCopyLog.gd
client/addons/gdUnit4/bin/GdUnitCopyLog.gd.uid
client/addons/gdUnit4/plugin.cfg
client/addons/gdUnit4/plugin.gd
client/addons/gdUnit4/plugin.gd.uid
client/addons/gdUnit4/runtest.cmd
client/addons/gdUnit4/runtest.sh
client/addons/gdUnit4/src/Comparator.gd
client/addons/gdUnit4/src/Comparator.gd.uid
client/addons/gdUnit4/src/Fuzzers.gd
client/addons/gdUnit4/src/Fuzzers.gd.uid
client/addons/gdUnit4/src/GdUnitArrayAssert.gd
client/addons/gdUnit4/src/GdUnitArrayAssert.gd.uid
client/addons/gdUnit4/src/GdUnitAssert.gd
client/addons/gdUnit4/src/GdUnitAssert.gd.uid
client/addons/gdUnit4/src/GdUnitAwaiter.gd
client/addons/gdUnit4/src/GdUnitAwaiter.gd.uid
client/addons/gdUnit4/src/GdUnitBoolAssert.gd
client/addons/gdUnit4/src/GdUnitBoolAssert.gd.uid
client/addons/gdUnit4/src/GdUnitConstants.gd
client/addons/gdUnit4/src/GdUnitConstants.gd.uid
client/addons/gdUnit4/src/GdUnitDictionaryAssert.gd
client/addons/gdUnit4/src/GdUnitDictionaryAssert.gd.uid
client/addons/gdUnit4/src/GdUnitFailureAssert.gd
client/addons/gdUnit4/src/GdUnitFailureAssert.gd.uid
client/addons/gdUnit4/src/GdUnitFileAssert.gd
client/addons/gdUnit4/src/GdUnitFileAssert.gd.uid
client/addons/gdUnit4/src/GdUnitFloatAssert.gd
client/addons/gdUnit4/src/GdUnitFloatAssert.gd.uid
client/addons/gdUnit4/src/GdUnitFuncAssert.gd
client/addons/gdUnit4/src/GdUnitFuncAssert.gd.uid
client/addons/gdUnit4/src/GdUnitGodotErrorAssert.gd
client/addons/gdUnit4/src/GdUnitGodotErrorAssert.gd.uid
client/addons/gdUnit4/src/GdUnitIntAssert.gd
client/addons/gdUnit4/src/GdUnitIntAssert.gd.uid
client/addons/gdUnit4/src/GdUnitObjectAssert.gd
client/addons/gdUnit4/src/GdUnitObjectAssert.gd.uid
client/addons/gdUnit4/src/GdUnitResultAssert.gd
client/addons/gdUnit4/src/GdUnitResultAssert.gd.uid
client/addons/gdUnit4/src/GdUnitSceneRunner.gd
client/addons/gdUnit4/src/GdUnitSceneRunner.gd.uid
client/addons/gdUnit4/src/GdUnitSignalAssert.gd
client/addons/gdUnit4/src/GdUnitSignalAssert.gd.uid
client/addons/gdUnit4/src/GdUnitStringAssert.gd
client/addons/gdUnit4/src/GdUnitStringAssert.gd.uid
client/addons/gdUnit4/src/GdUnitTestSuite.gd
client/addons/gdUnit4/src/GdUnitTestSuite.gd.uid
client/addons/gdUnit4/src/GdUnitTuple.gd
client/addons/gdUnit4/src/GdUnitTuple.gd.uid
client/addons/gdUnit4/src/GdUnitValueExtractor.gd
client/addons/gdUnit4/src/GdUnitValueExtractor.gd.uid
client/addons/gdUnit4/src/GdUnitVectorAssert.gd
client/addons/gdUnit4/src/GdUnitVectorAssert.gd.uid
client/addons/gdUnit4/src/asserts/CallBackValueProvider.gd
client/addons/gdUnit4/src/asserts/CallBackValueProvider.gd.uid
client/addons/gdUnit4/src/asserts/DefaultValueProvider.gd
client/addons/gdUnit4/src/asserts/DefaultValueProvider.gd.uid
client/addons/gdUnit4/src/asserts/GdAssertMessages.gd
client/addons/gdUnit4/src/asserts/GdAssertMessages.gd.uid
client/addons/gdUnit4/src/asserts/GdAssertReports.gd
client/addons/gdUnit4/src/asserts/GdAssertReports.gd.uid
client/addons/gdUnit4/src/asserts/GdUnitArrayAssertImpl.gd
client/addons/gdUnit4/src/asserts/GdUnitArrayAssertImpl.gd.uid
client/addons/gdUnit4/src/asserts/GdUnitAssertImpl.gd
client/addons/gdUnit4/src/asserts/GdUnitAssertImpl.gd.uid
client/addons/gdUnit4/src/asserts/GdUnitAssertions.gd
client/addons/gdUnit4/src/asserts/GdUnitAssertions.gd.uid
client/addons/gdUnit4/src/asserts/GdUnitBoolAssertImpl.gd
client/addons/gdUnit4/src/asserts/GdUnitBoolAssertImpl.gd.uid
client/addons/gdUnit4/src/asserts/GdUnitDictionaryAssertImpl.gd
client/addons/gdUnit4/src/asserts/GdUnitDictionaryAssertImpl.gd.uid
client/addons/gdUnit4/src/asserts/GdUnitFailureAssertImpl.gd
client/addons/gdUnit4/src/asserts/GdUnitFailureAssertImpl.gd.uid
client/addons/gdUnit4/src/asserts/GdUnitFileAssertImpl.gd
client/addons/gdUnit4/src/asserts/GdUnitFileAssertImpl.gd.uid
client/addons/gdUnit4/src/asserts/GdUnitFloatAssertImpl.gd
client/addons/gdUnit4/src/asserts/GdUnitFloatAssertImpl.gd.uid
client/addons/gdUnit4/src/asserts/GdUnitFuncAssertImpl.gd
client/addons/gdUnit4/src/asserts/GdUnitFuncAssertImpl.gd.uid
client/addons/gdUnit4/src/asserts/GdUnitGodotErrorAssertImpl.gd
client/addons/gdUnit4/src/asserts/GdUnitGodotErrorAssertImpl.gd.uid
client/addons/gdUnit4/src/asserts/GdUnitIntAssertImpl.gd
client/addons/gdUnit4/src/asserts/GdUnitIntAssertImpl.gd.uid
client/addons/gdUnit4/src/asserts/GdUnitObjectAssertImpl.gd
client/addons/gdUnit4/src/asserts/GdUnitObjectAssertImpl.gd.uid
client/addons/gdUnit4/src/asserts/GdUnitResultAssertImpl.gd
client/addons/gdUnit4/src/asserts/GdUnitResultAssertImpl.gd.uid
client/addons/gdUnit4/src/asserts/GdUnitSignalAssertImpl.gd
client/addons/gdUnit4/src/asserts/GdUnitSignalAssertImpl.gd.uid
client/addons/gdUnit4/src/asserts/GdUnitStringAssertImpl.gd
client/addons/gdUnit4/src/asserts/GdUnitStringAssertImpl.gd.uid
client/addons/gdUnit4/src/asserts/GdUnitVectorAssertImpl.gd
client/addons/gdUnit4/src/asserts/GdUnitVectorAssertImpl.gd.uid
client/addons/gdUnit4/src/asserts/ValueProvider.gd
client/addons/gdUnit4/src/asserts/ValueProvider.gd.uid
client/addons/gdUnit4/src/cmd/CmdArgumentParser.gd
client/addons/gdUnit4/src/cmd/CmdArgumentParser.gd.uid
client/addons/gdUnit4/src/cmd/CmdCommand.gd
client/addons/gdUnit4/src/cmd/CmdCommand.gd.uid
client/addons/gdUnit4/src/cmd/CmdCommandHandler.gd
client/addons/gdUnit4/src/cmd/CmdCommandHandler.gd.uid
client/addons/gdUnit4/src/cmd/CmdOption.gd
client/addons/gdUnit4/src/cmd/CmdOption.gd.uid
client/addons/gdUnit4/src/cmd/CmdOptions.gd
client/addons/gdUnit4/src/cmd/CmdOptions.gd.uid
client/addons/gdUnit4/src/core/GdArrayTools.gd
client/addons/gdUnit4/src/core/GdArrayTools.gd.uid
client/addons/gdUnit4/src/core/GdDiffTool.gd
client/addons/gdUnit4/src/core/GdDiffTool.gd.uid
client/addons/gdUnit4/src/core/GdObjects.gd
client/addons/gdUnit4/src/core/GdObjects.gd.uid
client/addons/gdUnit4/src/core/GdUnit4Version.gd
client/addons/gdUnit4/src/core/GdUnit4Version.gd.uid
client/addons/gdUnit4/src/core/GdUnitFileAccess.gd
client/addons/gdUnit4/src/core/GdUnitFileAccess.gd.uid
client/addons/gdUnit4/src/core/GdUnitProperty.gd
client/addons/gdUnit4/src/core/GdUnitProperty.gd.uid
client/addons/gdUnit4/src/core/GdUnitResult.gd
client/addons/gdUnit4/src/core/GdUnitResult.gd.uid
client/addons/gdUnit4/src/core/GdUnitRunnerConfig.gd
client/addons/gdUnit4/src/core/GdUnitRunnerConfig.gd.uid
client/addons/gdUnit4/src/core/GdUnitSceneRunnerImpl.gd
client/addons/gdUnit4/src/core/GdUnitSceneRunnerImpl.gd.uid
client/addons/gdUnit4/src/core/GdUnitSettings.gd
client/addons/gdUnit4/src/core/GdUnitSettings.gd.uid
client/addons/gdUnit4/src/core/GdUnitSignalAwaiter.gd
client/addons/gdUnit4/src/core/GdUnitSignalAwaiter.gd.uid
client/addons/gdUnit4/src/core/GdUnitSignalCollector.gd
client/addons/gdUnit4/src/core/GdUnitSignalCollector.gd.uid
client/addons/gdUnit4/src/core/GdUnitSignals.gd
client/addons/gdUnit4/src/core/GdUnitSignals.gd.uid
client/addons/gdUnit4/src/core/GdUnitSingleton.gd
client/addons/gdUnit4/src/core/GdUnitSingleton.gd.uid
client/addons/gdUnit4/src/core/GdUnitStackTrace.gd
client/addons/gdUnit4/src/core/GdUnitStackTrace.gd.uid
client/addons/gdUnit4/src/core/GdUnitStackTraceElement.gd
client/addons/gdUnit4/src/core/GdUnitStackTraceElement.gd.uid
client/addons/gdUnit4/src/core/GdUnitTestResourceLoader.gd
client/addons/gdUnit4/src/core/GdUnitTestResourceLoader.gd.uid
client/addons/gdUnit4/src/core/GdUnitTestSuiteBuilder.gd
client/addons/gdUnit4/src/core/GdUnitTestSuiteBuilder.gd.uid
client/addons/gdUnit4/src/core/GdUnitTestSuiteScanner.gd
client/addons/gdUnit4/src/core/GdUnitTestSuiteScanner.gd.uid
client/addons/gdUnit4/src/core/GdUnitTools.gd
client/addons/gdUnit4/src/core/GdUnitTools.gd.uid
client/addons/gdUnit4/src/core/GodotVersionFixures.gd
client/addons/gdUnit4/src/core/GodotVersionFixures.gd.uid
client/addons/gdUnit4/src/core/LocalTime.gd
client/addons/gdUnit4/src/core/LocalTime.gd.uid
client/addons/gdUnit4/src/core/_TestCase.gd
client/addons/gdUnit4/src/core/_TestCase.gd.uid
client/addons/gdUnit4/src/core/assets/touch-button.png
client/addons/gdUnit4/src/core/assets/touch-button.png.import
client/addons/gdUnit4/src/core/attributes/TestCaseAttribute.gd
client/addons/gdUnit4/src/core/attributes/TestCaseAttribute.gd.uid
client/addons/gdUnit4/src/core/command/GdUnitBaseCommand.gd
client/addons/gdUnit4/src/core/command/GdUnitBaseCommand.gd.uid
client/addons/gdUnit4/src/core/command/GdUnitCommandFileSystem.gd
client/addons/gdUnit4/src/core/command/GdUnitCommandFileSystem.gd.uid
client/addons/gdUnit4/src/core/command/GdUnitCommandFileSystemDebugTests.gd
client/addons/gdUnit4/src/core/command/GdUnitCommandFileSystemDebugTests.gd.uid
client/addons/gdUnit4/src/core/command/GdUnitCommandFileSystemRunTests.gd
client/addons/gdUnit4/src/core/command/GdUnitCommandFileSystemRunTests.gd.uid
client/addons/gdUnit4/src/core/command/GdUnitCommandHandler.gd
client/addons/gdUnit4/src/core/command/GdUnitCommandHandler.gd.uid
client/addons/gdUnit4/src/core/command/GdUnitCommandInspectorDebugTests.gd
client/addons/gdUnit4/src/core/command/GdUnitCommandInspectorDebugTests.gd.uid
client/addons/gdUnit4/src/core/command/GdUnitCommandInspectorRerunTestsUntilFailure.gd
client/addons/gdUnit4/src/core/command/GdUnitCommandInspectorRerunTestsUntilFailure.gd.uid
client/addons/gdUnit4/src/core/command/GdUnitCommandInspectorRunTests.gd
client/addons/gdUnit4/src/core/command/GdUnitCommandInspectorRunTests.gd.uid
client/addons/gdUnit4/src/core/command/GdUnitCommandInspectorTreeCollapse.gd
client/addons/gdUnit4/src/core/command/GdUnitCommandInspectorTreeCollapse.gd.uid
client/addons/gdUnit4/src/core/command/GdUnitCommandInspectorTreeExpand.gd
client/addons/gdUnit4/src/core/command/GdUnitCommandInspectorTreeExpand.gd.uid
client/addons/gdUnit4/src/core/command/GdUnitCommandRunTestsOverall.gd
client/addons/gdUnit4/src/core/command/GdUnitCommandRunTestsOverall.gd.uid
client/addons/gdUnit4/src/core/command/GdUnitCommandScriptEditor.gd
client/addons/gdUnit4/src/core/command/GdUnitCommandScriptEditor.gd.uid
client/addons/gdUnit4/src/core/command/GdUnitCommandScriptEditorCreateTest.gd
client/addons/gdUnit4/src/core/command/GdUnitCommandScriptEditorCreateTest.gd.uid
client/addons/gdUnit4/src/core/command/GdUnitCommandScriptEditorDebugTests.gd
client/addons/gdUnit4/src/core/command/GdUnitCommandScriptEditorDebugTests.gd.uid
client/addons/gdUnit4/src/core/command/GdUnitCommandScriptEditorRunTests.gd
client/addons/gdUnit4/src/core/command/GdUnitCommandScriptEditorRunTests.gd.uid
client/addons/gdUnit4/src/core/command/GdUnitCommandStopTestSession.gd
client/addons/gdUnit4/src/core/command/GdUnitCommandStopTestSession.gd.uid
client/addons/gdUnit4/src/core/command/GdUnitCommandTestSession.gd
client/addons/gdUnit4/src/core/command/GdUnitCommandTestSession.gd.uid
client/addons/gdUnit4/src/core/command/GdUnitShortcut.gd
client/addons/gdUnit4/src/core/command/GdUnitShortcut.gd.uid
client/addons/gdUnit4/src/core/discovery/GdUnitGUID.gd
client/addons/gdUnit4/src/core/discovery/GdUnitGUID.gd.uid
client/addons/gdUnit4/src/core/discovery/GdUnitTestCase.gd
client/addons/gdUnit4/src/core/discovery/GdUnitTestCase.gd.uid
client/addons/gdUnit4/src/core/discovery/GdUnitTestDiscoverGuard.gd
client/addons/gdUnit4/src/core/discovery/GdUnitTestDiscoverGuard.gd.uid
client/addons/gdUnit4/src/core/discovery/GdUnitTestDiscoverSink.gd
client/addons/gdUnit4/src/core/discovery/GdUnitTestDiscoverSink.gd.uid
client/addons/gdUnit4/src/core/discovery/GdUnitTestDiscoverer.gd
client/addons/gdUnit4/src/core/discovery/GdUnitTestDiscoverer.gd.uid
client/addons/gdUnit4/src/core/event/GdUnitEvent.gd
client/addons/gdUnit4/src/core/event/GdUnitEvent.gd.uid
client/addons/gdUnit4/src/core/event/GdUnitEventInit.gd
client/addons/gdUnit4/src/core/event/GdUnitEventInit.gd.uid
client/addons/gdUnit4/src/core/event/GdUnitEventStop.gd
client/addons/gdUnit4/src/core/event/GdUnitEventStop.gd.uid
client/addons/gdUnit4/src/core/event/GdUnitEventTestDiscoverEnd.gd
client/addons/gdUnit4/src/core/event/GdUnitEventTestDiscoverEnd.gd.uid
client/addons/gdUnit4/src/core/event/GdUnitEventTestDiscoverStart.gd
client/addons/gdUnit4/src/core/event/GdUnitEventTestDiscoverStart.gd.uid
client/addons/gdUnit4/src/core/event/GdUnitSessionClose.gd
client/addons/gdUnit4/src/core/event/GdUnitSessionClose.gd.uid
client/addons/gdUnit4/src/core/event/GdUnitSessionStart.gd
client/addons/gdUnit4/src/core/event/GdUnitSessionStart.gd.uid
client/addons/gdUnit4/src/core/execution/GdUnitExecutionContext.gd
client/addons/gdUnit4/src/core/execution/GdUnitExecutionContext.gd.uid
client/addons/gdUnit4/src/core/execution/GdUnitMemoryObserver.gd
client/addons/gdUnit4/src/core/execution/GdUnitMemoryObserver.gd.uid
client/addons/gdUnit4/src/core/execution/GdUnitProjectSettingsSnapshot.gd
client/addons/gdUnit4/src/core/execution/GdUnitProjectSettingsSnapshot.gd.uid
client/addons/gdUnit4/src/core/execution/GdUnitTestReportCollector.gd
client/addons/gdUnit4/src/core/execution/GdUnitTestReportCollector.gd.uid
client/addons/gdUnit4/src/core/execution/GdUnitTestSuiteExecutor.gd
client/addons/gdUnit4/src/core/execution/GdUnitTestSuiteExecutor.gd.uid
client/addons/gdUnit4/src/core/execution/stages/GdUnitTestCaseAfterStage.gd
client/addons/gdUnit4/src/core/execution/stages/GdUnitTestCaseAfterStage.gd.uid
client/addons/gdUnit4/src/core/execution/stages/GdUnitTestCaseBeforeStage.gd
client/addons/gdUnit4/src/core/execution/stages/GdUnitTestCaseBeforeStage.gd.uid
client/addons/gdUnit4/src/core/execution/stages/GdUnitTestCaseExecutionStage.gd
client/addons/gdUnit4/src/core/execution/stages/GdUnitTestCaseExecutionStage.gd.uid
client/addons/gdUnit4/src/core/execution/stages/GdUnitTestSuiteAfterStage.gd
client/addons/gdUnit4/src/core/execution/stages/GdUnitTestSuiteAfterStage.gd.uid
client/addons/gdUnit4/src/core/execution/stages/GdUnitTestSuiteBeforeStage.gd
client/addons/gdUnit4/src/core/execution/stages/GdUnitTestSuiteBeforeStage.gd.uid
client/addons/gdUnit4/src/core/execution/stages/GdUnitTestSuiteExecutionStage.gd
client/addons/gdUnit4/src/core/execution/stages/GdUnitTestSuiteExecutionStage.gd.uid
client/addons/gdUnit4/src/core/execution/stages/IGdUnitExecutionStage.gd
client/addons/gdUnit4/src/core/execution/stages/IGdUnitExecutionStage.gd.uid
client/addons/gdUnit4/src/core/execution/stages/fuzzed/GdUnitTestCaseFuzzedExecutionStage.gd
client/addons/gdUnit4/src/core/execution/stages/fuzzed/GdUnitTestCaseFuzzedExecutionStage.gd.uid
client/addons/gdUnit4/src/core/execution/stages/fuzzed/GdUnitTestCaseFuzzedTestStage.gd
client/addons/gdUnit4/src/core/execution/stages/fuzzed/GdUnitTestCaseFuzzedTestStage.gd.uid
client/addons/gdUnit4/src/core/execution/stages/single/GdUnitTestCaseSingleExecutionStage.gd
client/addons/gdUnit4/src/core/execution/stages/single/GdUnitTestCaseSingleExecutionStage.gd.uid
client/addons/gdUnit4/src/core/execution/stages/single/GdUnitTestCaseSingleTestStage.gd
client/addons/gdUnit4/src/core/execution/stages/single/GdUnitTestCaseSingleTestStage.gd.uid
client/addons/gdUnit4/src/core/hooks/GdUnitBaseReporterTestSessionHook.gd
client/addons/gdUnit4/src/core/hooks/GdUnitBaseReporterTestSessionHook.gd.uid
client/addons/gdUnit4/src/core/hooks/GdUnitHtmlReporterTestSessionHook.gd
client/addons/gdUnit4/src/core/hooks/GdUnitHtmlReporterTestSessionHook.gd.uid
client/addons/gdUnit4/src/core/hooks/GdUnitTestSessionHook.gd
client/addons/gdUnit4/src/core/hooks/GdUnitTestSessionHook.gd.uid
client/addons/gdUnit4/src/core/hooks/GdUnitTestSessionHookService.gd
client/addons/gdUnit4/src/core/hooks/GdUnitTestSessionHookService.gd.uid
client/addons/gdUnit4/src/core/hooks/GdUnitXMLReporterTestSessionHook.gd
client/addons/gdUnit4/src/core/hooks/GdUnitXMLReporterTestSessionHook.gd.uid
client/addons/gdUnit4/src/core/parameters/GdBuiltinConstants.gd
client/addons/gdUnit4/src/core/parameters/GdBuiltinConstants.gd.uid
client/addons/gdUnit4/src/core/parameters/GdCallableParameterSetResolver.gd
client/addons/gdUnit4/src/core/parameters/GdCallableParameterSetResolver.gd.uid
client/addons/gdUnit4/src/core/parameters/GdInlineParameterSetResolver.gd
client/addons/gdUnit4/src/core/parameters/GdInlineParameterSetResolver.gd.uid
client/addons/gdUnit4/src/core/parameters/GdParameterSetResolver.gd
client/addons/gdUnit4/src/core/parameters/GdParameterSetResolver.gd.uid
client/addons/gdUnit4/src/core/parameters/GdParameterSetResolverFactory.gd
client/addons/gdUnit4/src/core/parameters/GdParameterSetResolverFactory.gd.uid
client/addons/gdUnit4/src/core/parameters/GdPropertyParameterSetResolver.gd
client/addons/gdUnit4/src/core/parameters/GdPropertyParameterSetResolver.gd.uid
client/addons/gdUnit4/src/core/parse/GdClassDescriptor.gd
client/addons/gdUnit4/src/core/parse/GdClassDescriptor.gd.uid
client/addons/gdUnit4/src/core/parse/GdDefaultValueDecoder.gd
client/addons/gdUnit4/src/core/parse/GdDefaultValueDecoder.gd.uid
client/addons/gdUnit4/src/core/parse/GdFunctionArgument.gd
client/addons/gdUnit4/src/core/parse/GdFunctionArgument.gd.uid
client/addons/gdUnit4/src/core/parse/GdFunctionDescriptor.gd
client/addons/gdUnit4/src/core/parse/GdFunctionDescriptor.gd.uid
client/addons/gdUnit4/src/core/parse/GdScriptParser.gd
client/addons/gdUnit4/src/core/parse/GdScriptParser.gd.uid
client/addons/gdUnit4/src/core/parse/GdUnitExpressionRunner.gd
client/addons/gdUnit4/src/core/parse/GdUnitExpressionRunner.gd.uid
client/addons/gdUnit4/src/core/report/GdUnitError.gd
client/addons/gdUnit4/src/core/report/GdUnitError.gd.uid
client/addons/gdUnit4/src/core/report/GdUnitReport.gd
client/addons/gdUnit4/src/core/report/GdUnitReport.gd.uid
client/addons/gdUnit4/src/core/runners/GdUnitScriptErrorCollector.gd
client/addons/gdUnit4/src/core/runners/GdUnitScriptErrorCollector.gd.uid
client/addons/gdUnit4/src/core/runners/GdUnitTestCIRunner.gd
client/addons/gdUnit4/src/core/runners/GdUnitTestCIRunner.gd.uid
client/addons/gdUnit4/src/core/runners/GdUnitTestRunner.gd
client/addons/gdUnit4/src/core/runners/GdUnitTestRunner.gd.uid
client/addons/gdUnit4/src/core/runners/GdUnitTestRunner.tscn
client/addons/gdUnit4/src/core/runners/GdUnitTestSession.gd
client/addons/gdUnit4/src/core/runners/GdUnitTestSession.gd.uid
client/addons/gdUnit4/src/core/runners/GdUnitTestSessionRunner.gd
client/addons/gdUnit4/src/core/runners/GdUnitTestSessionRunner.gd.uid
client/addons/gdUnit4/src/core/templates/test_suite/GdUnitTestSuiteDefaultTemplate.gd
client/addons/gdUnit4/src/core/templates/test_suite/GdUnitTestSuiteDefaultTemplate.gd.uid
client/addons/gdUnit4/src/core/templates/test_suite/GdUnitTestSuiteTemplate.gd
client/addons/gdUnit4/src/core/templates/test_suite/GdUnitTestSuiteTemplate.gd.uid
client/addons/gdUnit4/src/core/thread/GdUnitThreadContext.gd
client/addons/gdUnit4/src/core/thread/GdUnitThreadContext.gd.uid
client/addons/gdUnit4/src/core/thread/GdUnitThreadManager.gd
client/addons/gdUnit4/src/core/thread/GdUnitThreadManager.gd.uid
client/addons/gdUnit4/src/core/writers/GdUnitCSIMessageWriter.gd
client/addons/gdUnit4/src/core/writers/GdUnitCSIMessageWriter.gd.uid
client/addons/gdUnit4/src/core/writers/GdUnitMessageWriter.gd
client/addons/gdUnit4/src/core/writers/GdUnitMessageWriter.gd.uid
client/addons/gdUnit4/src/core/writers/GdUnitRichTextMessageWriter.gd
client/addons/gdUnit4/src/core/writers/GdUnitRichTextMessageWriter.gd.uid
client/addons/gdUnit4/src/dotnet/GdUnit4CSharpApi.cs
client/addons/gdUnit4/src/dotnet/GdUnit4CSharpApiLoader.gd
client/addons/gdUnit4/src/dotnet/GdUnit4CSharpApiLoader.gd.uid
client/addons/gdUnit4/src/doubler/CallableDoubler.gd
client/addons/gdUnit4/src/doubler/CallableDoubler.gd.uid
client/addons/gdUnit4/src/doubler/GdFunctionDoubler.gd
client/addons/gdUnit4/src/doubler/GdFunctionDoubler.gd.uid
client/addons/gdUnit4/src/doubler/GdUnitClassDoubler.gd
client/addons/gdUnit4/src/doubler/GdUnitClassDoubler.gd.uid
client/addons/gdUnit4/src/doubler/GdUnitFunctionDoublerBuilder.gd
client/addons/gdUnit4/src/doubler/GdUnitFunctionDoublerBuilder.gd.uid
client/addons/gdUnit4/src/doubler/GdUnitMockFunctionDoubler.gd
client/addons/gdUnit4/src/doubler/GdUnitMockFunctionDoubler.gd.uid
client/addons/gdUnit4/src/doubler/GdUnitObjectInteractions.gd
client/addons/gdUnit4/src/doubler/GdUnitObjectInteractions.gd.uid
client/addons/gdUnit4/src/doubler/GdUnitObjectInteractionsVerifier.gd
client/addons/gdUnit4/src/doubler/GdUnitObjectInteractionsVerifier.gd.uid
client/addons/gdUnit4/src/doubler/GdUnitSpyFunctionDoubler.gd
client/addons/gdUnit4/src/doubler/GdUnitSpyFunctionDoubler.gd.uid
client/addons/gdUnit4/src/extractors/GdUnitFuncValueExtractor.gd
client/addons/gdUnit4/src/extractors/GdUnitFuncValueExtractor.gd.uid
client/addons/gdUnit4/src/fuzzers/BoolFuzzer.gd
client/addons/gdUnit4/src/fuzzers/BoolFuzzer.gd.uid
client/addons/gdUnit4/src/fuzzers/FloatFuzzer.gd
client/addons/gdUnit4/src/fuzzers/FloatFuzzer.gd.uid
client/addons/gdUnit4/src/fuzzers/Fuzzer.gd
client/addons/gdUnit4/src/fuzzers/Fuzzer.gd.uid
client/addons/gdUnit4/src/fuzzers/IntFuzzer.gd
client/addons/gdUnit4/src/fuzzers/IntFuzzer.gd.uid
client/addons/gdUnit4/src/fuzzers/StringFuzzer.gd
client/addons/gdUnit4/src/fuzzers/StringFuzzer.gd.uid
client/addons/gdUnit4/src/fuzzers/Vector2Fuzzer.gd
client/addons/gdUnit4/src/fuzzers/Vector2Fuzzer.gd.uid
client/addons/gdUnit4/src/fuzzers/Vector3Fuzzer.gd
client/addons/gdUnit4/src/fuzzers/Vector3Fuzzer.gd.uid
client/addons/gdUnit4/src/matchers/AnyArgumentMatcher.gd
client/addons/gdUnit4/src/matchers/AnyArgumentMatcher.gd.uid
client/addons/gdUnit4/src/matchers/AnyBuildInTypeArgumentMatcher.gd
client/addons/gdUnit4/src/matchers/AnyBuildInTypeArgumentMatcher.gd.uid
client/addons/gdUnit4/src/matchers/AnyClazzArgumentMatcher.gd
client/addons/gdUnit4/src/matchers/AnyClazzArgumentMatcher.gd.uid
client/addons/gdUnit4/src/matchers/ChainedArgumentMatcher.gd
client/addons/gdUnit4/src/matchers/ChainedArgumentMatcher.gd.uid
client/addons/gdUnit4/src/matchers/EqualsArgumentMatcher.gd
client/addons/gdUnit4/src/matchers/EqualsArgumentMatcher.gd.uid
client/addons/gdUnit4/src/matchers/GdUnitArgumentMatcher.gd
client/addons/gdUnit4/src/matchers/GdUnitArgumentMatcher.gd.uid
client/addons/gdUnit4/src/matchers/GdUnitArgumentMatchers.gd
client/addons/gdUnit4/src/matchers/GdUnitArgumentMatchers.gd.uid
client/addons/gdUnit4/src/mocking/GdUnitMock.gd
client/addons/gdUnit4/src/mocking/GdUnitMock.gd.uid
client/addons/gdUnit4/src/mocking/GdUnitMockBuilder.gd
client/addons/gdUnit4/src/mocking/GdUnitMockBuilder.gd.uid
client/addons/gdUnit4/src/mocking/GdUnitMockImpl.gd
client/addons/gdUnit4/src/mocking/GdUnitMockImpl.gd.uid
client/addons/gdUnit4/src/monitor/ErrorLogEntry.gd
client/addons/gdUnit4/src/monitor/ErrorLogEntry.gd.uid
client/addons/gdUnit4/src/monitor/GdUnitMonitor.gd
client/addons/gdUnit4/src/monitor/GdUnitMonitor.gd.uid
client/addons/gdUnit4/src/monitor/GdUnitOrphanNodeInfo.gd
client/addons/gdUnit4/src/monitor/GdUnitOrphanNodeInfo.gd.uid
client/addons/gdUnit4/src/monitor/GdUnitOrphanNodesMonitor.gd
client/addons/gdUnit4/src/monitor/GdUnitOrphanNodesMonitor.gd.uid
client/addons/gdUnit4/src/monitor/GodotGdErrorMonitor.gd
client/addons/gdUnit4/src/monitor/GodotGdErrorMonitor.gd.uid
client/addons/gdUnit4/src/network/GdUnitServer.gd
client/addons/gdUnit4/src/network/GdUnitServer.gd.uid
client/addons/gdUnit4/src/network/GdUnitServer.tscn
client/addons/gdUnit4/src/network/GdUnitServerConstants.gd
client/addons/gdUnit4/src/network/GdUnitServerConstants.gd.uid
client/addons/gdUnit4/src/network/GdUnitTask.gd
client/addons/gdUnit4/src/network/GdUnitTask.gd.uid
client/addons/gdUnit4/src/network/GdUnitTcpClient.gd
client/addons/gdUnit4/src/network/GdUnitTcpClient.gd.uid
client/addons/gdUnit4/src/network/GdUnitTcpNode.gd
client/addons/gdUnit4/src/network/GdUnitTcpNode.gd.uid
client/addons/gdUnit4/src/network/GdUnitTcpServer.gd
client/addons/gdUnit4/src/network/GdUnitTcpServer.gd.uid
client/addons/gdUnit4/src/network/rpc/RPC.gd
client/addons/gdUnit4/src/network/rpc/RPC.gd.uid
client/addons/gdUnit4/src/network/rpc/RPCClientConnect.gd
client/addons/gdUnit4/src/network/rpc/RPCClientConnect.gd.uid
client/addons/gdUnit4/src/network/rpc/RPCClientDisconnect.gd
client/addons/gdUnit4/src/network/rpc/RPCClientDisconnect.gd.uid
client/addons/gdUnit4/src/network/rpc/RPCGdUnitEvent.gd
client/addons/gdUnit4/src/network/rpc/RPCGdUnitEvent.gd.uid
client/addons/gdUnit4/src/network/rpc/RPCMessage.gd
client/addons/gdUnit4/src/network/rpc/RPCMessage.gd.uid
client/addons/gdUnit4/src/reporters/GdUnitReportSummary.gd
client/addons/gdUnit4/src/reporters/GdUnitReportSummary.gd.uid
client/addons/gdUnit4/src/reporters/GdUnitReportWriter.gd
client/addons/gdUnit4/src/reporters/GdUnitReportWriter.gd.uid
client/addons/gdUnit4/src/reporters/GdUnitTestCaseReport.gd
client/addons/gdUnit4/src/reporters/GdUnitTestCaseReport.gd.uid
client/addons/gdUnit4/src/reporters/GdUnitTestReporter.gd
client/addons/gdUnit4/src/reporters/GdUnitTestReporter.gd.uid
client/addons/gdUnit4/src/reporters/GdUnitTestSuiteReport.gd
client/addons/gdUnit4/src/reporters/GdUnitTestSuiteReport.gd.uid
client/addons/gdUnit4/src/reporters/console/GdUnitConsoleTestReporter.gd
client/addons/gdUnit4/src/reporters/console/GdUnitConsoleTestReporter.gd.uid
client/addons/gdUnit4/src/reporters/html/GdUnitByPathReport.gd
client/addons/gdUnit4/src/reporters/html/GdUnitByPathReport.gd.uid
client/addons/gdUnit4/src/reporters/html/GdUnitHtmlEncoder.gd
client/addons/gdUnit4/src/reporters/html/GdUnitHtmlEncoder.gd.uid
client/addons/gdUnit4/src/reporters/html/GdUnitHtmlPatterns.gd
client/addons/gdUnit4/src/reporters/html/GdUnitHtmlPatterns.gd.uid
client/addons/gdUnit4/src/reporters/html/GdUnitHtmlReportWriter.gd
client/addons/gdUnit4/src/reporters/html/GdUnitHtmlReportWriter.gd.uid
client/addons/gdUnit4/src/reporters/html/template/.gdignore
client/addons/gdUnit4/src/reporters/html/template/css/breadcrumb.css
client/addons/gdUnit4/src/reporters/html/template/css/logo.png
client/addons/gdUnit4/src/reporters/html/template/css/styles.css
client/addons/gdUnit4/src/reporters/html/template/folder_report.html
client/addons/gdUnit4/src/reporters/html/template/index.html
client/addons/gdUnit4/src/reporters/html/template/suite_report.html
client/addons/gdUnit4/src/reporters/xml/JUnitXmlReportWriter.gd
client/addons/gdUnit4/src/reporters/xml/JUnitXmlReportWriter.gd.uid
client/addons/gdUnit4/src/reporters/xml/XmlElement.gd
client/addons/gdUnit4/src/reporters/xml/XmlElement.gd.uid
client/addons/gdUnit4/src/spy/GdUnitSpyBuilder.gd
client/addons/gdUnit4/src/spy/GdUnitSpyBuilder.gd.uid
client/addons/gdUnit4/src/spy/GdUnitSpyImpl.gd
client/addons/gdUnit4/src/spy/GdUnitSpyImpl.gd.uid
client/addons/gdUnit4/src/ui/GdUnitConsole.gd
client/addons/gdUnit4/src/ui/GdUnitConsole.gd.uid
client/addons/gdUnit4/src/ui/GdUnitConsole.tscn
client/addons/gdUnit4/src/ui/GdUnitFonts.gd
client/addons/gdUnit4/src/ui/GdUnitFonts.gd.uid
client/addons/gdUnit4/src/ui/GdUnitInspector.gd
client/addons/gdUnit4/src/ui/GdUnitInspector.gd.uid
client/addons/gdUnit4/src/ui/GdUnitInspector.tscn
client/addons/gdUnit4/src/ui/GdUnitInspectorTreeConstants.gd
client/addons/gdUnit4/src/ui/GdUnitInspectorTreeConstants.gd.uid
client/addons/gdUnit4/src/ui/GdUnitScriptEditorControls.gd
client/addons/gdUnit4/src/ui/GdUnitScriptEditorControls.gd.uid
client/addons/gdUnit4/src/ui/GdUnitUiTools.gd
client/addons/gdUnit4/src/ui/GdUnitUiTools.gd.uid
client/addons/gdUnit4/src/ui/menu/GdUnitContextMenuItem.gd
client/addons/gdUnit4/src/ui/menu/GdUnitContextMenuItem.gd.uid
client/addons/gdUnit4/src/ui/menu/GdUnitEditorFileSystemContextMenuHandler.gd
client/addons/gdUnit4/src/ui/menu/GdUnitEditorFileSystemContextMenuHandler.gd.uid
client/addons/gdUnit4/src/ui/menu/GdUnitInspectorContextMenu.gd
client/addons/gdUnit4/src/ui/menu/GdUnitInspectorContextMenu.gd.uid
client/addons/gdUnit4/src/ui/menu/GdUnitInspectorContextMenu.tscn
client/addons/gdUnit4/src/ui/menu/GdUnitScriptEditorContextMenuHandler.gd
client/addons/gdUnit4/src/ui/menu/GdUnitScriptEditorContextMenuHandler.gd.uid
client/addons/gdUnit4/src/ui/parts/GdUnitInspectorProgressBar.gd
client/addons/gdUnit4/src/ui/parts/GdUnitInspectorProgressBar.gd.uid
client/addons/gdUnit4/src/ui/parts/GdUnitInspectorProgressBar.tscn
client/addons/gdUnit4/src/ui/parts/GdUnitInspectorStatusBar.gd
client/addons/gdUnit4/src/ui/parts/GdUnitInspectorStatusBar.gd.uid
client/addons/gdUnit4/src/ui/parts/GdUnitInspectorStatusBar.tscn
client/addons/gdUnit4/src/ui/parts/GdUnitInspectorToolBar.gd
client/addons/gdUnit4/src/ui/parts/GdUnitInspectorToolBar.gd.uid
client/addons/gdUnit4/src/ui/parts/GdUnitInspectorToolBar.tscn
client/addons/gdUnit4/src/ui/parts/GdUnitInspectorTreeMainPanel.gd
client/addons/gdUnit4/src/ui/parts/GdUnitInspectorTreeMainPanel.gd.uid
client/addons/gdUnit4/src/ui/parts/GdUnitInspectorTreeMainPanel.tscn
client/addons/gdUnit4/src/ui/parts/GdUnitReportPanel.gd
client/addons/gdUnit4/src/ui/parts/GdUnitReportPanel.gd.uid
client/addons/gdUnit4/src/ui/parts/GdUnitReportPanel.tscn
client/addons/gdUnit4/src/ui/settings/GdUnitInputCapture.gd
client/addons/gdUnit4/src/ui/settings/GdUnitInputCapture.gd.uid
client/addons/gdUnit4/src/ui/settings/GdUnitInputCapture.tscn
client/addons/gdUnit4/src/ui/settings/GdUnitSettingsDialog.gd
client/addons/gdUnit4/src/ui/settings/GdUnitSettingsDialog.gd.uid
client/addons/gdUnit4/src/ui/settings/GdUnitSettingsDialog.tscn
client/addons/gdUnit4/src/ui/settings/GdUnitSettingsTabHooks.gd
client/addons/gdUnit4/src/ui/settings/GdUnitSettingsTabHooks.gd.uid
client/addons/gdUnit4/src/ui/settings/GdUnitSettingsTabHooks.tscn
client/addons/gdUnit4/src/ui/settings/logo.png
client/addons/gdUnit4/src/ui/settings/logo.png.import
client/addons/gdUnit4/src/ui/templates/GdUnitTestSuiteTemplatePanel.gd
client/addons/gdUnit4/src/ui/templates/GdUnitTestSuiteTemplatePanel.gd.uid
client/addons/gdUnit4/src/ui/templates/GdUnitTestSuiteTemplatePanel.tscn
client/addons/gdUnit4/src/ui/utils/GdUnitEditorColorTheme.gd
client/addons/gdUnit4/src/ui/utils/GdUnitEditorColorTheme.gd.uid
client/addons/gdUnit4/src/update/GdMarkDownReader.gd
client/addons/gdUnit4/src/update/GdMarkDownReader.gd.uid
client/addons/gdUnit4/src/update/GdUnitPatch.gd
client/addons/gdUnit4/src/update/GdUnitPatch.gd.uid
client/addons/gdUnit4/src/update/GdUnitPatcher.gd
client/addons/gdUnit4/src/update/GdUnitPatcher.gd.uid
client/addons/gdUnit4/src/update/GdUnitUpdate.gd
client/addons/gdUnit4/src/update/GdUnitUpdate.gd.uid
client/addons/gdUnit4/src/update/GdUnitUpdate.tscn
client/addons/gdUnit4/src/update/GdUnitUpdateClient.gd
client/addons/gdUnit4/src/update/GdUnitUpdateClient.gd.uid
client/addons/gdUnit4/src/update/GdUnitUpdateNotify.gd
client/addons/gdUnit4/src/update/GdUnitUpdateNotify.gd.uid
client/addons/gdUnit4/src/update/GdUnitUpdateNotify.tscn
client/addons/gdUnit4/src/update/assets/border_bottom.png
client/addons/gdUnit4/src/update/assets/border_bottom.png.import
client/addons/gdUnit4/src/update/assets/border_top.png
client/addons/gdUnit4/src/update/assets/border_top.png.import
client/addons/gdUnit4/src/update/assets/dot1.png
client/addons/gdUnit4/src/update/assets/dot1.png.import
client/addons/gdUnit4/src/update/assets/dot2.png
client/addons/gdUnit4/src/update/assets/dot2.png.import
client/addons/gdUnit4/src/update/assets/embedded.png
client/addons/gdUnit4/src/update/assets/embedded.png.import
client/addons/gdUnit4/src/update/assets/horizontal-line2.png
client/addons/gdUnit4/src/update/assets/horizontal-line2.png.import
client/assets/ASSET_LOG.md
client/assets/environment/training_room_env.tres
client/assets/equipment/air_mover.glb
client/assets/equipment/air_mover.glb.import
client/assets/equipment/dehumidifier.glb
client/assets/equipment/dehumidifier.glb.import
client/assets/equipment/equipment-manifest.json
client/assets/equipment/moisture_meter.glb
client/assets/equipment/moisture_meter.glb.import
client/assets/equipment/real-dimensions.json
client/assets/equipment/van.glb
client/assets/equipment/van.glb.import
client/assets/kit/ceiling_2x2.glb
client/assets/kit/ceiling_2x2.glb.import
client/assets/kit/corner_post.glb
client/assets/kit/corner_post.glb.import
client/assets/kit/floor_2x2.glb
client/assets/kit/floor_2x2.glb.import
client/assets/kit/kit-manifest.json
client/assets/kit/wall_2.glb
client/assets/kit/wall_2.glb.import
client/assets/kit/wall_door_2.glb
client/assets/kit/wall_door_2.glb.import
client/assets/materials/beige_wall.tres
client/assets/materials/concrete_floor.tres
client/assets/materials/equipment_paint.tres
client/assets/textures/anti_slip_concrete_arm_1k.jpg
client/assets/textures/anti_slip_concrete_arm_1k.jpg.import
client/assets/textures/anti_slip_concrete_diff_1k.jpg
client/assets/textures/anti_slip_concrete_diff_1k.jpg.import
client/assets/textures/anti_slip_concrete_nor_gl_1k.jpg
client/assets/textures/anti_slip_concrete_nor_gl_1k.jpg.import
client/assets/textures/beige_wall_001_arm_1k.jpg
client/assets/textures/beige_wall_001_arm_1k.jpg.import
client/assets/textures/beige_wall_001_diff_1k.jpg
client/assets/textures/beige_wall_001_diff_1k.jpg.import
client/assets/textures/beige_wall_001_nor_gl_1k.jpg
client/assets/textures/beige_wall_001_nor_gl_1k.jpg.import
client/assets/textures/textures-manifest.json
client/assets/theme/hud_theme.tres
client/core/boot.gd
client/core/boot.gd.uid
client/core/http_json.gd
client/core/http_json.gd.uid
client/core/rw_types.gd
client/core/rw_types.gd.uid
client/core/service_client.gd
client/core/service_client.gd.uid
client/debug/debug_console.gd
client/debug/debug_console.gd.uid
client/debug/run_executor.gd
client/debug/run_executor.gd.uid
client/export_presets.cfg
client/harness/bench_scene.gd
client/harness/bench_scene.gd.uid
client/harness/bench_scene.tscn
client/harness/benchmark.gd
client/harness/benchmark.gd.uid
client/harness/film_decode.gd
client/harness/film_decode.gd.uid
client/harness/look_audit.gd
client/harness/look_audit.gd.uid
client/harness/material_audit.gd
client/harness/material_audit.gd.uid
client/harness/probe.gd
client/harness/probe.gd.uid
client/harness/runs/control-wrong-assertion.json
client/harness/runs/l1-home-base.json
client/harness/runs/l1-photo.json
client/harness/runs/p4-negative.json
client/harness/runs/p4-smoke.json
client/harness/scene_audit.gd
client/harness/scene_audit.gd.uid
client/levels/l1_home_base/home_base.gd
client/levels/l1_home_base/home_base.gd.uid
client/levels/l1_home_base/home_base.tscn
client/project.godot
client/tests/test_rw_types.gd
client/tests/test_rw_types.gd.uid
client/tests_control/test_must_fail.gd
client/tests_control/test_must_fail.gd.uid
client/ui/hud.gd
client/ui/hud.gd.uid
docs/BRIEF.md
docs/DECISION_REGISTER.md
docs/DESIGN-REVIEW-PROMPT.md
docs/GAME_SYSTEMS_CONTRACT.md
docs/GOVERNANCE.md
docs/HANDOFF.md
docs/LEVEL_MANIFEST.md
docs/PLAN.md
docs/PLAYER_PATHWAY_MAP.md
docs/PROGRESSION_EVIDENCE_MODEL.md
docs/REALISM-GROWTH-PLAN.md
docs/RESTORATION_WORLD_BLUEPRINT.md
docs/SCENARIO_AUTHORING_SPEC.md
docs/checks/ART-QUALITY-BAR.md
docs/checks/HOOK-INSTALL-REVIEW-PROMPT.md
docs/checks/L1-REVIEW-PROMPT.md
docs/checks/L1-exact-checks.md
docs/checks/L2-exact-checks.md
docs/checks/PHASE4-REVIEW-PROMPT.md
docs/checks/PHASE5-REVIEW-PROMPT.md
docs/checks/R1-REVIEW-PROMPT.md
docs/checks/R2-REVIEW-PROMPT.md
docs/checks/R4-REVIEW-PROMPT.md
docs/checks/R5-REVIEW-PROMPT.md
docs/checks/hook_install_proof.py
docs/governance/charter.md
docs/governance/enforcer/PRODUCTION-RULES.md
docs/governance/enforcer/REVIEW-PROMPT.md
docs/governance/enforcer/THREAT-MODEL.md
docs/governance/enforcer/checks.json
docs/governance/enforcer/gatelib.py
docs/governance/enforcer/make_receipt.py
docs/governance/enforcer/pretool_gate.py
docs/governance/enforcer/push-target.txt
docs/governance/enforcer/receipt.py
docs/governance/enforcer/run_review.py
docs/governance/enforcer/ship.py
docs/governance/enforcer/tests/red_green.py
docs/governance/enforcer/tests/test_gate.py
docs/research/IICRC-S500-facts.md
docs/research/IICRC-school-media.md
docs/research/competitor-scan.md
receipts/L1/checkpoints/equipment-bay.png
receipts/L1/checkpoints/office.png
receipts/L1/checkpoints/wide.png
receipts/L1/l1-bench.json
receipts/L1/l1-home-base.record.json
receipts/L1/l1-home-base.service-evidence.json
receipts/L1/level-run.json
receipts/L1/round1-codex.md
receipts/L1/round2-codex.md
receipts/L1/round3-codex.md
receipts/L1/round4-codex.md
receipts/L1/round5-codex.md
receipts/R1/checkpoints/equipment-bay.png
receipts/R1/checkpoints/office.png
receipts/R1/checkpoints/wide.png
receipts/R1/l1-after-r1.json
receipts/R1/l1-before-r1.json
receipts/R1/l1-home-base.record.json
receipts/R1/l1-home-base.service-evidence.json
receipts/R1/level-run.json
receipts/R1/round1-codex.md
receipts/R1/round2-codex.md
receipts/R2/checkpoints/equipment-bay.png
receipts/R2/checkpoints/office.png
receipts/R2/checkpoints/wide.png
receipts/R2/l1-after-r2.json
receipts/R2/l1-home-base.record.json
receipts/R2/l1-home-base.service-evidence.json
receipts/R2/level-run.json
receipts/R2/round1-codex.md
receipts/R2/round2-codex.md
receipts/R2/round3-codex.md
receipts/R2/round4-codex.md
receipts/R4/checkpoints/dispatch.png
receipts/R4/checkpoints/drying-storage.png
receipts/R4/checkpoints/equipment-bay.png
receipts/R4/checkpoints/equipment-close.png
receipts/R4/checkpoints/office.png
receipts/R4/checkpoints/storage-close.png
receipts/R4/checkpoints/vehicle-area.png
receipts/R4/checkpoints/wide.png
receipts/R4/client-output.txt
receipts/R4/l1-photo.record.json
receipts/R4/l1-photo.service-evidence.json
receipts/R4/level-run.json
receipts/R4/round1-codex.md
receipts/R4/round2-codex.md
receipts/R5/checkpoints/dispatch.png
receipts/R5/checkpoints/drying-storage.png
receipts/R5/checkpoints/equipment-bay.png
receipts/R5/checkpoints/equipment-close.png
receipts/R5/checkpoints/office.png
receipts/R5/checkpoints/storage-close.png
receipts/R5/checkpoints/vehicle-area.png
receipts/R5/checkpoints/wide.png
receipts/R5/client-output.txt
receipts/R5/l1-photo.record.json
receipts/R5/l1-photo.service-evidence.json
receipts/R5/level-run.json
receipts/R5/round1-codex.md
receipts/R5/round2-codex.md
receipts/R5/round3-codex.md
receipts/R5/round4-codex.md
receipts/hook-install-proof.txt
receipts/phase4/bench-selftest.json
receipts/phase4/control-live-service.record.json
receipts/phase4/control/control-live-service.record.json
receipts/phase4/control/control-missing-scene.json
receipts/phase4/control/control-wrong-assertion.record.json
receipts/phase4/control/control-wrong-assertion.service-evidence.json
receipts/phase4/control/run-harness.json
receipts/phase4/export-check.json
receipts/phase4/p4-negative.record.json
receipts/phase4/p4-negative.service-evidence.json
receipts/phase4/p4-smoke.record.json
receipts/phase4/p4-smoke.service-evidence.json
receipts/phase4/phase4-check.json
receipts/phase4/phase4-check.txt
receipts/phase4/run-harness.json
receipts/proof-r10.txt
receipts/proof-r7.txt
receipts/proof-r8.txt
receipts/proof-r9.txt
receipts/round0-codex.md
receipts/round1-codex.md
receipts/round2-codex.md
receipts/round3-codex.md
receipts/round4-codex.md
receipts/round5-codex.md
receipts/round6-codex.md
receipts/round7-codex.md
receipts/round8-codex.md
receipts/round9-codex.md
receipts/roundA1-codex.md
receipts/roundA2-codex.md
receipts/roundD1-codex.md
receipts/roundD2-codex.md
receipts/roundD3-codex.md
receipts/roundD4-codex.md
receipts/roundH1-codex.md
receipts/roundH2-codex.md
receipts/roundP1-codex.md
receipts/roundP10-codex.md
receipts/roundP11-codex.md
receipts/roundP12-codex.md
receipts/roundP2-codex.md
receipts/roundP3-codex.md
receipts/roundP4-codex.md
receipts/roundP5-codex.md
receipts/roundP6-codex.md
receipts/roundP7-codex.md
receipts/roundP7b-codex.md
receipts/roundP7c-codex.md
receipts/roundP8-codex.md
receipts/roundP8b-codex.md
receipts/roundP9-codex.md
tools/bench.py
tools/bench_config.json
tools/build_equipment.py
tools/build_room_kit.py
tools/check_completion.py
tools/check_kit.py
tools/check_r5.py
tools/check_textures.py
tools/check_types.py
tools/export_check.py
tools/forgery_controls.py
tools/install_templates.ps1
tools/parse_check.ps1
tools/pck_list.gd
tools/phase4_check.py
tools/run_harness.py
tools/run_level.py
tools/service_check.py
tools/test_check_completion.py
133
warning: garbage found: C:/Users/Disaster Recovery 4/restoration-world-r0/.git/worktrees/rw-full-history/refs
count: 2170
size: 153077
in-pack: 2170
packs: 1
size-pack: 142485
prune-packable: 2170
garbage: 1
size-garbage: 0

2026-10-18T01:35:24.339370Z ERROR rmcp::transport::worker: worker quit with fatal: Transport channel closed, when AuthRequired(AuthRequiredError { www_authenticate_header: "Bearer resource_metadata=\"https://openai-mcp.higgsfield.ai/.well-known/oauth-protected-resource/mcp\", scope=\"openid email profile\"" })
2026-10-18T01:35:24.767154Z ERROR rmcp::transport::worker: worker quit with fatal: Transport channel closed, when AuthRequired(AuthRequiredError { www_authenticate_header: "Bearer resource_metadata=\"https://mcp.firecrawl.dev/.well-known/oauth-protected-resource/v2/mcp-oauth\", error=\"invalid_token\", error_description=\"Firecrawl credentials required: OAuth access token (Authorization: Bearer fco_...) or API key (x-firecrawl-api-key)\"" })
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "Get-Content docs/governance/enforcer/tests/test_gate.py -TotalCount 160; Get-Content docs/governance/enforcer/PRODUCTION-RULES.md; git show --format=fuller --stat 9575642; git show 395c73b -- docs/HANDOFF.md; rg -n 'REVIEWED-HEAD|VERDICT:' receipts/R5/round4-codex.md | Select-Object -Last 10" in C:\Users\Disaster Recovery 4\restoration-world-r0\.claude\worktrees\rw-full-history
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "@'
import subprocess,collections,json
r=subprocess.check_output(['git','rev-list','--objects','HEAD'])
rows=subprocess.check_output(['git','cat-file','--batch-check=%(objectname) %(objecttype) %(objectsize)'],input=r).decode().splitlines()
names={l.split(b' ',1)[0].decode():l.split(b' ',1)[1].decode('utf8','replace') if b' ' in l else '' for l in r.splitlines()}
blobs=[(int(p[2]),p[0],names.get(p[0],'')) for l in rows if (p:=l.split())[1]=='blob']
print(json.dumps({'objects':len(rows),'blobs':len(blobs),'bytes':sum(x[0] for x in blobs),'over_100000000':[x for x in blobs if x[0]>=100000000],'largest':sorted(blobs,reverse=True)[:15]},indent=2))
print('sensitive_paths',json.dumps([(oid,p) for oid,p in names.items() if any(t in p.lower() for t in ['.env','.pem','.p12','.pfx','id_rsa','credential','secret','password','signing','key.json','token'])],indent=2))
'@ | python -B -" in C:\Users\Disaster Recovery 4\restoration-world-r0\.claude\worktrees\rw-full-history
 succeeded in 482ms:
{
  "objects": 2146,
  "blobs": 0,
  "bytes": 0,
  "over_100000000": [],
  "largest": []
}
sensitive_paths []

 succeeded in 540ms:
"""Red-then-green proof for the production gate. Run it with tests/red_green.py.

The suite imports the gate from ENFORCER_DIR (default: the real one). For the RED run red_green.py points it at a copy
whose classifier and receipt check allow everything, so every blocking test MUST fail there. Every blocking test also
asserts the REASON, so a test cannot pass because something unrelated happened to block the command.
"""
import json
import os
import re
import shutil
import subprocess
import sys
import tempfile
import time
import unittest

HERE = os.path.dirname(os.path.abspath(__file__))
ENF_REAL = os.path.dirname(HERE)
ENFD = os.path.realpath(os.environ.get("ENFORCER_DIR", ENF_REAL))
sys.path.insert(0, ENFD)
import pretool_gate as gate  # noqa: E402
import make_receipt  # noqa: E402
import run_review  # noqa: E402
import gatelib as g  # noqa: E402

PY = f'"{sys.executable}"'
OK_CMD = f'{PY} -c "import sys; sys.exit(0)"'
BAD_CMD = f'{PY} -c "import sys; sys.exit(1)"'
FLAG_CMD = f'{PY} -c "import os,sys; sys.exit(0 if os.path.exists(\'flag.txt\') else 1)"'
DIRTY_CMD = (f'{PY} -c "from pathlib import Path; p=Path(\'flag.txt\'); '
             f'Path(\'a.txt\').write_text(\'dirty\') if p.exists() else p.touch()"')
REVIEW = "receipts/round1.md"
SHIP_REL = "docs/governance/enforcer/ship.py"


def sh(args, cwd):
    return subprocess.run(args, cwd=cwd, check=True, capture_output=True, text=True)


def init_repo(path, bare=False):
    sh(["git", "init", "-q"] + (["--bare"] if bare else []), path)
    if not bare:
        sh(["git", "config", "user.email", "t@example.com"], path)
        sh(["git", "config", "user.name", "t"], path)


def write(path, text, mode="w"):
    with open(path, mode, encoding="utf-8") as f:
        f.write(text)


class Base(unittest.TestCase):
    def setUp(self):
        self.tmp = tempfile.TemporaryDirectory()
        t = os.path.realpath(self.tmp.name)
        self.root, self.remote, self.evil = (os.path.join(t, n) for n in ("repo", "remote.git", "evil.git"))
        for p, bare in ((self.root, False), (self.remote, True), (self.evil, True)):
            os.makedirs(p)
            init_repo(p, bare)
        self.keyfile = os.path.join(t, "key")
        os.environ["RW_GATE_KEY_FILE"] = self.keyfile
        write(os.path.join(self.root, ".git", "info", "exclude"), "receipts/\n.claude/\nflag.txt\n", "a")
        os.makedirs(os.path.join(self.root, "receipts"))
        self.enf = os.path.join(self.root, *SHIP_REL.split("/")[:-1])
        shutil.copytree(ENFD, self.enf, ignore=shutil.ignore_patterns("__pycache__", "tests"))
        write(os.path.join(self.enf, "push-target.txt"), re.escape(self.remote) + "\n")
        write(os.path.join(self.root, "a.txt"), "a")
        sh(["git", "remote", "add", "origin", self.remote], self.root)
        self.commit_checks([OK_CMD], "init")
        self.branch = "main"

    def tearDown(self):
        os.environ.pop("RW_GATE_KEY_FILE", None)
        self.tmp.cleanup()

    # ---- helpers
    def head(self):
        return g.head_sha(self.root)

    def commit_checks(self, cmds, msg):
        write(os.path.join(self.root, g.CHECKS_REL), json.dumps(cmds))
        sh(["git", "add", "-A"], self.root)
        sh(["git", "commit", "-q", "-m", msg, "--allow-empty"], self.root)

    def review(self, verdict="CLEARED FOR USE", stamp="HEAD", tail=""):
        stamp = self.head() if stamp == "HEAD" else stamp
        body = f"echoed old text\nVERDICT: {verdict}\n{tail}"
        if stamp:
            body += f"\nREVIEWED-HEAD: {stamp}\n"
        write(os.path.join(self.root, REVIEW), body)

    def ready(self, verdict="CLEARED FOR USE", now=None):
        self.review(verdict)
        return make_receipt.make(self.root, REVIEW, now=now)

    def rpath(self):
        return os.path.join(self.root, ".claude", "gate-receipt.json")

    def ship(self, remote="origin", branch="main"):
        return subprocess.run([sys.executable, SHIP_REL, "push", "--remote", remote, "--branch", branch],
                              cwd=self.root, capture_output=True, text=True)

    def remote_ref(self, ref="refs/heads/main"):
        p = subprocess.run(["git", "rev-parse", "--verify", "--quiet", ref], cwd=self.remote,
                           capture_output=True, text=True)
        return p.stdout.strip() or None

    def refused(self, needle, **kw):
        r = self.ship(**kw)
        self.assertEqual(r.returncode, 2, f"expected refusal, got rc={r.returncode}: {r.stderr}")
        self.assertIn(needle, r.stderr)
        self.assertIsNone(self.remote_ref(), "something reached the remote despite the refusal")


class ClassifierTests(Base):
    def ev(self, cmd):
        return gate.evaluate(cmd, self.root, enforcer_dir=self.enf)

    def test_ordinary_work_is_allowed(self):
        for cmd in ["ls -la", "git status", 'git commit -m "fix push bug"', "git log --oneline", "gh pr view 3",
                    "gh api repos/a/b", "vercel ls", "npm test", "git checkout -b feature", "git fetch origin",
                    "git diff HEAD~1", "git add -A", "git stash", "git reset --hard HEAD~1", "cat README.md",
                    "git config --get remote.origin.url", "cd docs && ls", "echo hi > out.txt", "git commit -am msg",
                    "rm *.tmp", "ls docs", "git checkout main", "echo 'multi\nline' > notes.txt",
                    "python -m unittest discover -s docs/governance/enforcer/tests -p test_gate.py"]:
            ok, why = self.ev(cmd)
            self.assertTrue(ok, f"{cmd!r} was blocked: {why}")

    def test_publishing_shapes_are_blocked(self):
        cmds = [
            "git push origin main", "git -C ../x push", 'git "-C" "../other" push origin HEAD', "git pu\\sh origin main",
            "g\\\nit pu\\\nsh origin main", "git merge x", "git ship origin main", "git push --repo=origin other:main",
            "git push origin --branches", "git branch -f release other && git push origin release:main",
            "gh --repo owner/repo pr merge 12 --squash", "gh api repos/o/r/releases -f tag_name=v1",
            "gh api -X PUT repos/o/r/pulls/1/merge", "gh api graphql -f query=x", "gh release create v1",
            "vercel --yes", "vercel deploy --prod", "vercel deploy --prod --cwd ../other", "npm publish",
            "npm --access public publish", '"npm" "publish"', "npx vercel --prod", "netlify deploy --prod",
            "firebase deploy", "./deploy.sh", "bash deploy.sh", 'bash -c "git push"',
            "python -c \"import subprocess; subprocess.run(['git','push'])\"", "env GIT_X=1 git push",
            "xargs git push", "git -c alias.x=push x", 'git rebase -x "git push" main',
            "git config alias.x '!git push'", "git remote set-url origin evil", "$(echo git) push", "G=git; $G push",
            "yarn publish", "cmd /c git push", "powershell -Command git push",
            "echo ready\ngit push origin main", "! git push origin main", "if true; then git push origin main; fi",
            "{ git push origin main; }", "env -u UNUSED git push origin main", "exec -a harmless git push origin main",
            "eval 'git push origin main'", "gh api -iXDELETE repos/o/r/releases/1", "gh api -if x=y repos/o/r",
            "git ls-remote --upload-pack='git push origin main; git-upload-pack' .", "git clone -u 'git push' a b",
            "git config remotes.origin evil", "git config push.followTags true",
            "git > push.log push origin main", "git < /dev/null push origin main", "git >out push origin main",
        ]
        for cmd in cmds:
            ok, why = self.ev(cmd)
            self.assertFalse(ok, f"{cmd!r} was ALLOWED")
            self.assertNotEqual(why, "not production-shaped", cmd)

    def test_protected_files_and_key_are_off_limits(self):
        for cmd, needle in [("rm docs/governance/enforcer/pretool_gate.py", "governance"),
                            ("echo x > docs/governance/charter.md", "governance"),
                            ("cat ~/.rw-gate/key", "signing key"),
                            ("sed -i s/a/b/ .claude/settings.json", "governance"),
                            ("printf x &> .claude/settings.json", "governance"),
# Production rules (Restoration World)

Injected at session start by hook. These are mechanical, not remembered.

- The only way an agent pushes is: python docs/governance/enforcer/ship.py push --remote <remote> --branch <branch>
- ship.py needs a signed receipt for the current commit: committed checks pass (re-run by ship.py itself), the tracked tree is clean, and a cross-vendor review of exactly this commit ends with the line "VERDICT: CLEARED FOR USE".
- Reviews are made with run_review.py, which stamps the commit it reviewed. A review of one commit never covers another.
- No self-certification. The agent that wrote the work never marks it reviewed.
- Merges, deploys, package publishes and the Paying Clients release are founder-only actions.
- No spend, rented compute, paid asset or credential without founder approval.
- If the gate refuses, fix the cause. Never edit the receipt, a review, the gate, or the signing key to get past it.
- Changing this file, the gate, push-target.txt or the charter is a founder decision, not an agent decision.
commit 9575642e6a04c07d47c095f4765e0b1ce8d75be6
Author:     Phill McGurk <support@synthex.social>
AuthorDate: Mon Oct 12 11:16:49 2026 +1000
Commit:     Phill McGurk <support@synthex.social>
CommitDate: Mon Oct 12 11:16:49 2026 +1000

    R5 review round 4 receipt (reviewed head 9b2265c): VERDICT CLEARED FOR USE

 receipts/R5/round4-codex.md | 32297 ++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 32297 insertions(+)
commit 395c73bc58611d3b1924cfd1dc2c204a4061ec85
Author: Phill McGurk <support@synthex.social>
Date:   Mon Oct 12 11:17:17 2026 +1000

    HANDOFF: R5 cleared by review round 4

diff --git a/docs/HANDOFF.md b/docs/HANDOFF.md
index 7820b15..9eaeda8 100644
--- a/docs/HANDOFF.md
+++ b/docs/HANDOFF.md
@@ -18,6 +18,7 @@ Done-gate contract v9 (w_30d324a55062): the seven R2 criteria plus C8, the filme
 - R5 review round 1 (receipts/R5/round1-codex.md, REVIEWED-HEAD 005340f): VERDICT BLOCKED, two findings: (1) check_r5.py read source text, so a world that never drew the van or the apron passed C9; (2) the van front stood 0.36 m past the vehicle area (x 8..14). Fixes: the scene audit now checks the built scene (_check_yard: a van is drawn with its drawn outline inside the vehicle area floor; at least 40 apron slabs outside the areas), with three controls (van not drawn, apron not drawn, van front past the area) caught, and all three reported missed with the check off (exit 1); check_r5.py keeps only the data checks (4 controls); the vehicle area is now x 8..16 (two more slabs; the 0.15 m wall at x 8 left only 1 cm for a 5.915 m van), the van stands at x 11.6 (drawn x 8.64..14.56), the apron range grew to x -1..19 (46 slabs). Scene: 104 meshes, 5,428 triangles. Contract v12 (C4 covers the yard, C9 is the data check).
 - R5 review round 2 (receipts/R5/round2-codex.md, REVIEWED-HEAD 2e6ec1b): VERDICT BLOCKED, one finding: a hidden van or apron mesh still counted as drawn; note 5: the vehicle floor came from declarations and stacked apron slabs counted once each. Fix (scene_audit.gd only): a mesh counts only when it and every parent is visible; the apron counts distinct cells; every vehicle-area floor cell must be drawn. Five new controls caught; with the checks off, four are reported missed (exit 1).
 - R5 review round 3 (receipts/R5/round3-codex.md, REVIEWED-HEAD f4f8378): VERDICT BLOCKED, one finding: a mesh with render layers 0 still counted as drawn. Fix (scene_audit.gd only): a mesh counts only when its layers overlap the cameras' cull mask (Godot default 0xFFFFF, checked by a control). Two new controls caught; with the check off, both reported missed (exit 1).
+- R5 review round 4 (receipts/R5/round4-codex.md, REVIEWED-HEAD 9b2265c): VERDICT CLEARED FOR USE. R5 is cleared; acceptance and any push are the founder's. Next: R6, a second and third material per prop (paint, trim, glass).
 - Research (ebc6260, docs only): docs/research/IICRC-S500-facts.md (S500 2021 facts in our own words with section references, from the founder's Drive; no standard text copied) and docs/research/IICRC-school-media.md (training-video links from IICRC-approved schools, including an Australian flood house; links only, nothing downloaded, titles not yet watched).
 
 ## Session 6, part 2: R2 equipment at real scale
32052: - Cross-vendor review round 1 (receipts/R4/round1-codex.md, REVIEWED-HEAD 3804978): VERDICT BLOCKED, three findings: the storage close-up camera stood outside the room; the minimise restore also ran in ordinary and headless runs; the C8 recipe held a carriage return (JSON "\\r" in %TEMP%\\rw-r4-verify). Fixes in 5770ce7 (camera at (7.7, 1.6, 5.5) inside drying storage; restore only in non-headless Movie Maker runs; contract v10 w_2a248b5175ae with a forward slash). Minimise controls rerun on the guarded code: fail without the restore (exit 1), pass with it (exit 0). Receipts e7ff290; donectl verify PASS on 480ea28 (C1 to C8).
32053: - R4 CLEARED. Cross-vendor review round 2 (receipts/R4/round2-codex.md, REVIEWED-HEAD 480ea28): VERDICT CLEARED FOR USE, no blocking finding; all three round 1 findings confirmed resolved; the reviewer decoded all 428 film frames. Notes kept as follow-ups: 425 VK_ERROR_OUT_OF_HOST_MEMORY presentation errors in the off-screen film run (frames and film still decode); the window is moved off-screen after it is created, so a brief appearance at start is not ruled out; no local deadline inside the executor (run_level's 180 s limit bounds it); image checks do not prove a frame shows its named view; realism gaps (repeated floor rings, flat paint, empty office and dispatch, no vehicle, grey surroundings). R4 is ready for the founder to accept.
32055:+- R5 review round 1 (receipts/R5/round1-codex.md, REVIEWED-HEAD 005340f): VERDICT BLOCKED, two findings: (1) check_r5.py read source text, so a world that never drew the van or the apron passed C9; (2) the van front stood 0.36 m past the vehicle area (x 8..14). Fixes: the scene audit now checks the built scene (_check_yard: a van is drawn with its drawn outline inside the vehicle area floor; at least 40 apron slabs outside the areas), with three controls (van not drawn, apron not drawn, van front past the area) caught, and all three reported missed with the check off (exit 1); check_r5.py keeps only the data checks (4 controls); the vehicle area is now x 8..16 (two more slabs; the 0.15 m wall at x 8 left only 1 cm for a 5.915 m van), the van stands at x 11.6 (drawn x 8.64..14.56), the apron range grew to x -1..19 (46 slabs). Scene: 104 meshes, 5,428 triangles. Contract v12 (C4 covers the yard, C9 is the data check).
32056:+- R5 review round 2 (receipts/R5/round2-codex.md, REVIEWED-HEAD 2e6ec1b): VERDICT BLOCKED, one finding: a hidden van or apron mesh still counted as drawn; note 5: the vehicle floor came from declarations and stacked apron slabs counted once each. Fix (scene_audit.gd only): a mesh counts only when it and every parent is visible; the apron counts distinct cells; every vehicle-area floor cell must be drawn. Five new controls caught; with the checks off, four are reported missed (exit 1).
32057:+- R5 review round 3 (receipts/R5/round3-codex.md, REVIEWED-HEAD f4f8378): VERDICT BLOCKED, one finding: a mesh with render layers 0 still counted as drawn. Fix (scene_audit.gd only): a mesh counts only when its layers overlap the cameras' cull mask (Godot default 0xFFFFF, checked by a control). Two new controls caught; with the check off, both reported missed (exit 1).
32248:VERDICT: CLEARED FOR USE
32249:REVIEWED-HEAD: 9b2265cc66f5f38eaeb00b1597811e0350c90ef8
32294:VERDICT: CLEARED FOR USE
32295:REVIEWED-HEAD: 9b2265cc66f5f38eaeb00b1597811e0350c90ef8
32297:REVIEWED-HEAD: 9b2265cc66f5f38eaeb00b1597811e0350c90ef8

codex
The two commits after the cleared review change only `docs/HANDOFF.md` and the review receipt. The enforcer has no changes. I’m checking every reachable historical blob for secrets and size limits, while a separate reviewer checks data and asset provenance.
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$env:PYTHONDONTWRITEBYTECODE='"'1'; python -m unittest discover -s docs/governance/enforcer/tests -p test_gate.py" in C:\Users\Disaster Recovery 4\restoration-world-r0\.claude\worktrees\rw-full-history
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "@'
import subprocess,json,collections,re
raw=subprocess.check_output(['git','rev-list','--objects','HEAD'])
names={l.split(b' ',1)[0].decode():l.split(b' ',1)[1].decode('utf8','replace') if b' ' in l else '' for l in raw.splitlines()}
hashes=('\\n'.join(names)+'\\n').encode()
rows=subprocess.check_output(['git','cat-file','--batch-check=%(objectname) %(objecttype) %(objectsize)'],input=hashes).decode().splitlines()
blobs=[(int(p[2]),p[0],names[p[0]]) for l in rows if (p:=l.split())[1]=='blob']
print(json.dumps({'objects':len(rows),'blobs':len(blobs),'bytes':sum(x[0] for x in blobs),'over_100000000':[x for x in blobs if x[0]>=100000000],'largest':sorted(blobs,reverse=True)[:12]},indent=2))
head=subprocess.check_output(['git','ls-tree','-r','HEAD']).decode().splitlines()
print('head_blobs',len(head))
print('sensitive_paths',json.dumps([(oid,p) for oid,p in names.items() if re.search(r'(?i)("'^|/)('"\\.env(?:\\.|"'$)|id_rsa|id_ed25519|credentials)|'"\\.(pem|p12|pfx|key|sqlite|db|csv|xlsx|pdf|docx|zip|exe)"'$|secret|password|signing'"',p)],indent=2))
patterns={
'private_key':rb'-----BEGIN (?:[A-Z0-9]+ )*PRIVATE KEY-----',
'provider_token':rb'(?i)\\b(?:AKIA[0-9A-Z]{16}|ASIA[0-9A-Z]{16}|gh[pousr]_[a-zA-Z0-9]{20,}|github_pat_[a-zA-Z0-9_]{20,}|sk-(?:proj-|ant-)?[a-zA-Z0-9_-]{20,}|AIza[a-zA-Z0-9_-]{30,}|xox[baprs]-[a-zA-Z0-9-]{10,}|glpat-[a-zA-Z0-9_-]{20,}|SG\\.[A-Za-z0-9_-]{16,}\\.[A-Za-z0-9_-]{20,})',
'jwt':rb'\\beyJ[A-Za-z0-9_-]{10,}\\.[A-Za-z0-9_-]{10,}\\.[A-Za-z0-9_-]{10,}',
'credential_url':rb'(?i)(?:https?|postgres(?:ql)?|mysql|mongodb(?:\\+srv)?|redis)://["'^'"\\s/@:]{1,100}:["'^'"\\s/@]{1,150}@',
'assignment':rb'(?i)(?:api[_-]?key|access[_-]?token|auth[_-]?token|client[_-]?secret|password|passwd|secret[_-]?key|signing[_-]?key|RW_GATE_KEY)[\\w .\\-\\x22\\x27]{0,30}[:=]["'^'"\\r\\n]{0,200}',
'authorization':rb'(?i)(?:authorization|x-api-key)[\\x22\\x27\\s:=>]{1,15}(?:bearer\\s+)?[A-Za-z0-9_+/.=-]{8,}',
'generic_secret':rb'(?i)\\b(?:secret|token|credential|oauth|gate.{0,15}key|key.{0,15}gate|hmac)\\b'
}
compiled={k:re.compile(v) for k,v in patterns.items()}
p=subprocess.Popen(['git','cat-file','--batch'],stdin=subprocess.PIPE,stdout=subprocess.PIPE)
counts=collections.Counter(); matches=collections.defaultdict(list)
for size,oid,path in blobs:
 p.stdin.write((oid+'\\n').encode());p.stdin.flush()
 header=p.stdout.readline();data=p.stdout.read(size);assert len(data)==size and p.stdout.read(1)==b'\\n',header
 for kind,pat in compiled.items():
  found=list(pat.finditer(data))
  if found:
   counts[kind]+=len(found)
   samples=[]
   for m in found[:6]:
    line=data.count(b'\\n',0,m.start())+1
    val=m.group().decode('utf8','replace')
    # Only output generic keyword contexts; credential values stay unprinted pending inspection.
    samples.append({'line':line,'length':len(m.group()),'preview':val[:160] if kind=='generic_secret' else val[:min(25,len(val))]+' [value/context suppressed]'})
   matches[kind].append({'blob':oid,'path':path,'count':len(found),'samples':samples})
p.stdin.close();p.wait()
print('counts',json.dumps(counts))
for kind,items in matches.items():
 print('CATEGORY',kind,'BLOBS',len(items))
 if kind"'!='"'generic_secret':print(json.dumps(items,indent=2))
 else:print(json.dumps([{'blob':i['blob'],'path':i['path'],'count':i['count']} for i in items],indent=2))
'@ | python -B -" in C:\Users\Disaster Recovery 4\restoration-world-r0\.claude\worktrees\rw-full-history
 exited 1 in 5198ms:
EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE
======================================================================
ERROR: test_hook_entrypoint (test_gate.ClassifierTests.test_hook_entrypoint)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "C:\Users\Disaster Recovery 4\restoration-world-r0\.claude\worktrees\rw-full-history\docs\governance\enforcer\tests\test_gate.py", line 54, in setUp
    self.tmp = tempfile.TemporaryDirectory()
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 871, in __init__
    self.name = mkdtemp(suffix, prefix, dir)
                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 374, in mkdtemp
    prefix, suffix, dir, output_type = _sanitize_params(prefix, suffix, dir)
                                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 127, in _sanitize_params
    dir = gettempdir()
          ^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 316, in gettempdir
    return _os.fsdecode(_gettempdir())
                        ^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 309, in _gettempdir
    tempdir = _get_default_tempdir()
              ^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 224, in _get_default_tempdir
    raise FileNotFoundError(_errno.ENOENT,
FileNotFoundError: [Errno 2] No usable temporary directory found in ['C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\Disaster Recovery 4\\AppData\\Local\\Temp', 'C:\\WINDOWS\\Temp', 'c:\\temp', 'c:\\tmp', '\\temp', '\\tmp', 'C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\.claude\\worktrees\\rw-full-history']

======================================================================
ERROR: test_ordinary_work_is_allowed (test_gate.ClassifierTests.test_ordinary_work_is_allowed)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "C:\Users\Disaster Recovery 4\restoration-world-r0\.claude\worktrees\rw-full-history\docs\governance\enforcer\tests\test_gate.py", line 54, in setUp
    self.tmp = tempfile.TemporaryDirectory()
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 871, in __init__
    self.name = mkdtemp(suffix, prefix, dir)
                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 374, in mkdtemp
    prefix, suffix, dir, output_type = _sanitize_params(prefix, suffix, dir)
                                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 127, in _sanitize_params
    dir = gettempdir()
          ^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 316, in gettempdir
    return _os.fsdecode(_gettempdir())
                        ^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 309, in _gettempdir
    tempdir = _get_default_tempdir()
              ^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 224, in _get_default_tempdir
    raise FileNotFoundError(_errno.ENOENT,
FileNotFoundError: [Errno 2] No usable temporary directory found in ['C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\Disaster Recovery 4\\AppData\\Local\\Temp', 'C:\\WINDOWS\\Temp', 'c:\\temp', 'c:\\tmp', '\\temp', '\\tmp', 'C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\.claude\\worktrees\\rw-full-history']

======================================================================
ERROR: test_protected_files_and_key_are_off_limits (test_gate.ClassifierTests.test_protected_files_and_key_are_off_limits)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "C:\Users\Disaster Recovery 4\restoration-world-r0\.claude\worktrees\rw-full-history\docs\governance\enforcer\tests\test_gate.py", line 54, in setUp
    self.tmp = tempfile.TemporaryDirectory()
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 871, in __init__
    self.name = mkdtemp(suffix, prefix, dir)
                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 374, in mkdtemp
    prefix, suffix, dir, output_type = _sanitize_params(prefix, suffix, dir)
                                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 127, in _sanitize_params
    dir = gettempdir()
          ^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 316, in gettempdir
    return _os.fsdecode(_gettempdir())
                        ^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 309, in _gettempdir
    tempdir = _get_default_tempdir()
              ^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 224, in _get_default_tempdir
    raise FileNotFoundError(_errno.ENOENT,
FileNotFoundError: [Errno 2] No usable temporary directory found in ['C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\Disaster Recovery 4\\AppData\\Local\\Temp', 'C:\\WINDOWS\\Temp', 'c:\\temp', 'c:\\tmp', '\\temp', '\\tmp', 'C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\.claude\\worktrees\\rw-full-history']

======================================================================
ERROR: test_publishing_shapes_are_blocked (test_gate.ClassifierTests.test_publishing_shapes_are_blocked)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "C:\Users\Disaster Recovery 4\restoration-world-r0\.claude\worktrees\rw-full-history\docs\governance\enforcer\tests\test_gate.py", line 54, in setUp
    self.tmp = tempfile.TemporaryDirectory()
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 871, in __init__
    self.name = mkdtemp(suffix, prefix, dir)
                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 374, in mkdtemp
    prefix, suffix, dir, output_type = _sanitize_params(prefix, suffix, dir)
                                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 127, in _sanitize_params
    dir = gettempdir()
          ^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 316, in gettempdir
    return _os.fsdecode(_gettempdir())
                        ^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 309, in _gettempdir
    tempdir = _get_default_tempdir()
              ^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 224, in _get_default_tempdir
    raise FileNotFoundError(_errno.ENOENT,
FileNotFoundError: [Errno 2] No usable temporary directory found in ['C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\Disaster Recovery 4\\AppData\\Local\\Temp', 'C:\\WINDOWS\\Temp', 'c:\\temp', 'c:\\tmp', '\\temp', '\\tmp', 'C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\.claude\\worktrees\\rw-full-history']

======================================================================
ERROR: test_review_runner_cli_cannot_swap_the_reviewer (test_gate.ClassifierTests.test_review_runner_cli_cannot_swap_the_reviewer)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "C:\Users\Disaster Recovery 4\restoration-world-r0\.claude\worktrees\rw-full-history\docs\governance\enforcer\tests\test_gate.py", line 54, in setUp
    self.tmp = tempfile.TemporaryDirectory()
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 871, in __init__
    self.name = mkdtemp(suffix, prefix, dir)
                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 374, in mkdtemp
    prefix, suffix, dir, output_type = _sanitize_params(prefix, suffix, dir)
                                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 127, in _sanitize_params
    dir = gettempdir()
          ^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 316, in gettempdir
    return _os.fsdecode(_gettempdir())
                        ^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 309, in _gettempdir
    tempdir = _get_default_tempdir()
              ^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 224, in _get_default_tempdir
    raise FileNotFoundError(_errno.ENOENT,
FileNotFoundError: [Errno 2] No usable temporary directory found in ['C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\Disaster Recovery 4\\AppData\\Local\\Temp', 'C:\\WINDOWS\\Temp', 'c:\\temp', 'c:\\tmp', '\\temp', '\\tmp', 'C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\.claude\\worktrees\\rw-full-history']

======================================================================
ERROR: test_wrapper_is_the_only_door_and_must_be_this_repos (test_gate.ClassifierTests.test_wrapper_is_the_only_door_and_must_be_this_repos)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "C:\Users\Disaster Recovery 4\restoration-world-r0\.claude\worktrees\rw-full-history\docs\governance\enforcer\tests\test_gate.py", line 54, in setUp
    self.tmp = tempfile.TemporaryDirectory()
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 871, in __init__
    self.name = mkdtemp(suffix, prefix, dir)
                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 374, in mkdtemp
    prefix, suffix, dir, output_type = _sanitize_params(prefix, suffix, dir)
                                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 127, in _sanitize_params
    dir = gettempdir()
          ^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 316, in gettempdir
    return _os.fsdecode(_gettempdir())
                        ^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 309, in _gettempdir
    tempdir = _get_default_tempdir()
              ^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 224, in _get_default_tempdir
    raise FileNotFoundError(_errno.ENOENT,
FileNotFoundError: [Errno 2] No usable temporary directory found in ['C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\Disaster Recovery 4\\AppData\\Local\\Temp', 'C:\\WINDOWS\\Temp', 'c:\\temp', 'c:\\tmp', '\\temp', '\\tmp', 'C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\.claude\\worktrees\\rw-full-history']

======================================================================
ERROR: test_dirty_tree_not_reviewed (test_gate.ReviewStampTests.test_dirty_tree_not_reviewed)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "C:\Users\Disaster Recovery 4\restoration-world-r0\.claude\worktrees\rw-full-history\docs\governance\enforcer\tests\test_gate.py", line 54, in setUp
    self.tmp = tempfile.TemporaryDirectory()
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 871, in __init__
    self.name = mkdtemp(suffix, prefix, dir)
                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 374, in mkdtemp
    prefix, suffix, dir, output_type = _sanitize_params(prefix, suffix, dir)
                                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 127, in _sanitize_params
    dir = gettempdir()
          ^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 316, in gettempdir
    return _os.fsdecode(_gettempdir())
                        ^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 309, in _gettempdir
    tempdir = _get_default_tempdir()
              ^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 224, in _get_default_tempdir
    raise FileNotFoundError(_errno.ENOENT,
FileNotFoundError: [Errno 2] No usable temporary directory found in ['C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\Disaster Recovery 4\\AppData\\Local\\Temp', 'C:\\WINDOWS\\Temp', 'c:\\temp', 'c:\\tmp', '\\temp', '\\tmp', 'C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\.claude\\worktrees\\rw-full-history']

======================================================================
ERROR: test_head_moving_during_review_not_stamped (test_gate.ReviewStampTests.test_head_moving_during_review_not_stamped)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "C:\Users\Disaster Recovery 4\restoration-world-r0\.claude\worktrees\rw-full-history\docs\governance\enforcer\tests\test_gate.py", line 54, in setUp
    self.tmp = tempfile.TemporaryDirectory()
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 871, in __init__
    self.name = mkdtemp(suffix, prefix, dir)
                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 374, in mkdtemp
    prefix, suffix, dir, output_type = _sanitize_params(prefix, suffix, dir)
                                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 127, in _sanitize_params
    dir = gettempdir()
          ^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 316, in gettempdir
    return _os.fsdecode(_gettempdir())
                        ^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 309, in _gettempdir
    tempdir = _get_default_tempdir()
              ^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 224, in _get_default_tempdir
    raise FileNotFoundError(_errno.ENOENT,
FileNotFoundError: [Errno 2] No usable temporary directory found in ['C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\Disaster Recovery 4\\AppData\\Local\\Temp', 'C:\\WINDOWS\\Temp', 'c:\\temp', 'c:\\tmp', '\\temp', '\\tmp', 'C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\.claude\\worktrees\\rw-full-history']

======================================================================
ERROR: test_make_receipt_refuses_unstamped_review (test_gate.ReviewStampTests.test_make_receipt_refuses_unstamped_review)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "C:\Users\Disaster Recovery 4\restoration-world-r0\.claude\worktrees\rw-full-history\docs\governance\enforcer\tests\test_gate.py", line 54, in setUp
    self.tmp = tempfile.TemporaryDirectory()
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 871, in __init__
    self.name = mkdtemp(suffix, prefix, dir)
                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 374, in mkdtemp
    prefix, suffix, dir, output_type = _sanitize_params(prefix, suffix, dir)
                                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 127, in _sanitize_params
    dir = gettempdir()
          ^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 316, in gettempdir
    return _os.fsdecode(_gettempdir())
                        ^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 309, in _gettempdir
    tempdir = _get_default_tempdir()
              ^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 224, in _get_default_tempdir
    raise FileNotFoundError(_errno.ENOENT,
FileNotFoundError: [Errno 2] No usable temporary directory found in ['C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\Disaster Recovery 4\\AppData\\Local\\Temp', 'C:\\WINDOWS\\Temp', 'c:\\temp', 'c:\\tmp', '\\temp', '\\tmp', 'C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\.claude\\worktrees\\rw-full-history']

======================================================================
ERROR: test_stamp_added_for_current_head (test_gate.ReviewStampTests.test_stamp_added_for_current_head)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "C:\Users\Disaster Recovery 4\restoration-world-r0\.claude\worktrees\rw-full-history\docs\governance\enforcer\tests\test_gate.py", line 54, in setUp
    self.tmp = tempfile.TemporaryDirectory()
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 871, in __init__
    self.name = mkdtemp(suffix, prefix, dir)
                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 374, in mkdtemp
    prefix, suffix, dir, output_type = _sanitize_params(prefix, suffix, dir)
                                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 127, in _sanitize_params
    dir = gettempdir()
          ^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 316, in gettempdir
    return _os.fsdecode(_gettempdir())
                        ^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 309, in _gettempdir
    tempdir = _get_default_tempdir()
              ^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 224, in _get_default_tempdir
    raise FileNotFoundError(_errno.ENOENT,
FileNotFoundError: [Errno 2] No usable temporary directory found in ['C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\Disaster Recovery 4\\AppData\\Local\\Temp', 'C:\\WINDOWS\\Temp', 'c:\\temp', 'c:\\tmp', '\\temp', '\\tmp', 'C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\.claude\\worktrees\\rw-full-history']

======================================================================
ERROR: test_bad_names_refused (test_gate.ShipTests.test_bad_names_refused)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "C:\Users\Disaster Recovery 4\restoration-world-r0\.claude\worktrees\rw-full-history\docs\governance\enforcer\tests\test_gate.py", line 54, in setUp
    self.tmp = tempfile.TemporaryDirectory()
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 871, in __init__
    self.name = mkdtemp(suffix, prefix, dir)
                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 374, in mkdtemp
    prefix, suffix, dir, output_type = _sanitize_params(prefix, suffix, dir)
                                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 127, in _sanitize_params
    dir = gettempdir()
          ^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 316, in gettempdir
    return _os.fsdecode(_gettempdir())
                        ^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 309, in _gettempdir
    tempdir = _get_default_tempdir()
              ^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 224, in _get_default_tempdir
    raise FileNotFoundError(_errno.ENOENT,
FileNotFoundError: [Errno 2] No usable temporary directory found in ['C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\Disaster Recovery 4\\AppData\\Local\\Temp', 'C:\\WINDOWS\\Temp', 'c:\\temp', 'c:\\tmp', '\\temp', '\\tmp', 'C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\.claude\\worktrees\\rw-full-history']

======================================================================
ERROR: test_check_that_dirties_the_tree_refused (test_gate.ShipTests.test_check_that_dirties_the_tree_refused)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "C:\Users\Disaster Recovery 4\restoration-world-r0\.claude\worktrees\rw-full-history\docs\governance\enforcer\tests\test_gate.py", line 54, in setUp
    self.tmp = tempfile.TemporaryDirectory()
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 871, in __init__
    self.name = mkdtemp(suffix, prefix, dir)
                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 374, in mkdtemp
    prefix, suffix, dir, output_type = _sanitize_params(prefix, suffix, dir)
                                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 127, in _sanitize_params
    dir = gettempdir()
          ^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 316, in gettempdir
    return _os.fsdecode(_gettempdir())
                        ^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 309, in _gettempdir
    tempdir = _get_default_tempdir()
              ^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 224, in _get_default_tempdir
    raise FileNotFoundError(_errno.ENOENT,
FileNotFoundError: [Errno 2] No usable temporary directory found in ['C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\Disaster Recovery 4\\AppData\\Local\\Temp', 'C:\\WINDOWS\\Temp', 'c:\\temp', 'c:\\tmp', '\\temp', '\\tmp', 'C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\.claude\\worktrees\\rw-full-history']

======================================================================
ERROR: test_check_that_fails_on_rerun_refused (test_gate.ShipTests.test_check_that_fails_on_rerun_refused)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "C:\Users\Disaster Recovery 4\restoration-world-r0\.claude\worktrees\rw-full-history\docs\governance\enforcer\tests\test_gate.py", line 54, in setUp
    self.tmp = tempfile.TemporaryDirectory()
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 871, in __init__
    self.name = mkdtemp(suffix, prefix, dir)
                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 374, in mkdtemp
    prefix, suffix, dir, output_type = _sanitize_params(prefix, suffix, dir)
                                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 127, in _sanitize_params
    dir = gettempdir()
          ^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 316, in gettempdir
    return _os.fsdecode(_gettempdir())
                        ^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 309, in _gettempdir
    tempdir = _get_default_tempdir()
              ^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 224, in _get_default_tempdir
    raise FileNotFoundError(_errno.ENOENT,
FileNotFoundError: [Errno 2] No usable temporary directory found in ['C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\Disaster Recovery 4\\AppData\\Local\\Temp', 'C:\\WINDOWS\\Temp', 'c:\\temp', 'c:\\tmp', '\\temp', '\\tmp', 'C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\.claude\\worktrees\\rw-full-history']

======================================================================
ERROR: test_configured_tag_following_does_not_publish_tags (test_gate.ShipTests.test_configured_tag_following_does_not_publish_tags)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "C:\Users\Disaster Recovery 4\restoration-world-r0\.claude\worktrees\rw-full-history\docs\governance\enforcer\tests\test_gate.py", line 54, in setUp
    self.tmp = tempfile.TemporaryDirectory()
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 871, in __init__
    self.name = mkdtemp(suffix, prefix, dir)
                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 374, in mkdtemp
    prefix, suffix, dir, output_type = _sanitize_params(prefix, suffix, dir)
                                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 127, in _sanitize_params
    dir = gettempdir()
          ^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 316, in gettempdir
    return _os.fsdecode(_gettempdir())
                        ^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 309, in _gettempdir
    tempdir = _get_default_tempdir()
              ^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 224, in _get_default_tempdir
    raise FileNotFoundError(_errno.ENOENT,
FileNotFoundError: [Errno 2] No usable temporary directory found in ['C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\Disaster Recovery 4\\AppData\\Local\\Temp', 'C:\\WINDOWS\\Temp', 'c:\\temp', 'c:\\tmp', '\\temp', '\\tmp', 'C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\.claude\\worktrees\\rw-full-history']

======================================================================
ERROR: test_dirty_and_hidden_changes_refused (test_gate.ShipTests.test_dirty_and_hidden_changes_refused)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "C:\Users\Disaster Recovery 4\restoration-world-r0\.claude\worktrees\rw-full-history\docs\governance\enforcer\tests\test_gate.py", line 54, in setUp
    self.tmp = tempfile.TemporaryDirectory()
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 871, in __init__
    self.name = mkdtemp(suffix, prefix, dir)
                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 374, in mkdtemp
    prefix, suffix, dir, output_type = _sanitize_params(prefix, suffix, dir)
                                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 127, in _sanitize_params
    dir = gettempdir()
          ^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 316, in gettempdir
    return _os.fsdecode(_gettempdir())
                        ^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 309, in _gettempdir
    tempdir = _get_default_tempdir()
              ^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 224, in _get_default_tempdir
    raise FileNotFoundError(_errno.ENOENT,
FileNotFoundError: [Errno 2] No usable temporary directory found in ['C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\Disaster Recovery 4\\AppData\\Local\\Temp', 'C:\\WINDOWS\\Temp', 'c:\\temp', 'c:\\tmp', '\\temp', '\\tmp', 'C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\.claude\\worktrees\\rw-full-history']

======================================================================
ERROR: test_failed_recorded_check_refused (test_gate.ShipTests.test_failed_recorded_check_refused)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "C:\Users\Disaster Recovery 4\restoration-world-r0\.claude\worktrees\rw-full-history\docs\governance\enforcer\tests\test_gate.py", line 54, in setUp
    self.tmp = tempfile.TemporaryDirectory()
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 871, in __init__
    self.name = mkdtemp(suffix, prefix, dir)
                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 374, in mkdtemp
    prefix, suffix, dir, output_type = _sanitize_params(prefix, suffix, dir)
                                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 127, in _sanitize_params
    dir = gettempdir()
          ^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 316, in gettempdir
    return _os.fsdecode(_gettempdir())
                        ^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 309, in _gettempdir
    tempdir = _get_default_tempdir()
              ^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 224, in _get_default_tempdir
    raise FileNotFoundError(_errno.ENOENT,
FileNotFoundError: [Errno 2] No usable temporary directory found in ['C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\Disaster Recovery 4\\AppData\\Local\\Temp', 'C:\\WINDOWS\\Temp', 'c:\\temp', 'c:\\tmp', '\\temp', '\\tmp', 'C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\.claude\\worktrees\\rw-full-history']

======================================================================
ERROR: test_forged_unsigned_receipt_refused (test_gate.ShipTests.test_forged_unsigned_receipt_refused)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "C:\Users\Disaster Recovery 4\restoration-world-r0\.claude\worktrees\rw-full-history\docs\governance\enforcer\tests\test_gate.py", line 54, in setUp
    self.tmp = tempfile.TemporaryDirectory()
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 871, in __init__
    self.name = mkdtemp(suffix, prefix, dir)
                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 374, in mkdtemp
    prefix, suffix, dir, output_type = _sanitize_params(prefix, suffix, dir)
                                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 127, in _sanitize_params
    dir = gettempdir()
          ^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 316, in gettempdir
    return _os.fsdecode(_gettempdir())
                        ^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 309, in _gettempdir
    tempdir = _get_default_tempdir()
              ^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 224, in _get_default_tempdir
    raise FileNotFoundError(_errno.ENOENT,
FileNotFoundError: [Errno 2] No usable temporary directory found in ['C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\Disaster Recovery 4\\AppData\\Local\\Temp', 'C:\\WINDOWS\\Temp', 'c:\\temp', 'c:\\tmp', '\\temp', '\\tmp', 'C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\.claude\\worktrees\\rw-full-history']

======================================================================
ERROR: test_later_verdict_overrides_earlier (test_gate.ShipTests.test_later_verdict_overrides_earlier)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "C:\Users\Disaster Recovery 4\restoration-world-r0\.claude\worktrees\rw-full-history\docs\governance\enforcer\tests\test_gate.py", line 54, in setUp
    self.tmp = tempfile.TemporaryDirectory()
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 871, in __init__
    self.name = mkdtemp(suffix, prefix, dir)
                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 374, in mkdtemp
    prefix, suffix, dir, output_type = _sanitize_params(prefix, suffix, dir)
                                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 127, in _sanitize_params
    dir = gettempdir()
          ^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 316, in gettempdir
    return _os.fsdecode(_gettempdir())
                        ^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 309, in _gettempdir
    tempdir = _get_default_tempdir()
              ^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 224, in _get_default_tempdir
    raise FileNotFoundError(_errno.ENOENT,
FileNotFoundError: [Errno 2] No usable temporary directory found in ['C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\Disaster Recovery 4\\AppData\\Local\\Temp', 'C:\\WINDOWS\\Temp', 'c:\\temp', 'c:\\tmp', '\\temp', '\\tmp', 'C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\.claude\\worktrees\\rw-full-history']

======================================================================
ERROR: test_local_pre_push_hook_does_not_run (test_gate.ShipTests.test_local_pre_push_hook_does_not_run)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "C:\Users\Disaster Recovery 4\restoration-world-r0\.claude\worktrees\rw-full-history\docs\governance\enforcer\tests\test_gate.py", line 54, in setUp
    self.tmp = tempfile.TemporaryDirectory()
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 871, in __init__
    self.name = mkdtemp(suffix, prefix, dir)
                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 374, in mkdtemp
    prefix, suffix, dir, output_type = _sanitize_params(prefix, suffix, dir)
                                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 127, in _sanitize_params
    dir = gettempdir()
          ^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 316, in gettempdir
    return _os.fsdecode(_gettempdir())
                        ^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 309, in _gettempdir
    tempdir = _get_default_tempdir()
              ^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 224, in _get_default_tempdir
    raise FileNotFoundError(_errno.ENOENT,
FileNotFoundError: [Errno 2] No usable temporary directory found in ['C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\Disaster Recovery 4\\AppData\\Local\\Temp', 'C:\\WINDOWS\\Temp', 'c:\\temp', 'c:\\tmp', '\\temp', '\\tmp', 'C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\.claude\\worktrees\\rw-full-history']

======================================================================
ERROR: test_missing_key_refused (test_gate.ShipTests.test_missing_key_refused)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "C:\Users\Disaster Recovery 4\restoration-world-r0\.claude\worktrees\rw-full-history\docs\governance\enforcer\tests\test_gate.py", line 54, in setUp
    self.tmp = tempfile.TemporaryDirectory()
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 871, in __init__
    self.name = mkdtemp(suffix, prefix, dir)
                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 374, in mkdtemp
    prefix, suffix, dir, output_type = _sanitize_params(prefix, suffix, dir)
                                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 127, in _sanitize_params
    dir = gettempdir()
          ^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 316, in gettempdir
    return _os.fsdecode(_gettempdir())
                        ^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 309, in _gettempdir
    tempdir = _get_default_tempdir()
              ^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 224, in _get_default_tempdir
    raise FileNotFoundError(_errno.ENOENT,
FileNotFoundError: [Errno 2] No usable temporary directory found in ['C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\Disaster Recovery 4\\AppData\\Local\\Temp', 'C:\\WINDOWS\\Temp', 'c:\\temp', 'c:\\tmp', '\\temp', '\\tmp', 'C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\.claude\\worktrees\\rw-full-history']

======================================================================
ERROR: test_more_than_one_push_url_refused (test_gate.ShipTests.test_more_than_one_push_url_refused)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "C:\Users\Disaster Recovery 4\restoration-world-r0\.claude\worktrees\rw-full-history\docs\governance\enforcer\tests\test_gate.py", line 54, in setUp
    self.tmp = tempfile.TemporaryDirectory()
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 871, in __init__
    self.name = mkdtemp(suffix, prefix, dir)
                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 374, in mkdtemp
    prefix, suffix, dir, output_type = _sanitize_params(prefix, suffix, dir)
                                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 127, in _sanitize_params
    dir = gettempdir()
          ^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 316, in gettempdir
    return _os.fsdecode(_gettempdir())
                        ^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 309, in _gettempdir
    tempdir = _get_default_tempdir()
              ^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 224, in _get_default_tempdir
    raise FileNotFoundError(_errno.ENOENT,
FileNotFoundError: [Errno 2] No usable temporary directory found in ['C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\Disaster Recovery 4\\AppData\\Local\\Temp', 'C:\\WINDOWS\\Temp', 'c:\\temp', 'c:\\tmp', '\\temp', '\\tmp', 'C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\.claude\\worktrees\\rw-full-history']

======================================================================
ERROR: test_nan_timestamp_refused (test_gate.ShipTests.test_nan_timestamp_refused)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "C:\Users\Disaster Recovery 4\restoration-world-r0\.claude\worktrees\rw-full-history\docs\governance\enforcer\tests\test_gate.py", line 54, in setUp
    self.tmp = tempfile.TemporaryDirectory()
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 871, in __init__
    self.name = mkdtemp(suffix, prefix, dir)
                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 374, in mkdtemp
    prefix, suffix, dir, output_type = _sanitize_params(prefix, suffix, dir)
                                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 127, in _sanitize_params
    dir = gettempdir()
          ^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 316, in gettempdir
    return _os.fsdecode(_gettempdir())
                        ^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 309, in _gettempdir
    tempdir = _get_default_tempdir()
              ^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 224, in _get_default_tempdir
    raise FileNotFoundError(_errno.ENOENT,
FileNotFoundError: [Errno 2] No usable temporary directory found in ['C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\Disaster Recovery 4\\AppData\\Local\\Temp', 'C:\\WINDOWS\\Temp', 'c:\\temp', 'c:\\tmp', '\\temp', '\\tmp', 'C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\.claude\\worktrees\\rw-full-history']

======================================================================
ERROR: test_no_receipt_refused (test_gate.ShipTests.test_no_receipt_refused)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "C:\Users\Disaster Recovery 4\restoration-world-r0\.claude\worktrees\rw-full-history\docs\governance\enforcer\tests\test_gate.py", line 54, in setUp
    self.tmp = tempfile.TemporaryDirectory()
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 871, in __init__
    self.name = mkdtemp(suffix, prefix, dir)
                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 374, in mkdtemp
    prefix, suffix, dir, output_type = _sanitize_params(prefix, suffix, dir)
                                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 127, in _sanitize_params
    dir = gettempdir()
          ^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 316, in gettempdir
    return _os.fsdecode(_gettempdir())
                        ^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 309, in _gettempdir
    tempdir = _get_default_tempdir()
              ^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 224, in _get_default_tempdir
    raise FileNotFoundError(_errno.ENOENT,
FileNotFoundError: [Errno 2] No usable temporary directory found in ['C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\Disaster Recovery 4\\AppData\\Local\\Temp', 'C:\\WINDOWS\\Temp', 'c:\\temp', 'c:\\tmp', '\\temp', '\\tmp', 'C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\.claude\\worktrees\\rw-full-history']

======================================================================
ERROR: test_only_exact_cleared_for_use_passes (test_gate.ShipTests.test_only_exact_cleared_for_use_passes)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "C:\Users\Disaster Recovery 4\restoration-world-r0\.claude\worktrees\rw-full-history\docs\governance\enforcer\tests\test_gate.py", line 54, in setUp
    self.tmp = tempfile.TemporaryDirectory()
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 871, in __init__
    self.name = mkdtemp(suffix, prefix, dir)
                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 374, in mkdtemp
    prefix, suffix, dir, output_type = _sanitize_params(prefix, suffix, dir)
                                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 127, in _sanitize_params
    dir = gettempdir()
          ^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 316, in gettempdir
    return _os.fsdecode(_gettempdir())
                        ^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 309, in _gettempdir
    tempdir = _get_default_tempdir()
              ^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 224, in _get_default_tempdir
    raise FileNotFoundError(_errno.ENOENT,
FileNotFoundError: [Errno 2] No usable temporary directory found in ['C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\Disaster Recovery 4\\AppData\\Local\\Temp', 'C:\\WINDOWS\\Temp', 'c:\\temp', 'c:\\tmp', '\\temp', '\\tmp', 'C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\.claude\\worktrees\\rw-full-history']

======================================================================
ERROR: test_pushes_the_receipts_commit_not_whatever_head_became (test_gate.ShipTests.test_pushes_the_receipts_commit_not_whatever_head_became)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "C:\Users\Disaster Recovery 4\restoration-world-r0\.claude\worktrees\rw-full-history\docs\governance\enforcer\tests\test_gate.py", line 54, in setUp
    self.tmp = tempfile.TemporaryDirectory()
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 871, in __init__
    self.name = mkdtemp(suffix, prefix, dir)
                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 374, in mkdtemp
    prefix, suffix, dir, output_type = _sanitize_params(prefix, suffix, dir)
                                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 127, in _sanitize_params
    dir = gettempdir()
          ^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 316, in gettempdir
    return _os.fsdecode(_gettempdir())
                        ^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 309, in _gettempdir
    tempdir = _get_default_tempdir()
              ^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 224, in _get_default_tempdir
    raise FileNotFoundError(_errno.ENOENT,
FileNotFoundError: [Errno 2] No usable temporary directory found in ['C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\Disaster Recovery 4\\AppData\\Local\\Temp', 'C:\\WINDOWS\\Temp', 'c:\\temp', 'c:\\tmp', '\\temp', '\\tmp', 'C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\.claude\\worktrees\\rw-full-history']

======================================================================
ERROR: test_receipt_edited_after_signing_refused (test_gate.ShipTests.test_receipt_edited_after_signing_refused)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "C:\Users\Disaster Recovery 4\restoration-world-r0\.claude\worktrees\rw-full-history\docs\governance\enforcer\tests\test_gate.py", line 54, in setUp
    self.tmp = tempfile.TemporaryDirectory()
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 871, in __init__
    self.name = mkdtemp(suffix, prefix, dir)
                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 374, in mkdtemp
    prefix, suffix, dir, output_type = _sanitize_params(prefix, suffix, dir)
                                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 127, in _sanitize_params
    dir = gettempdir()
          ^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 316, in gettempdir
    return _os.fsdecode(_gettempdir())
                        ^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 309, in _gettempdir
    tempdir = _get_default_tempdir()
              ^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 224, in _get_default_tempdir
    raise FileNotFoundError(_errno.ENOENT,
FileNotFoundError: [Errno 2] No usable temporary directory found in ['C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\Disaster Recovery 4\\AppData\\Local\\Temp', 'C:\\WINDOWS\\Temp', 'c:\\temp', 'c:\\tmp', '\\temp', '\\tmp', 'C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\.claude\\worktrees\\rw-full-history']

======================================================================
ERROR: test_receipt_for_old_head_refused (test_gate.ShipTests.test_receipt_for_old_head_refused)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "C:\Users\Disaster Recovery 4\restoration-world-r0\.claude\worktrees\rw-full-history\docs\governance\enforcer\tests\test_gate.py", line 54, in setUp
    self.tmp = tempfile.TemporaryDirectory()
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 871, in __init__
    self.name = mkdtemp(suffix, prefix, dir)
                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 374, in mkdtemp
    prefix, suffix, dir, output_type = _sanitize_params(prefix, suffix, dir)
                                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 127, in _sanitize_params
    dir = gettempdir()
          ^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 316, in gettempdir
    return _os.fsdecode(_gettempdir())
                        ^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 309, in _gettempdir
    tempdir = _get_default_tempdir()
              ^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 224, in _get_default_tempdir
    raise FileNotFoundError(_errno.ENOENT,
FileNotFoundError: [Errno 2] No usable temporary directory found in ['C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\Disaster Recovery 4\\AppData\\Local\\Temp', 'C:\\WINDOWS\\Temp', 'c:\\temp', 'c:\\tmp', '\\temp', '\\tmp', 'C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\.claude\\worktrees\\rw-full-history']

======================================================================
ERROR: test_remote_group_cannot_redirect_the_push (test_gate.ShipTests.test_remote_group_cannot_redirect_the_push)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "C:\Users\Disaster Recovery 4\restoration-world-r0\.claude\worktrees\rw-full-history\docs\governance\enforcer\tests\test_gate.py", line 54, in setUp
    self.tmp = tempfile.TemporaryDirectory()
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 871, in __init__
    self.name = mkdtemp(suffix, prefix, dir)
                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 374, in mkdtemp
    prefix, suffix, dir, output_type = _sanitize_params(prefix, suffix, dir)
                                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 127, in _sanitize_params
    dir = gettempdir()
          ^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 316, in gettempdir
    return _os.fsdecode(_gettempdir())
                        ^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 309, in _gettempdir
    tempdir = _get_default_tempdir()
              ^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 224, in _get_default_tempdir
    raise FileNotFoundError(_errno.ENOENT,
FileNotFoundError: [Errno 2] No usable temporary directory found in ['C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\Disaster Recovery 4\\AppData\\Local\\Temp', 'C:\\WINDOWS\\Temp', 'c:\\temp', 'c:\\tmp', '\\temp', '\\tmp', 'C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\.claude\\worktrees\\rw-full-history']

======================================================================
ERROR: test_replacement_refs_refused (test_gate.ShipTests.test_replacement_refs_refused)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "C:\Users\Disaster Recovery 4\restoration-world-r0\.claude\worktrees\rw-full-history\docs\governance\enforcer\tests\test_gate.py", line 54, in setUp
    self.tmp = tempfile.TemporaryDirectory()
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 871, in __init__
    self.name = mkdtemp(suffix, prefix, dir)
                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 374, in mkdtemp
    prefix, suffix, dir, output_type = _sanitize_params(prefix, suffix, dir)
                                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 127, in _sanitize_params
    dir = gettempdir()
          ^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 316, in gettempdir
    return _os.fsdecode(_gettempdir())
                        ^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 309, in _gettempdir
    tempdir = _get_default_tempdir()
              ^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 224, in _get_default_tempdir
    raise FileNotFoundError(_errno.ENOENT,
FileNotFoundError: [Errno 2] No usable temporary directory found in ['C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\Disaster Recovery 4\\AppData\\Local\\Temp', 'C:\\WINDOWS\\Temp', 'c:\\temp', 'c:\\tmp', '\\temp', '\\tmp', 'C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\.claude\\worktrees\\rw-full-history']

======================================================================
ERROR: test_review_edited_after_receipt_refused (test_gate.ShipTests.test_review_edited_after_receipt_refused)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "C:\Users\Disaster Recovery 4\restoration-world-r0\.claude\worktrees\rw-full-history\docs\governance\enforcer\tests\test_gate.py", line 54, in setUp
    self.tmp = tempfile.TemporaryDirectory()
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 871, in __init__
    self.name = mkdtemp(suffix, prefix, dir)
                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 374, in mkdtemp
    prefix, suffix, dir, output_type = _sanitize_params(prefix, suffix, dir)
                                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 127, in _sanitize_params
    dir = gettempdir()
          ^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 316, in gettempdir
    return _os.fsdecode(_gettempdir())
                        ^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 309, in _gettempdir
    tempdir = _get_default_tempdir()
              ^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 224, in _get_default_tempdir
    raise FileNotFoundError(_errno.ENOENT,
FileNotFoundError: [Errno 2] No usable temporary directory found in ['C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\Disaster Recovery 4\\AppData\\Local\\Temp', 'C:\\WINDOWS\\Temp', 'c:\\temp', 'c:\\tmp', '\\temp', '\\tmp', 'C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\.claude\\worktrees\\rw-full-history']

======================================================================
ERROR: test_review_of_another_commit_cannot_be_reused (test_gate.ShipTests.test_review_of_another_commit_cannot_be_reused)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "C:\Users\Disaster Recovery 4\restoration-world-r0\.claude\worktrees\rw-full-history\docs\governance\enforcer\tests\test_gate.py", line 54, in setUp
    self.tmp = tempfile.TemporaryDirectory()
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 871, in __init__
    self.name = mkdtemp(suffix, prefix, dir)
                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 374, in mkdtemp
    prefix, suffix, dir, output_type = _sanitize_params(prefix, suffix, dir)
                                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 127, in _sanitize_params
    dir = gettempdir()
          ^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 316, in gettempdir
    return _os.fsdecode(_gettempdir())
                        ^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 309, in _gettempdir
    tempdir = _get_default_tempdir()
              ^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 224, in _get_default_tempdir
    raise FileNotFoundError(_errno.ENOENT,
FileNotFoundError: [Errno 2] No usable temporary directory found in ['C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\Disaster Recovery 4\\AppData\\Local\\Temp', 'C:\\WINDOWS\\Temp', 'c:\\temp', 'c:\\tmp', '\\temp', '\\tmp', 'C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\.claude\\worktrees\\rw-full-history']

======================================================================
ERROR: test_stale_and_future_receipt_refused (test_gate.ShipTests.test_stale_and_future_receipt_refused)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "C:\Users\Disaster Recovery 4\restoration-world-r0\.claude\worktrees\rw-full-history\docs\governance\enforcer\tests\test_gate.py", line 54, in setUp
    self.tmp = tempfile.TemporaryDirectory()
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 871, in __init__
    self.name = mkdtemp(suffix, prefix, dir)
                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 374, in mkdtemp
    prefix, suffix, dir, output_type = _sanitize_params(prefix, suffix, dir)
                                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 127, in _sanitize_params
    dir = gettempdir()
          ^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 316, in gettempdir
    return _os.fsdecode(_gettempdir())
                        ^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 309, in _gettempdir
    tempdir = _get_default_tempdir()
              ^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 224, in _get_default_tempdir
    raise FileNotFoundError(_errno.ENOENT,
FileNotFoundError: [Errno 2] No usable temporary directory found in ['C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\Disaster Recovery 4\\AppData\\Local\\Temp', 'C:\\WINDOWS\\Temp', 'c:\\temp', 'c:\\tmp', '\\temp', '\\tmp', 'C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\.claude\\worktrees\\rw-full-history']

======================================================================
ERROR: test_unapproved_remote_refused (test_gate.ShipTests.test_unapproved_remote_refused)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "C:\Users\Disaster Recovery 4\restoration-world-r0\.claude\worktrees\rw-full-history\docs\governance\enforcer\tests\test_gate.py", line 54, in setUp
    self.tmp = tempfile.TemporaryDirectory()
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 871, in __init__
    self.name = mkdtemp(suffix, prefix, dir)
                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 374, in mkdtemp
    prefix, suffix, dir, output_type = _sanitize_params(prefix, suffix, dir)
                                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 127, in _sanitize_params
    dir = gettempdir()
          ^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 316, in gettempdir
    return _os.fsdecode(_gettempdir())
                        ^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 309, in _gettempdir
    tempdir = _get_default_tempdir()
              ^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 224, in _get_default_tempdir
    raise FileNotFoundError(_errno.ENOENT,
FileNotFoundError: [Errno 2] No usable temporary directory found in ['C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\Disaster Recovery 4\\AppData\\Local\\Temp', 'C:\\WINDOWS\\Temp', 'c:\\temp', 'c:\\tmp', '\\temp', '\\tmp', 'C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\.claude\\worktrees\\rw-full-history']

======================================================================
ERROR: test_valid_receipt_pushes_exactly_head (test_gate.ShipTests.test_valid_receipt_pushes_exactly_head)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "C:\Users\Disaster Recovery 4\restoration-world-r0\.claude\worktrees\rw-full-history\docs\governance\enforcer\tests\test_gate.py", line 54, in setUp
    self.tmp = tempfile.TemporaryDirectory()
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 871, in __init__
    self.name = mkdtemp(suffix, prefix, dir)
                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 374, in mkdtemp
    prefix, suffix, dir, output_type = _sanitize_params(prefix, suffix, dir)
                                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 127, in _sanitize_params
    dir = gettempdir()
          ^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 316, in gettempdir
    return _os.fsdecode(_gettempdir())
                        ^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 309, in _gettempdir
    tempdir = _get_default_tempdir()
              ^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 224, in _get_default_tempdir
    raise FileNotFoundError(_errno.ENOENT,
FileNotFoundError: [Errno 2] No usable temporary directory found in ['C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\Disaster Recovery 4\\AppData\\Local\\Temp', 'C:\\WINDOWS\\Temp', 'c:\\temp', 'c:\\tmp', '\\temp', '\\tmp', 'C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\.claude\\worktrees\\rw-full-history']

----------------------------------------------------------------------
Ran 34 tests in 4.735s

FAILED (errors=34)

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "git diff-tree --no-commit-id --name-status -r 9575642; git diff-tree --no-commit-id --name-status -r 395c73b; git rev-parse 'HEAD:docs/governance/enforcer' '9b2265c:docs/governance/enforcer'; Get-Content docs/governance/enforcer/gatelib.py -TotalCount 130; git ls-files '*env*' '*key*' '*credential*' '*secret*'; git status --short" in C:\Users\Disaster Recovery 4\restoration-world-r0\.claude\worktrees\rw-full-history
 succeeded in 469ms:
A	receipts/R5/round4-codex.md
M	docs/HANDOFF.md
96247d808e7cb4494eee7edfdbcab63905df8178
96247d808e7cb4494eee7edfdbcab63905df8178
"""Shared helpers for the production gate (enforcer, Restoration World). Standard library only."""
import hashlib
import hmac
import json
import os
import re
import secrets
import subprocess

VERDICT_RE = re.compile(r"^\s*VERDICT:\s*(.*?)\s*$")
STAMP_RE = re.compile(r"^\s*REVIEWED-HEAD:\s*([0-9a-fA-F]{40})\s*$")
CHECKS_REL = "docs/governance/enforcer/checks.json"
PUSH_TARGET_REL = "docs/governance/enforcer/push-target.txt"
CLEARED_TEXT = "CLEARED FOR USE"


def git(args, cwd):
    # replacement refs let a commit "look like" other content locally while transfer sends the original; never honour them
    env = dict(os.environ, GIT_NO_REPLACE_OBJECTS="1")
    return subprocess.run(["git"] + args, cwd=cwd, capture_output=True, text=True, env=env)


def repo_root(cwd):
    p = git(["rev-parse", "--show-toplevel"], cwd)
    return os.path.realpath(p.stdout.strip()) if p.returncode == 0 else None


def head_sha(root):
    p = git(["rev-parse", "HEAD"], root)
    return p.stdout.strip() if p.returncode == 0 else None


def tree_dirty(root):
    """True if tracked content differs from HEAD in any way git can be made to hide."""
    p = git(["status", "--porcelain", "--untracked-files=no", "--ignore-submodules=none"], root)
    if p.returncode != 0 or p.stdout.strip():
        return True
    lv = git(["ls-files", "-v"], root)
    if lv.returncode != 0:
        return True
    for line in lv.stdout.splitlines():
        # lowercase tag = assume-unchanged, S/s = skip-worktree: both hide edits from status
        if line and (line[0].islower() or line[0] == "S"):
            return True
    return False


def sha256_file(path):
    h = hashlib.sha256()
    with open(path, "rb") as f:
        for chunk in iter(lambda: f.read(65536), b""):
            h.update(chunk)
    return h.hexdigest().upper()


def last_verdict(path):
    """Text of the LAST 'VERDICT:' line (may be empty), or None if there is none.
    Reviewers echo earlier files, so only the last line counts; an empty last line cancels earlier ones."""
    found = None
    with open(path, encoding="utf-8", errors="replace") as f:
        for line in f:
            m = VERDICT_RE.match(line)
            if m:
                found = m.group(1)
    return found


def last_stamp(path):
    """The LAST 'REVIEWED-HEAD: <sha>' line, appended by run_review.py after the reviewer finishes."""
    found = None
    with open(path, encoding="utf-8", errors="replace") as f:
        for line in f:
            m = STAMP_RE.match(line)
            if m:
                found = m.group(1).lower()
    return found


def verdict_is_cleared(text):
    """Exact match only. Any extra word (IF, EXCEPT, NOT, BLOCKING...) means not cleared."""
    return bool(text) and text.strip().upper() == CLEARED_TEXT


def inside(root, path):
    real = os.path.realpath(path)
    return real == root or real.startswith(root + os.sep)


def strict_json_load(path):
    def bad(c):
        raise ValueError("non-finite number " + c)
    with open(path, encoding="utf-8") as f:
        return json.load(f, parse_constant=bad)


def committed_text(root, rel):
    """File content as committed at HEAD (never the working tree)."""
    p = git(["show", "HEAD:" + rel], root)
    return p.stdout if p.returncode == 0 else None


def committed_checks(root):
    text = committed_text(root, CHECKS_REL)
    if text is None:
        return None
    try:
        cmds = json.loads(text)
    except ValueError:
        return None
    if not isinstance(cmds, list) or not cmds or not all(isinstance(c, str) and c.strip() for c in cmds):
        return None
    return cmds


def committed_push_targets(root):
    text = committed_text(root, PUSH_TARGET_REL)
    if text is None:
        return []
    return [ln.strip() for ln in text.splitlines() if ln.strip() and not ln.lstrip().startswith("#")]


def key_path():
    return os.environ.get("RW_GATE_KEY_FILE") or os.path.join(os.path.expanduser("~"), ".rw-gate", "key")


def load_key():
    try:
        with open(key_path(), "rb") as f:
            return f.read().strip() or None
    except OSError:
client/assets/environment/training_room_env.tres
?? receipts/push-full-history/

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "git replace -l; git rev-parse --is-shallow-repository; git log --all --format='%h %s' -- .env '*.key' '*.pem' '*.pfx' '*.p12'; Get-Content .gitignore; rg -n -i 'key|secret|password|token' docs/governance/enforcer/tests/test_gate.py docs/governance/enforcer/gatelib.py client/export_presets.cfg .claude/settings.json" in C:\Users\Disaster Recovery 4\restoration-world-r0\.claude\worktrees\rw-full-history
 succeeded in 374ms:
false
__pycache__/
*.pyc
.claude/gate-receipt.json
client/.godot/
build/
*.import.tmp
client/reports/
# Level films (tools/run_level.py) stay on disk; their sha256 and size are in the level-run.json beside them.
receipts/**/run.avi

# donectl rewrites this on every verify; the contract stays tracked, the runtime state does not
.claude/done/work/*/state.json
docs/governance/enforcer/gatelib.py:7:import secrets
docs/governance/enforcer/gatelib.py:122:def key_path():
docs/governance/enforcer/gatelib.py:123:    return os.environ.get("RW_GATE_KEY_FILE") or os.path.join(os.path.expanduser("~"), ".rw-gate", "key")
docs/governance/enforcer/gatelib.py:126:def load_key():
docs/governance/enforcer/gatelib.py:128:        with open(key_path(), "rb") as f:
docs/governance/enforcer/gatelib.py:134:def ensure_key():
docs/governance/enforcer/gatelib.py:135:    k = load_key()
docs/governance/enforcer/gatelib.py:138:    p = key_path()
docs/governance/enforcer/gatelib.py:140:    k = secrets.token_hex(32).encode()
docs/governance/enforcer/gatelib.py:146:def sign(receipt, key):
docs/governance/enforcer/gatelib.py:148:    data = json.dumps(body, sort_keys=True, separators=(",", ":")).encode()
docs/governance/enforcer/gatelib.py:149:    return hmac.new(key, data, hashlib.sha256).hexdigest()
docs/governance/enforcer/tests/test_gate.py:60:        self.keyfile = os.path.join(t, "key")
docs/governance/enforcer/tests/test_gate.py:61:        os.environ["RW_GATE_KEY_FILE"] = self.keyfile
docs/governance/enforcer/tests/test_gate.py:73:        os.environ.pop("RW_GATE_KEY_FILE", None)
docs/governance/enforcer/tests/test_gate.py:155:    def test_protected_files_and_key_are_off_limits(self):
docs/governance/enforcer/tests/test_gate.py:158:                            ("cat ~/.rw-gate/key", "signing key"),
docs/governance/enforcer/tests/test_gate.py:203:        self.assertEqual(run(json.dumps({"tool_name": "Read", "tool_input": {"file_path": "~/.rw-gate/key"}})).returncode, 2)
docs/governance/enforcer/tests/test_gate.py:234:        g.ensure_key()
docs/governance/enforcer/tests/test_gate.py:250:    def test_missing_key_refused(self):
docs/governance/enforcer/tests/test_gate.py:252:        os.remove(self.keyfile)
docs/governance/enforcer/tests/test_gate.py:253:        self.refused("signing key")
docs/governance/enforcer/tests/test_gate.py:331:        rec["sig"] = g.sign(rec, g.ensure_key())

codex
The enforcer tree hash matches the reviewed commit exactly. The test command failed before any test body ran: all 34 cases could not create temporary directories in this read-only sandbox. The history check has found no restricted client data or asset terms so far; the credential scan is still running.
 succeeded in 40310ms:
{
  "objects": 2146,
  "blobs": 1332,
  "bytes": 185701261,
  "over_100000000": [],
  "largest": [
    [
      2462746,
      "b391b57d48962b342202c53156e9389cd4fc5b9e",
      "receipts/R5/round4-codex.md"
    ],
    [
      2460655,
      "20476cc82501a193f514f1ca3343a0484b1031b3",
      "receipts/R2/round4-codex.md"
    ],
    [
      2421010,
      "eb2d45214c61b552587fd73a728420ed1d0eb758",
      "receipts/R5/checkpoints/drying-storage.png"
    ],
    [
      2421002,
      "89175fcd5254579e9e426e301e722372140bc08a",
      "receipts/R5/checkpoints/drying-storage.png"
    ],
    [
      2420990,
      "a2bf44362b340d5e3368f762d45902952ffc70e4",
      "receipts/R5/checkpoints/drying-storage.png"
    ],
    [
      2420351,
      "cec1568d3deb9a5b1e168d3fe195db49024ae695",
      "receipts/R5/checkpoints/drying-storage.png"
    ],
    [
      2418030,
      "893ff2f22cd4c8148869c717f151e3c98f974e9b",
      "receipts/roundP8-codex.md"
    ],
    [
      2380587,
      "7f6cd56b6bb3828c4d4ca7c87e951952bd332fc2",
      "receipts/R2/round3-codex.md"
    ],
    [
      2318868,
      "563a51c1d890cd1b7e290ac813739fc54060ee94",
      "receipts/R5/checkpoints/equipment-close.png"
    ],
    [
      2318804,
      "a16b7c3f267cac4170ad0b0d5460123caf7111c9",
      "receipts/R5/checkpoints/equipment-close.png"
    ],
    [
      2318599,
      "28a3e8a4ea56d770a3121f7f284d00d93474d2a8",
      "receipts/R5/checkpoints/equipment-close.png"
    ],
    [
      2308728,
      "52e64be6970b4ba89e7576f1d2b4a18bdbf6ceaa",
      "receipts/R4/checkpoints/equipment-close.png"
    ]
  ]
}
head_blobs 807
sensitive_paths []
counts {"generic_secret": 916, "assignment": 1, "authorization": 73}
CATEGORY generic_secret BLOBS 131
[
  {
    "blob": "5b56eb71a759cfd71438d0146a543645aed4ea4e",
    "path": "client/addons/gdUnit4/src/core/parameters/GdBuiltinConstants.gd",
    "count": 10
  },
  {
    "blob": "195162cfe3d672ec14cbd6fbb6482bfc4500a65e",
    "path": "client/addons/gdUnit4/src/core/parameters/GdInlineParameterSetResolver.gd",
    "count": 5
  },
  {
    "blob": "b1432fb3550c4621a31ebcdb28d5b23a55b2510e",
    "path": "client/addons/gdUnit4/src/core/parse/GdScriptParser.gd",
    "count": 96
  },
  {
    "blob": "096e83c788662414f99eaf24bd7e49f136b176ff",
    "path": "client/addons/gdUnit4/src/dotnet/GdUnit4CSharpApi.cs",
    "count": 2
  },
  {
    "blob": "277b4ac625cd94ca9b9f81e39470ba62871cb361",
    "path": "client/addons/gdUnit4/src/fuzzers/StringFuzzer.gd",
    "count": 1
  },
  {
    "blob": "9eaeda85cf42471ffd4f7fd95f2cbd88632f3d9b",
    "path": "docs/HANDOFF.md",
    "count": 2
  },
  {
    "blob": "fc9c120c4dc4969080b96130b7321cc3fa1cdd43",
    "path": "docs/checks/L1-REVIEW-PROMPT.md",
    "count": 1
  },
  {
    "blob": "000164ccb428dd52debb6ce6991bdca6e0c6c0c7",
    "path": "docs/checks/PHASE4-REVIEW-PROMPT.md",
    "count": 1
  },
  {
    "blob": "917b083ffdf08504235ceb8c1ebe1a8e84af90ab",
    "path": "docs/checks/PHASE5-REVIEW-PROMPT.md",
    "count": 1
  },
  {
    "blob": "7027410ce303493e4567c340f584f639ad633048",
    "path": "docs/checks/R1-REVIEW-PROMPT.md",
    "count": 1
  },
  {
    "blob": "3215ce8d641bcb8e5b56d9b1a2f70ce985be047f",
    "path": "docs/checks/R2-REVIEW-PROMPT.md",
    "count": 1
  },
  {
    "blob": "c3c4513a85e500e0c2f7869678018f824b6bf4d7",
    "path": "docs/checks/R4-REVIEW-PROMPT.md",
    "count": 1
  },
  {
    "blob": "916946e71031190868403b0fcc9bdd7ec57ae7b3",
    "path": "docs/governance/charter.md",
    "count": 1
  },
  {
    "blob": "06df86ff2368756e414afeb468a2035e07dbce52",
    "path": "docs/governance/enforcer/PRODUCTION-RULES.md",
    "count": 1
  },
  {
    "blob": "e89d1ce820d114252701e2dcb55ad3a97391336c",
    "path": "docs/governance/enforcer/gatelib.py",
    "count": 3
  },
  {
    "blob": "d762a5dfc03b162e384a24cdd7309a5ebc172808",
    "path": "docs/governance/enforcer/make_receipt.py",
    "count": 1
  },
  {
    "blob": "3cc227013271b2c50504a290a8c523e1200a6165",
    "path": "docs/governance/enforcer/pretool_gate.py",
    "count": 5
  },
  {
    "blob": "aea7160a03c90902026960da826fcf571230224d",
    "path": "docs/governance/enforcer/receipt.py",
    "count": 2
  },
  {
    "blob": "2eb7902d6e0ab34006819f2f1c54abfd92c6ee95",
    "path": "docs/governance/enforcer/tests/test_gate.py",
    "count": 2
  },
  {
    "blob": "1261c9d39e68e20030a575c54349303bbae6505e",
    "path": "receipts/L1/round1-codex.md",
    "count": 4
  },
  {
    "blob": "32925589176962c988ec3697c045f82eb09b0b9a",
    "path": "receipts/L1/round2-codex.md",
    "count": 6
  },
  {
    "blob": "567a6738e5db842e52b081d60576bbf803cecb29",
    "path": "receipts/L1/round3-codex.md",
    "count": 6
  },
  {
    "blob": "435bb2011346f7db3a9f453d0435ecc6bc7b3bdd",
    "path": "receipts/L1/round4-codex.md",
    "count": 5
  },
  {
    "blob": "c37ba0e0af961a394a9dd97ee087c44277fdbcd3",
    "path": "receipts/L1/round5-codex.md",
    "count": 6
  },
  {
    "blob": "0197920e6c4ff676408a2ba94f1537cf4683569e",
    "path": "receipts/R1/round1-codex.md",
    "count": 7
  },
  {
    "blob": "453d9aa1dfc61a58d44c13d548d516d9da017960",
    "path": "receipts/R1/round2-codex.md",
    "count": 17
  },
  {
    "blob": "8b51ca6aa2db367a1e0e34bf4fd5b0c8308793d7",
    "path": "receipts/R2/round1-codex.md",
    "count": 8
  },
  {
    "blob": "d1f23014f4468b787cd060b4a6d5a88922317256",
    "path": "receipts/R2/round2-codex.md",
    "count": 18
  },
  {
    "blob": "7f6cd56b6bb3828c4d4ca7c87e951952bd332fc2",
    "path": "receipts/R2/round3-codex.md",
    "count": 34
  },
  {
    "blob": "20476cc82501a193f514f1ca3343a0484b1031b3",
    "path": "receipts/R2/round4-codex.md",
    "count": 34
  },
  {
    "blob": "dd9b5da6d3288ea080b909471af5713219965fc5",
    "path": "receipts/R4/round1-codex.md",
    "count": 6
  },
  {
    "blob": "b54068e702e28c85004bc7a86a4de9b75f6e20c0",
    "path": "receipts/R4/round2-codex.md",
    "count": 11
  },
  {
    "blob": "bb3776ba099918a3801bfde4768c9eb2f6010259",
    "path": "receipts/R5/round1-codex.md",
    "count": 2
  },
  {
    "blob": "74d07223906aad77eb214a11639b9da289e95f0e",
    "path": "receipts/R5/round2-codex.md",
    "count": 13
  },
  {
    "blob": "a5128e4d8b9328edd309a2ae3fb2b8d31b27c531",
    "path": "receipts/R5/round3-codex.md",
    "count": 6
  },
  {
    "blob": "b391b57d48962b342202c53156e9389cd4fc5b9e",
    "path": "receipts/R5/round4-codex.md",
    "count": 10
  },
  {
    "blob": "fc56e922d14685e7ca6dc2af315384b132360793",
    "path": "receipts/round0-codex.md",
    "count": 8
  },
  {
    "blob": "25b69913cdbce2086a2cebc0d206d6b39440d73a",
    "path": "receipts/round1-codex.md",
    "count": 14
  },
  {
    "blob": "58791491cec29a0815cc8b3e9f9432592cb7957c",
    "path": "receipts/round2-codex.md",
    "count": 24
  },
  {
    "blob": "c3d63838a7519e6ddf3c78b118dd88d9c047d09b",
    "path": "receipts/round3-codex.md",
    "count": 1
  },
  {
    "blob": "3a1dfbc5535e1874b23c31cb2f62eccc59825367",
    "path": "receipts/round4-codex.md",
    "count": 1
  },
  {
    "blob": "6e0a9c863080ac041af6b96c40f5593e0093483f",
    "path": "receipts/round6-codex.md",
    "count": 2
  },
  {
    "blob": "eb38085f3064a94cfd4f4f67861aee240e32fecf",
    "path": "receipts/round7-codex.md",
    "count": 15
  },
  {
    "blob": "f50f5372566e0d7812df38b56482f781acb92459",
    "path": "receipts/round8-codex.md",
    "count": 26
  },
  {
    "blob": "9b953f6f1fc5a0fd6fbc51ebae10a39f7d525030",
    "path": "receipts/round9-codex.md",
    "count": 15
  },
  {
    "blob": "9148fb0f1239907f4cc696fe4f2081a645ca93ef",
    "path": "receipts/roundA1-codex.md",
    "count": 6
  },
  {
    "blob": "e9394b99decf1bfb60a5b30ec321ae3b1be15d45",
    "path": "receipts/roundA2-codex.md",
    "count": 6
  },
  {
    "blob": "c0292cc85b267ccfc18a334cb8d04542672d1226",
    "path": "receipts/roundH1-codex.md",
    "count": 2
  },
  {
    "blob": "1e2c6fb69ce49fdb88b1e3f886686e6ea8c17d31",
    "path": "receipts/roundH2-codex.md",
    "count": 4
  },
  {
    "blob": "4de4a3a90a66dcb64f3b4c473271fb628974e18d",
    "path": "receipts/roundP1-codex.md",
    "count": 3
  },
  {
    "blob": "c99a8605207eb3d92b4fd7444567d3b74365e3a7",
    "path": "receipts/roundP10-codex.md",
    "count": 25
  },
  {
    "blob": "d8dda4b9cc181399717cb813023b293b14ce77ca",
    "path": "receipts/roundP11-codex.md",
    "count": 28
  },
  {
    "blob": "354397a6bec5a8afe82d012b71140fd9a53cb9b5",
    "path": "receipts/roundP12-codex.md",
    "count": 17
  },
  {
    "blob": "aa22580959b492a264d04faadadb75442f88cd49",
    "path": "receipts/roundP2-codex.md",
    "count": 5
  },
  {
    "blob": "42bda495eab0545a9ab3eb7f5b68c0d13c6cc542",
    "path": "receipts/roundP3-codex.md",
    "count": 10
  },
  {
    "blob": "2739fe33375cc621473567993996e312d9ed3995",
    "path": "receipts/roundP4-codex.md",
    "count": 25
  },
  {
    "blob": "8c6aa8310d64c60650f12fff61c36f07ca42f866",
    "path": "receipts/roundP5-codex.md",
    "count": 28
  },
  {
    "blob": "5bea3a554280b3f634dd5d5997ca8d10b567a724",
    "path": "receipts/roundP6-codex.md",
    "count": 33
  },
  {
    "blob": "26b88a4a9ecb9b06e98c0b4ab7693a39286ab9a8",
    "path": "receipts/roundP7-codex.md",
    "count": 27
  },
  {
    "blob": "c09caa90dd4512e0126a7d2e15a0cce6a2bcfc76",
    "path": "receipts/roundP7b-codex.md",
    "count": 27
  },
  {
    "blob": "c6fa1b10a93112c1b9ec7e403ec7759178777211",
    "path": "receipts/roundP7c-codex.md",
    "count": 30
  },
  {
    "blob": "893ff2f22cd4c8148869c717f151e3c98f974e9b",
    "path": "receipts/roundP8-codex.md",
    "count": 46
  },
  {
    "blob": "285784c67580354936e8336049c053386ab8de2e",
    "path": "receipts/roundP8b-codex.md",
    "count": 24
  },
  {
    "blob": "e587c374087994a6c03c5117dc54ce0603090910",
    "path": "receipts/roundP9-codex.md",
    "count": 25
  },
  {
    "blob": "7820b151309dfebe91b8de0838ca1181e5e61880",
    "path": "docs/HANDOFF.md",
    "count": 2
  },
  {
    "blob": "4eed8481448cc677b305ab40cc1c33414256afce",
    "path": "docs/HANDOFF.md",
    "count": 2
  },
  {
    "blob": "ac83bf37ff438876622a0ac40f0e26c364da88a3",
    "path": "docs/HANDOFF.md",
    "count": 2
  },
  {
    "blob": "769085fbd6a1bdae94fd0395616d1475b705fe6b",
    "path": "docs/HANDOFF.md",
    "count": 2
  },
  {
    "blob": "993557637a2fea46514970748c599cceb6b4c6fc",
    "path": "docs/HANDOFF.md",
    "count": 2
  },
  {
    "blob": "ffadc30f63bbea60f10a70bc4651e620dcdbe57d",
    "path": "docs/HANDOFF.md",
    "count": 2
  },
  {
    "blob": "a464cd4a268c42af94a8ccd0b80cc1b7fde325d2",
    "path": "docs/checks/R4-REVIEW-PROMPT.md",
    "count": 1
  },
  {
    "blob": "a17e27280e5d2728f46df3de32b54fe52ef5d622",
    "path": "docs/HANDOFF.md",
    "count": 2
  },
  {
    "blob": "b47fb6b35d838504a50d0e6e2198ddda834836dc",
    "path": "docs/HANDOFF.md",
    "count": 2
  },
  {
    "blob": "93da47c557e79a3044e9477deeae0146c95346bb",
    "path": "docs/HANDOFF.md",
    "count": 2
  },
  {
    "blob": "2edf55f3dcb3ddae16b334250de948db084f7cb7",
    "path": "docs/checks/R2-REVIEW-PROMPT.md",
    "count": 1
  },
  {
    "blob": "19a97011b267462c3167e01fb923ea45065104a0",
    "path": "docs/HANDOFF.md",
    "count": 2
  },
  {
    "blob": "0e257e15dc8060739d00f53d841824ccd8538b73",
    "path": "docs/checks/R2-REVIEW-PROMPT.md",
    "count": 1
  },
  {
    "blob": "5a1e3d444f9a82e5155f43bdc628d966030f9d7e",
    "path": "docs/HANDOFF.md",
    "count": 2
  },
  {
    "blob": "bc6db9277ba07a50e99f28540ea1162147c0b0a6",
    "path": "docs/HANDOFF.md",
    "count": 2
  },
  {
    "blob": "21960fb94eeb7ea620922d4344ae183ada595403",
    "path": "docs/checks/R2-REVIEW-PROMPT.md",
    "count": 1
  },
  {
    "blob": "766a80743c34c5558aa5374e60d1fa193730890b",
    "path": "docs/HANDOFF.md",
    "count": 2
  },
  {
    "blob": "512c2e46a15735ea40982da55748ceb54a7a005e",
    "path": "docs/HANDOFF.md",
    "count": 2
  },
  {
    "blob": "eb66531f24779bd030043927e307415e5a248212",
    "path": "docs/HANDOFF.md",
    "count": 2
  },
  {
    "blob": "28900c46b02b226e1259a2ee8a3d0cab3d691471",
    "path": "docs/HANDOFF.md",
    "count": 2
  },
  {
    "blob": "e051084eb929a854cfb70bb14dbf6fac2cf3a018",
    "path": "docs/HANDOFF.md",
    "count": 2
  },
  {
    "blob": "36934c6c150054687fdb1fe11b60c0d76b9bcbd6",
    "path": "docs/checks/R1-REVIEW-PROMPT.md",
    "count": 1
  },
  {
    "blob": "fc2aafa6242a915a5c88b6b7af2749be50259a10",
    "path": "docs/HANDOFF.md",
    "count": 2
  },
  {
    "blob": "5eaf5d0eaaba348edbc8fdfd7165ce853a596bb1",
    "path": "docs/HANDOFF.md",
    "count": 2
  },
  {
    "blob": "526b5c0eba8b6f66c86483e44e6d261ac710e483",
    "path": "docs/HANDOFF.md",
    "count": 2
  },
  {
    "blob": "782bb099d2f7bb9262738987e0b3b6ad6015bfba",
    "path": "docs/HANDOFF.md",
    "count": 2
  },
  {
    "blob": "c9a425f850488a8f6d2c9b3529b19b12f3a26e4f",
    "path": "docs/HANDOFF.md",
    "count": 2
  },
  {
    "blob": "91c0a232538f2cb0724b8c0a48329dfff7387927",
    "path": "docs/checks/L1-REVIEW-PROMPT.md",
    "count": 1
  },
  {
    "blob": "84f35b86ee2ac34bf3b87f08356526e33b4cd43c",
    "path": "docs/HANDOFF.md",
    "count": 2
  },
  {
    "blob": "64ffcccd824ff13fddf24728687b329cc2c819e5",
    "path": "docs/checks/L1-REVIEW-PROMPT.md",
    "count": 1
  },
  {
    "blob": "e36592bf0b753cda09df93bda7c1fe4400eaba1a",
    "path": "docs/HANDOFF.md",
    "count": 2
  },
  {
    "blob": "054dec4a9dbddb326e444f2b9b2ebffd73372e81",
    "path": "docs/HANDOFF.md",
    "count": 2
  },
  {
    "blob": "586ae9bcb7f7ca2f2ff68b5871eed4c9c32312b3",
    "path": "docs/checks/L1-REVIEW-PROMPT.md",
    "count": 1
  },
  {
    "blob": "e7db88ce2ac5f6626984289dbd2453f51fa122a4",
    "path": "docs/HANDOFF.md",
    "count": 2
  },
  {
    "blob": "a645b1c37628ec418fbac962cda6e91e686b63df",
    "path": "docs/HANDOFF.md",
    "count": 2
  },
  {
    "blob": "2cb9f406369d37269943d4219ae2f4f107632da8",
    "path": "docs/HANDOFF.md",
    "count": 2
  },
  {
    "blob": "37af4ee7a7558911901464fae750bcbf0487e826",
    "path": "docs/HANDOFF.md",
    "count": 2
  },
  {
    "blob": "9e2cad9c4e2652c06dd1c19d736684b52cfd61eb",
    "path": "docs/HANDOFF.md",
    "count": 2
  },
  {
    "blob": "fd1f7ecad7a24664f2b0663a3d65e4be97d41f44",
    "path": "docs/checks/PHASE5-REVIEW-PROMPT.md",
    "count": 1
  },
  {
    "blob": "75c0b79f70a1de609906f893b09b354376e5b68f",
    "path": "docs/HANDOFF.md",
    "count": 2
  },
  {
    "blob": "cb1c71521c79e5f026e56e65d4b694d2194c61a6",
    "path": "docs/HANDOFF.md",
    "count": 2
  },
  {
    "blob": "ff31232fa7c481c46f5aa3e714c58c74ad8635f6",
    "path": "docs/HANDOFF.md",
    "count": 2
  },
  {
    "blob": "00376777e283844c3be1d5497a13dd7346a9c645",
    "path": "docs/HANDOFF.md",
    "count": 2
  },
  {
    "blob": "82baa37d34b50003a630d3b854eda2d5996228d2",
    "path": "docs/HANDOFF.md",
    "count": 2
  },
  {
    "blob": "cab0e9a083cac68e6fa9627c3dbd781145ee4dfb",
    "path": "docs/checks/PHASE4-REVIEW-PROMPT.md",
    "count": 1
  },
  {
    "blob": "60ad9130b9367096bba37ea6c2c7041c0deed4e7",
    "path": "docs/HANDOFF.md",
    "count": 2
  },
  {
    "blob": "9f42818aff3e01769520a23b2b6f164720114cb6",
    "path": "docs/checks/PHASE4-REVIEW-PROMPT.md",
    "count": 1
  },
  {
    "blob": "8563aac993aa65161fab4d51a2ac7412224e4663",
    "path": "docs/HANDOFF.md",
    "count": 2
  },
  {
    "blob": "f87444f0df28ea1b9c51d03fb7df6336b26590dd",
    "path": "docs/checks/PHASE4-REVIEW-PROMPT.md",
    "count": 1
  },
  {
    "blob": "38c5b4328184d85a8ca8e619dd0fc31334b7615e",
    "path": "docs/checks/PHASE4-REVIEW-PROMPT.md",
    "count": 1
  },
  {
    "blob": "757425f60a0a553b564112fbca8b13bc234a7c19",
    "path": "docs/checks/PHASE4-REVIEW-PROMPT.md",
    "count": 1
  },
  {
    "blob": "82c7cfa8c184f4f957faff889e4bf07411f53622",
    "path": "docs/checks/PHASE4-REVIEW-PROMPT.md",
    "count": 1
  },
  {
    "blob": "f0b05bc982037441c751cb422ffab3455fa57090",
    "path": "docs/checks/PHASE4-REVIEW-PROMPT.md",
    "count": 1
  },
  {
    "blob": "f69534682b384eb30c1d422ddb197ce8598b7a7d",
    "path": "docs/checks/PHASE4-REVIEW-PROMPT.md",
    "count": 1
  },
  {
    "blob": "8748d7560e5d6125fd8680446afc275e98670c0f",
    "path": "docs/checks/PHASE4-REVIEW-PROMPT.md",
    "count": 1
  },
  {
    "blob": "88085494c794904fbcd2db061c4f04068ce0b946",
    "path": "docs/checks/PHASE4-REVIEW-PROMPT.md",
    "count": 1
  },
  {
    "blob": "a295dd8ce85dc4247f95ae353f278d042d0b9ef7",
    "path": "docs/HANDOFF.md",
    "count": 2
  },
  {
    "blob": "14c558f39dd60bb44de92f6d6fd6dfa3f55a835c",
    "path": "docs/checks/PHASE4-REVIEW-PROMPT.md",
    "count": 1
  },
  {
    "blob": "369f6325bacbdd085fb89be84713dd1cf57cfb1c",
    "path": "docs/HANDOFF.md",
    "count": 2
  },
  {
    "blob": "cd9135a0a4cd838d62406c802a03b13c6de2ab6b",
    "path": "docs/checks/PHASE4-REVIEW-PROMPT.md",
    "count": 1
  },
  {
    "blob": "1cbf9917ebbb605185eea4f2fcb747f0d794b5ec",
    "path": "docs/checks/PHASE4-REVIEW-PROMPT.md",
    "count": 1
  },
  {
    "blob": "ec85d620bba08a81f510ca2b2120c09e636657e0",
    "path": "docs/checks/PHASE4-REVIEW-PROMPT.md",
    "count": 1
  },
  {
    "blob": "7bbe249543ab102df0748779bedb583268114791",
    "path": "docs/governance/enforcer/__pycache__/gatelib.cpython-311.pyc",
    "count": 2
  },
  {
    "blob": "ffcd0bd94e734852b0804a323a2c080e1103b5c4",
    "path": "docs/governance/enforcer/__pycache__/make_receipt.cpython-311.pyc",
    "count": 1
  },
  {
    "blob": "0a8224c6c0c0331b449e4ef29ec52a7447a47a5d",
    "path": "docs/governance/enforcer/__pycache__/pretool_gate.cpython-311.pyc",
    "count": 3
  },
  {
    "blob": "10b8c9b96c28849375aa7943aa9696050ec46799",
    "path": "docs/governance/enforcer/__pycache__/receipt.cpython-311.pyc",
    "count": 1
  },
  {
    "blob": "0b5516ebbada76057e6318256953e49986c403be",
    "path": "docs/governance/enforcer/tests/__pycache__/test_gate.cpython-311.pyc",
    "count": 1
  }
]
CATEGORY assignment BLOBS 1
[
  {
    "blob": "277b4ac625cd94ca9b9f81e39470ba62871cb361",
    "path": "client/addons/gdUnit4/src/fuzzers/StringFuzzer.gd",
    "count": 1,
    "samples": [
      {
        "line": 21,
        "length": 31,
        "preview": "password := fuzzer.next_v [value/context suppressed]"
      }
    ]
  }
]
CATEGORY authorization BLOBS 38
[
  {
    "blob": "1261c9d39e68e20030a575c54349303bbae6505e",
    "path": "receipts/L1/round1-codex.md",
    "count": 1,
    "samples": [
      {
        "line": 790,
        "length": 22,
        "preview": "authorization properly [value/context suppressed]"
      }
    ]
  },
  {
    "blob": "32925589176962c988ec3697c045f82eb09b0b9a",
    "path": "receipts/L1/round2-codex.md",
    "count": 1,
    "samples": [
      {
        "line": 275,
        "length": 22,
        "preview": "authorization properly [value/context suppressed]"
      }
    ]
  },
  {
    "blob": "567a6738e5db842e52b081d60576bbf803cecb29",
    "path": "receipts/L1/round3-codex.md",
    "count": 1,
    "samples": [
      {
        "line": 797,
        "length": 22,
        "preview": "authorization properly [value/context suppressed]"
      }
    ]
  },
  {
    "blob": "c37ba0e0af961a394a9dd97ee087c44277fdbcd3",
    "path": "receipts/L1/round5-codex.md",
    "count": 1,
    "samples": [
      {
        "line": 243,
        "length": 22,
        "preview": "authorization properly [value/context suppressed]"
      }
    ]
  },
  {
    "blob": "0197920e6c4ff676408a2ba94f1537cf4683569e",
    "path": "receipts/R1/round1-codex.md",
    "count": 1,
    "samples": [
      {
        "line": 2566,
        "length": 22,
        "preview": "authorization properly [value/context suppressed]"
      }
    ]
  },
  {
    "blob": "453d9aa1dfc61a58d44c13d548d516d9da017960",
    "path": "receipts/R1/round2-codex.md",
    "count": 2,
    "samples": [
      {
        "line": 253,
        "length": 22,
        "preview": "authorization properly [value/context suppressed]"
      },
      {
        "line": 4106,
        "length": 22,
        "preview": "authorization properly [value/context suppressed]"
      }
    ]
  },
  {
    "blob": "8b51ca6aa2db367a1e0e34bf4fd5b0c8308793d7",
    "path": "receipts/R2/round1-codex.md",
    "count": 2,
    "samples": [
      {
        "line": 221,
        "length": 22,
        "preview": "authorization properly [value/context suppressed]"
      },
      {
        "line": 6081,
        "length": 22,
        "preview": "authorization properly [value/context suppressed]"
      }
    ]
  },
  {
    "blob": "d1f23014f4468b787cd060b4a6d5a88922317256",
    "path": "receipts/R2/round2-codex.md",
    "count": 3,
    "samples": [
      {
        "line": 842,
        "length": 22,
        "preview": "authorization properly [value/context suppressed]"
      },
      {
        "line": 1126,
        "length": 22,
        "preview": "authorization properly [value/context suppressed]"
      },
      {
        "line": 6986,
        "length": 22,
        "preview": "authorization properly [value/context suppressed]"
      }
    ]
  },
  {
    "blob": "7f6cd56b6bb3828c4d4ca7c87e951952bd332fc2",
    "path": "receipts/R2/round3-codex.md",
    "count": 5,
    "samples": [
      {
        "line": 249,
        "length": 22,
        "preview": "authorization properly [value/context suppressed]"
      },
      {
        "line": 1809,
        "length": 22,
        "preview": "authorization properly [value/context suppressed]"
      },
      {
        "line": 7669,
        "length": 22,
        "preview": "authorization properly [value/context suppressed]"
      },
      {
        "line": 18145,
        "length": 22,
        "preview": "authorization properly [value/context suppressed]"
      },
      {
        "line": 24005,
        "length": 22,
        "preview": "authorization properly [value/context suppressed]"
      }
    ]
  },
  {
    "blob": "20476cc82501a193f514f1ca3343a0484b1031b3",
    "path": "receipts/R2/round4-codex.md",
    "count": 8,
    "samples": [
      {
        "line": 271,
        "length": 22,
        "preview": "authorization properly [value/context suppressed]"
      },
      {
        "line": 2368,
        "length": 22,
        "preview": "authorization properly [value/context suppressed]"
      },
      {
        "line": 8228,
        "length": 22,
        "preview": "authorization properly [value/context suppressed]"
      },
      {
        "line": 15514,
        "length": 22,
        "preview": "authorization properly [value/context suppressed]"
      },
      {
        "line": 19854,
        "length": 22,
        "preview": "authorization properly [value/context suppressed]"
      },
      {
        "line": 21414,
        "length": 22,
        "preview": "authorization properly [value/context suppressed]"
      }
    ]
  },
  {
    "blob": "dd9b5da6d3288ea080b909471af5713219965fc5",
    "path": "receipts/R4/round1-codex.md",
    "count": 1,
    "samples": [
      {
        "line": 274,
        "length": 22,
        "preview": "authorization properly [value/context suppressed]"
      }
    ]
  },
  {
    "blob": "b54068e702e28c85004bc7a86a4de9b75f6e20c0",
    "path": "receipts/R4/round2-codex.md",
    "count": 1,
    "samples": [
      {
        "line": 1276,
        "length": 22,
        "preview": "authorization properly [value/context suppressed]"
      }
    ]
  },
  {
    "blob": "bb3776ba099918a3801bfde4768c9eb2f6010259",
    "path": "receipts/R5/round1-codex.md",
    "count": 2,
    "samples": [
      {
        "line": 219,
        "length": 22,
        "preview": "authorization properly [value/context suppressed]"
      },
      {
        "line": 4667,
        "length": 22,
        "preview": "authorization properly [value/context suppressed]"
      }
    ]
  },
  {
    "blob": "74d07223906aad77eb214a11639b9da289e95f0e",
    "path": "receipts/R5/round2-codex.md",
    "count": 7,
    "samples": [
      {
        "line": 810,
        "length": 22,
        "preview": "authorization properly [value/context suppressed]"
      },
      {
        "line": 2398,
        "length": 22,
        "preview": "authorization properly [value/context suppressed]"
      },
      {
        "line": 6846,
        "length": 22,
        "preview": "authorization properly [value/context suppressed]"
      },
      {
        "line": 12032,
        "length": 22,
        "preview": "authorization properly [value/context suppressed]"
      },
      {
        "line": 13813,
        "length": 22,
        "preview": "authorization properly [value/context suppressed]"
      },
      {
        "line": 18261,
        "length": 22,
        "preview": "authorization properly [value/context suppressed]"
      }
    ]
  },
  {
    "blob": "a5128e4d8b9328edd309a2ae3fb2b8d31b27c531",
    "path": "receipts/R5/round3-codex.md",
    "count": 4,
    "samples": [
      {
        "line": 348,
        "length": 22,
        "preview": "authorization properly [value/context suppressed]"
      },
      {
        "line": 2687,
        "length": 22,
        "preview": "authorization properly [value/context suppressed]"
      },
      {
        "line": 4275,
        "length": 22,
        "preview": "authorization properly [value/context suppressed]"
      },
      {
        "line": 10388,
        "length": 22,
        "preview": "authorization properly [value/context suppressed]"
      }
    ]
  },
  {
    "blob": "b391b57d48962b342202c53156e9389cd4fc5b9e",
    "path": "receipts/R5/round4-codex.md",
    "count": 6,
    "samples": [
      {
        "line": 524,
        "length": 22,
        "preview": "authorization properly [value/context suppressed]"
      },
      {
        "line": 3696,
        "length": 22,
        "preview": "authorization properly [value/context suppressed]"
      },
      {
        "line": 8144,
        "length": 22,
        "preview": "authorization properly [value/context suppressed]"
      },
      {
        "line": 14529,
        "length": 22,
        "preview": "authorization properly [value/context suppressed]"
      },
      {
        "line": 18261,
        "length": 22,
        "preview": "authorization properly [value/context suppressed]"
      },
      {
        "line": 22709,
        "length": 22,
        "preview": "authorization properly [value/context suppressed]"
      }
    ]
  },
  {
    "blob": "25b69913cdbce2086a2cebc0d206d6b39440d73a",
    "path": "receipts/round1-codex.md",
    "count": 1,
    "samples": [
      {
        "line": 2158,
        "length": 22,
        "preview": "authorization properly [value/context suppressed]"
      }
    ]
  },
  {
    "blob": "58791491cec29a0815cc8b3e9f9432592cb7957c",
    "path": "receipts/round2-codex.md",
    "count": 3,
    "samples": [
      {
        "line": 247,
        "length": 22,
        "preview": "authorization properly [value/context suppressed]"
      },
      {
        "line": 2869,
        "length": 22,
        "preview": "authorization properly [value/context suppressed]"
      },
      {
        "line": 3853,
        "length": 22,
        "preview": "authorization properly [value/context suppressed]"
      }
    ]
  },
  {
    "blob": "c3d63838a7519e6ddf3c78b118dd88d9c047d09b",
    "path": "receipts/round3-codex.md",
    "count": 1,
    "samples": [
      {
        "line": 180,
        "length": 22,
        "preview": "authorization properly [value/context suppressed]"
      }
    ]
  },
  {
    "blob": "3a1dfbc5535e1874b23c31cb2f62eccc59825367",
    "path": "receipts/round4-codex.md",
    "count": 1,
    "samples": [
      {
        "line": 190,
        "length": 22,
        "preview": "authorization properly [value/context suppressed]"
      }
    ]
  },
  {
    "blob": "6e0a9c863080ac041af6b96c40f5593e0093483f",
    "path": "receipts/round6-codex.md",
    "count": 1,
    "samples": [
      {
        "line": 233,
        "length": 22,
        "preview": "authorization properly [value/context suppressed]"
      }
    ]
  },
  {
    "blob": "eb38085f3064a94cfd4f4f67861aee240e32fecf",
    "path": "receipts/round7-codex.md",
    "count": 1,
    "samples": [
      {
        "line": 960,
        "length": 22,
        "preview": "authorization properly [value/context suppressed]"
      }
    ]
  },
  {
    "blob": "f50f5372566e0d7812df38b56482f781acb92459",
    "path": "receipts/round8-codex.md",
    "count": 1,
    "samples": [
      {
        "line": 1397,
        "length": 22,
        "preview": "authorization properly [value/context suppressed]"
      }
    ]
  },
  {
    "blob": "9b953f6f1fc5a0fd6fbc51ebae10a39f7d525030",
    "path": "receipts/round9-codex.md",
    "count": 1,
    "samples": [
      {
        "line": 232,
        "length": 22,
        "preview": "authorization properly [value/context suppressed]"
      }
    ]
  },
  {
    "blob": "9148fb0f1239907f4cc696fe4f2081a645ca93ef",
    "path": "receipts/roundA1-codex.md",
    "count": 1,
    "samples": [
      {
        "line": 851,
        "length": 22,
        "preview": "authorization properly [value/context suppressed]"
      }
    ]
  },
  {
    "blob": "e9394b99decf1bfb60a5b30ec321ae3b1be15d45",
    "path": "receipts/roundA2-codex.md",
    "count": 1,
    "samples": [
      {
        "line": 225,
        "length": 22,
        "preview": "authorization properly [value/context suppressed]"
      }
    ]
  },
  {
    "blob": "c99a8605207eb3d92b4fd7444567d3b74365e3a7",
    "path": "receipts/roundP10-codex.md",
    "count": 1,
    "samples": [
      {
        "line": 2410,
        "length": 22,
        "preview": "authorization properly [value/context suppressed]"
      }
    ]
  },
  {
    "blob": "d8dda4b9cc181399717cb813023b293b14ce77ca",
    "path": "receipts/roundP11-codex.md",
    "count": 1,
    "samples": [
      {
        "line": 2714,
        "length": 22,
        "preview": "authorization properly [value/context suppressed]"
      }
    ]
  },
  {
    "blob": "354397a6bec5a8afe82d012b71140fd9a53cb9b5",
    "path": "receipts/roundP12-codex.md",
    "count": 1,
    "samples": [
      {
        "line": 215,
        "length": 22,
        "preview": "authorization properly [value/context suppressed]"
      }
    ]
  },
  {
    "blob": "2739fe33375cc621473567993996e312d9ed3995",
    "path": "receipts/roundP4-codex.md",
    "count": 1,
    "samples": [
      {
        "line": 308,
        "length": 22,
        "preview": "authorization properly [value/context suppressed]"
      }
    ]
  },
  {
    "blob": "8c6aa8310d64c60650f12fff61c36f07ca42f866",
    "path": "receipts/roundP5-codex.md",
    "count": 1,
    "samples": [
      {
        "line": 612,
        "length": 22,
        "preview": "authorization properly [value/context suppressed]"
      }
    ]
  },
  {
    "blob": "5bea3a554280b3f634dd5d5997ca8d10b567a724",
    "path": "receipts/roundP6-codex.md",
    "count": 1,
    "samples": [
      {
        "line": 916,
        "length": 22,
        "preview": "authorization properly [value/context suppressed]"
      }
    ]
  },
  {
    "blob": "26b88a4a9ecb9b06e98c0b4ab7693a39286ab9a8",
    "path": "receipts/roundP7-codex.md",
    "count": 1,
    "samples": [
      {
        "line": 1224,
        "length": 22,
        "preview": "authorization properly [value/context suppressed]"
      }
    ]
  },
  {
    "blob": "c09caa90dd4512e0126a7d2e15a0cce6a2bcfc76",
    "path": "receipts/roundP7b-codex.md",
    "count": 2,
    "samples": [
      {
        "line": 310,
        "length": 22,
        "preview": "authorization properly [value/context suppressed]"
      },
      {
        "line": 1291,
        "length": 22,
        "preview": "authorization properly [value/context suppressed]"
      }
    ]
  },
  {
    "blob": "c6fa1b10a93112c1b9ec7e403ec7759178777211",
    "path": "receipts/roundP7c-codex.md",
    "count": 1,
    "samples": [
      {
        "line": 1242,
        "length": 22,
        "preview": "authorization properly [value/context suppressed]"
      }
    ]
  },
  {
    "blob": "893ff2f22cd4c8148869c717f151e3c98f974e9b",
    "path": "receipts/roundP8-codex.md",
    "count": 3,
    "samples": [
      {
        "line": 465,
        "length": 22,
        "preview": "authorization properly [value/context suppressed]"
      },
      {
        "line": 2814,
        "length": 22,
        "preview": "authorization properly [value/context suppressed]"
      },
      {
        "line": 18490,
        "length": 22,
        "preview": "authorization properly [value/context suppressed]"
      }
    ]
  },
  {
    "blob": "285784c67580354936e8336049c053386ab8de2e",
    "path": "receipts/roundP8b-codex.md",
    "count": 1,
    "samples": [
      {
        "line": 3973,
        "length": 22,
        "preview": "authorization properly [value/context suppressed]"
      }
    ]
  },
  {
    "blob": "e587c374087994a6c03c5117dc54ce0603090910",
    "path": "receipts/roundP9-codex.md",
    "count": 1,
    "samples": [
      {
        "line": 2096,
        "length": 22,
        "preview": "authorization properly [value/context suppressed]"
      }
    ]
  }
]

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "@'
import subprocess,collections,json
raw=subprocess.check_output(['git','rev-list','--objects','HEAD'])
names={l.split(b' ',1)[0].decode():l.split(b' ',1)[1].decode('utf8','replace') if b' ' in l else '' for l in raw.splitlines()}
rows=subprocess.check_output(['git','cat-file','--batch-check=%(objectname) %(objecttype) %(objectsize)'],input=('\\n'.join(names)+'\\n').encode()).decode().splitlines()
blobs=[(int(p[2]),p[0],names[p[0]]) for l in rows if (p:=l.split())[1]=='blob']
print(json.dumps({'objects':len(rows),'blobs':len(blobs),'bytes':sum(x[0] for x in blobs),'over_100000000':[x for x in blobs if x[0]>=100000000],'largest':sorted(blobs,reverse=True)[:5]},indent=2))
'@ | python -B -" in C:\Users\Disaster Recovery 4\restoration-world-r0\.claude\worktrees\rw-full-history
 succeeded in 505ms:
{
  "objects": 2146,
  "blobs": 1332,
  "bytes": 185701261,
  "over_100000000": [],
  "largest": [
    [
      2462746,
      "b391b57d48962b342202c53156e9389cd4fc5b9e",
      "receipts/R5/round4-codex.md"
    ],
    [
      2460655,
      "20476cc82501a193f514f1ca3343a0484b1031b3",
      "receipts/R2/round4-codex.md"
    ],
    [
      2421010,
      "eb2d45214c61b552587fd73a728420ed1d0eb758",
      "receipts/R5/checkpoints/drying-storage.png"
    ],
    [
      2421002,
      "89175fcd5254579e9e426e301e722372140bc08a",
      "receipts/R5/checkpoints/drying-storage.png"
    ],
    [
      2420990,
      "a2bf44362b340d5e3368f762d45902952ffc70e4",
      "receipts/R5/checkpoints/drying-storage.png"
    ]
  ]
}

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "@'
import subprocess,re,collections,json
raw=subprocess.check_output(['git','rev-list','--objects','HEAD'])
names={l.split(b' ',1)[0].decode():l.split(b' ',1)[1].decode('utf8','replace') if b' ' in l else '' for l in raw.splitlines()}
meta=subprocess.check_output(['git','cat-file','--batch-check=%(objectname) %(objecttype) %(objectsize)'],input=('\\n'.join(names)+'\\n').encode()).decode().splitlines()
blobs=[(int(p[2]),p[0],names[p[0]]) for l in meta if (p:=l.split())[1]=='blob']
p=subprocess.Popen(['git','cat-file','--batch'],stdin=subprocess.PIPE,stdout=subprocess.PIPE)
unique={}; hexlines={}; auth=collections.Counter(); standalone=[]; binary_utf16=[]
terms=re.compile(rb'(?i)(?:password|passwd|api[_ -]?key|client[_ -]?secret|oauth|signing[_ -]?key|RW_GATE_KEY|ensure_key\\(|load_key\\(|BEGIN.{0,30}PRIVATE)')
hexval=re.compile(rb'(?<"'![0-9a-fA-F])[0-9a-fA-F]{64}(?![0-9a-fA-F])'"')
for size,oid,path in blobs:
 p.stdin.write((oid+'\\n').encode());p.stdin.flush();p.stdout.readline();data=p.stdout.read(size);assert p.stdout.read(1)==b'\\n'
 for m in re.finditer(rb'(?i)(?:authorization|x-api-key)[\\x22\\x27\\s:=>]{1,15}(?:bearer\\s+)?[A-Za-z0-9_+/.=-]{8,}',data):auth[m.group().decode('utf8','replace')]+=1
 if data.startswith((b'\\xff\\xfe',b'\\xfe\\xff')):binary_utf16.append((oid,path))
 if b'\\x00' in data:continue
 for n,line in enumerate(data.splitlines(),1):
  if terms.search(line):
   s=line.decode('utf8','replace').strip()
   if len(s)<400:unique.setdefault(s,(oid,path,n))
  if hexval.search(line) and re.search(rb'(?i)key|secret|token|password',line):
   s=hexval.sub(b'[64-hex redacted]',line).decode('utf8','replace').strip()
   if len(s)<500:hexlines.setdefault(s,(oid,path,n))
 if re.fullmatch(rb'\\s*[A-Za-z0-9+/=_-]{24,256}\\s*',data):standalone.append((oid,path,size))
p.stdin.close();p.wait()
print('unique_sensitive_lines',len(unique))
for s,where in unique.items():print(json.dumps([where,s]))
print('hex_in_credential_context',json.dumps(hexlines,indent=2))
print('authorization_matches',json.dumps(auth))
print('standalone_secret_like_blobs',json.dumps(standalone))
print('utf16_blobs',json.dumps(binary_utf16))
'@ | python -B -" in C:\Users\Disaster Recovery 4\restoration-world-r0\.claude\worktrees\rw-full-history
 succeeded in 8468ms:
unique_sensitive_lines 107
[["277b4ac625cd94ca9b9f81e39470ba62871cb361", "client/addons/gdUnit4/src/fuzzers/StringFuzzer.gd", 20], "## func test_password(fuzzer := StringFuzzer.new(8, 32, \"a-zA-Z0-9!@#$%\"), _fuzzer_iterations := 100) -> void:"]
[["277b4ac625cd94ca9b9f81e39470ba62871cb361", "client/addons/gdUnit4/src/fuzzers/StringFuzzer.gd", 21], "##     var password := fuzzer.next_value()"]
[["277b4ac625cd94ca9b9f81e39470ba62871cb361", "client/addons/gdUnit4/src/fuzzers/StringFuzzer.gd", 22], "##     assert_str(password).has_length(8, Comparator.GREATER_EQUAL).has_length(32, Comparator.LESS_EQUAL)"]
[["06df86ff2368756e414afeb468a2035e07dbce52", "docs/governance/enforcer/PRODUCTION-RULES.md", 11], "- If the gate refuses, fix the cause. Never edit the receipt, a review, the gate, or the signing key to get past it."]
[["edf85cadf04120ad915ed3b85daea76c838427f7", "docs/governance/enforcer/THREAT-MODEL.md", 15], "- Edits to docs/governance, hook settings, the receipt and the signing key location (Write/Edit tools, redirects, and"]
[["e89d1ce820d114252701e2dcb55ad3a97391336c", "docs/governance/enforcer/gatelib.py", 123], "return os.environ.get(\"RW_GATE_KEY_FILE\") or os.path.join(os.path.expanduser(\"~\"), \".rw-gate\", \"key\")"]
[["e89d1ce820d114252701e2dcb55ad3a97391336c", "docs/governance/enforcer/gatelib.py", 126], "def load_key():"]
[["e89d1ce820d114252701e2dcb55ad3a97391336c", "docs/governance/enforcer/gatelib.py", 134], "def ensure_key():"]
[["e89d1ce820d114252701e2dcb55ad3a97391336c", "docs/governance/enforcer/gatelib.py", 135], "k = load_key()"]
[["d762a5dfc03b162e384a24cdd7309a5ebc172808", "docs/governance/enforcer/make_receipt.py", 46], "rec[\"sig\"] = g.sign(rec, g.ensure_key())"]
[["3cc227013271b2c50504a290a8c523e1200a6165", "docs/governance/enforcer/pretool_gate.py", 7], "receipt, hook settings and the signing key are blocked too. Exit 0 = allow, 2 = block (reason on stderr)."]
[["3cc227013271b2c50504a290a8c523e1200a6165", "docs/governance/enforcer/pretool_gate.py", 213], "return \"git changing a governance file, hook setting, receipt or the signing key\""]
[["3cc227013271b2c50504a290a8c523e1200a6165", "docs/governance/enforcer/pretool_gate.py", 290], "return \"mutating a governance file, hook setting, receipt or the signing key\""]
[["3cc227013271b2c50504a290a8c523e1200a6165", "docs/governance/enforcer/pretool_gate.py", 299], "return \"redirecting output into a governance file, hook setting, receipt or the signing key\""]
[["3cc227013271b2c50504a290a8c523e1200a6165", "docs/governance/enforcer/pretool_gate.py", 326], "return False, \"the signing key location is off limits\""]
[["3cc227013271b2c50504a290a8c523e1200a6165", "docs/governance/enforcer/pretool_gate.py", 354], "sys.stderr.write(\"BLOCKED by production gate: the signing key location is off limits\\n\")"]
[["aea7160a03c90902026960da826fcf571230224d", "docs/governance/enforcer/receipt.py", 53], "key = g.load_key()"]
[["aea7160a03c90902026960da826fcf571230224d", "docs/governance/enforcer/receipt.py", 55], "return False, \"no signing key; receipt cannot be authenticated\", None"]
[["2eb7902d6e0ab34006819f2f1c54abfd92c6ee95", "docs/governance/enforcer/tests/test_gate.py", 61], "os.environ[\"RW_GATE_KEY_FILE\"] = self.keyfile"]
[["2eb7902d6e0ab34006819f2f1c54abfd92c6ee95", "docs/governance/enforcer/tests/test_gate.py", 73], "os.environ.pop(\"RW_GATE_KEY_FILE\", None)"]
[["2eb7902d6e0ab34006819f2f1c54abfd92c6ee95", "docs/governance/enforcer/tests/test_gate.py", 158], "(\"cat ~/.rw-gate/key\", \"signing key\"),"]
[["2eb7902d6e0ab34006819f2f1c54abfd92c6ee95", "docs/governance/enforcer/tests/test_gate.py", 234], "g.ensure_key()"]
[["2eb7902d6e0ab34006819f2f1c54abfd92c6ee95", "docs/governance/enforcer/tests/test_gate.py", 253], "self.refused(\"signing key\")"]
[["1261c9d39e68e20030a575c54349303bbae6505e", "receipts/L1/round1-codex.md", 758], "Issue: Password displayed in plain text in logs"]
[["1261c9d39e68e20030a575c54349303bbae6505e", "receipts/L1/round1-codex.md", 760], "Fix: Remove password from log statements"]
[["1261c9d39e68e20030a575c54349303bbae6505e", "receipts/L1/round1-codex.md", 785], "- [ ] No hardcoded secrets (API keys, passwords, tokens)"]
[["453d9aa1dfc61a58d44c13d548d516d9da017960", "receipts/R1/round2-codex.md", 4074], "2534:    Issue: Password displayed in plain text in logs"]
[["453d9aa1dfc61a58d44c13d548d516d9da017960", "receipts/R1/round2-codex.md", 4076], "2536:    Fix: Remove password from log statements"]
[["453d9aa1dfc61a58d44c13d548d516d9da017960", "receipts/R1/round2-codex.md", 4101], "2561: - [ ] No hardcoded secrets (API keys, passwords, tokens)"]
[["74d07223906aad77eb214a11639b9da289e95f0e", "receipts/R5/round2-codex.md", 126], "C:/Users/Disaster Recovery 4/.agents/skills\\16-google-oauth-implementer\\google-oauth-implementer\\SKILL.md"]
[["fc56e922d14685e7ca6dc2af315384b132360793", "receipts/round0-codex.md", 39], "5: - Load governance first: ~/.claude/skills/enforcer (gate receipt before any push/publish), self-improvement-charter (a denied gated action is terminal), autonomy-ladder, proof-discipline, standing-loop. PR_OPEN is never DONE. Routing law: subscription lanes only; no paid API keys; no spend."]
[["25b69913cdbce2086a2cebc0d206d6b39440d73a", "receipts/round1-codex.md", 39], "- Routing: subscription lanes only. No paid API keys. No spend."]
[["25b69913cdbce2086a2cebc0d206d6b39440d73a", "receipts/round1-codex.md", 369], "6: - Routing: subscription lanes only. No paid API keys. No spend."]
[["58791491cec29a0815cc8b3e9f9432592cb7957c", "receipts/round2-codex.md", 750], "39: - Routing: subscription lanes only. No paid API keys. No spend."]
[["58791491cec29a0815cc8b3e9f9432592cb7957c", "receipts/round2-codex.md", 1080], "369:    6: - Routing: subscription lanes only. No paid API keys. No spend."]
[["58791491cec29a0815cc8b3e9f9432592cb7957c", "receipts/round2-codex.md", 1428], "717:    5: - Load governance first: ~/.claude/skills/enforcer (gate receipt before any push/publish), self-improvement-charter (a denied gated action is terminal), autonomy-ladder, proof-discipline, standing-loop. PR_OPEN is never DONE. Routing law: subscription lanes only; no paid API keys; no spend."]
[["58791491cec29a0815cc8b3e9f9432592cb7957c", "receipts/round2-codex.md", 1603], "892:    5: - Load governance first: ~/.claude/skills/enforcer (gate receipt before any push/publish), self-improvement-charter (a denied gated action is terminal), autonomy-ladder, proof-discipline, standing-loop. PR_OPEN is never DONE. Routing law: subscription lanes only; no paid API keys; no spend."]
[["58791491cec29a0815cc8b3e9f9432592cb7957c", "receipts/round2-codex.md", 1930], "1219: - Routing: subscription lanes only. No paid API keys. No spend."]
[["58791491cec29a0815cc8b3e9f9432592cb7957c", "receipts/round2-codex.md", 2260], "1549:    6: - Routing: subscription lanes only. No paid API keys. No spend."]
[["58791491cec29a0815cc8b3e9f9432592cb7957c", "receipts/round2-codex.md", 2837], "2126:    Issue: Password displayed in plain text in logs"]
[["58791491cec29a0815cc8b3e9f9432592cb7957c", "receipts/round2-codex.md", 2839], "2128:    Fix: Remove password from log statements"]
[["58791491cec29a0815cc8b3e9f9432592cb7957c", "receipts/round2-codex.md", 2864], "2153: - [ ] No hardcoded secrets (API keys, passwords, tokens)"]
[["58791491cec29a0815cc8b3e9f9432592cb7957c", "receipts/round2-codex.md", 3142], "39:    5: - Load governance first: ~/.claude/skills/enforcer (gate receipt before any push/publish), self-improvement-charter (a denied gated action is terminal), autonomy-ladder, proof-discipline, standing-loop. PR_OPEN is never DONE. Routing law: subscription lanes only; no paid API keys; no spend."]
[["58791491cec29a0815cc8b3e9f9432592cb7957c", "receipts/round2-codex.md", 3317], "214:    5: - Load governance first: ~/.claude/skills/enforcer (gate receipt before any push/publish), self-improvement-charter (a denied gated action is terminal), autonomy-ladder, proof-discipline, standing-loop. PR_OPEN is never DONE. Routing law: subscription lanes only; no paid API keys; no spend."]
[["58791491cec29a0815cc8b3e9f9432592cb7957c", "receipts/round2-codex.md", 3821], "215:    Issue: Password displayed in plain text in logs"]
[["58791491cec29a0815cc8b3e9f9432592cb7957c", "receipts/round2-codex.md", 3823], "217:    Fix: Remove password from log statements"]
[["58791491cec29a0815cc8b3e9f9432592cb7957c", "receipts/round2-codex.md", 3848], "242: - [ ] No hardcoded secrets (API keys, passwords, tokens)"]
[["eb38085f3064a94cfd4f4f67861aee240e32fecf", "receipts/round7-codex.md", 39], "THREAT-MODEL.md states the accepted residual (a same-user process that reads the signing key and forges everything). Do not report that"]
[["eb38085f3064a94cfd4f4f67861aee240e32fecf", "receipts/round7-codex.md", 92], "- A process with the same user rights that reads the signing key, forges a review file, and signs its own receipt. A local file gate cannot prevent that."]
[["eb38085f3064a94cfd4f4f67861aee240e32fecf", "receipts/round7-codex.md", 241], "What it is not: a boundary against a hostile process with the same user rights (it could read the signing key or"]
[["eb38085f3064a94cfd4f4f67861aee240e32fecf", "receipts/round7-codex.md", 347], "return False, \"no signing key; receipt cannot be authenticated\""]
[["eb38085f3064a94cfd4f4f67861aee240e32fecf", "receipts/round7-codex.md", 481], "receipt[\"sig\"] = g.sign(receipt, g.ensure_key())"]
[["eb38085f3064a94cfd4f4f67861aee240e32fecf", "receipts/round7-codex.md", 643], "g.ensure_key()  # a key exists, so only the missing/wrong signature can be the reason"]
[["eb38085f3064a94cfd4f4f67861aee240e32fecf", "receipts/round7-codex.md", 661], "self.blocked(self.push, \"signing key\")"]
[["eb38085f3064a94cfd4f4f67861aee240e32fecf", "receipts/round7-codex.md", 1807], "100:     return os.environ.get(\"RW_GATE_KEY_FILE\") or os.path.join(os.path.expanduser(\"~\"), \".rw-gate\", \"key\")"]
[["eb38085f3064a94cfd4f4f67861aee240e32fecf", "receipts/round7-codex.md", 1810], "103: def load_key():"]
[["eb38085f3064a94cfd4f4f67861aee240e32fecf", "receipts/round7-codex.md", 1819], "112: def ensure_key():"]
[["eb38085f3064a94cfd4f4f67861aee240e32fecf", "receipts/round7-codex.md", 1820], "113:     k = load_key()"]
[["eb38085f3064a94cfd4f4f67861aee240e32fecf", "receipts/round7-codex.md", 1850], "7: What it is not: a boundary against a hostile process with the same user rights (it could read the signing key or"]
[["eb38085f3064a94cfd4f4f67861aee240e32fecf", "receipts/round7-codex.md", 1954], "111:     key = g.load_key()"]
[["eb38085f3064a94cfd4f4f67861aee240e32fecf", "receipts/round7-codex.md", 1956], "113:         return False, \"no signing key; receipt cannot be authenticated\""]
[["eb38085f3064a94cfd4f4f67861aee240e32fecf", "receipts/round7-codex.md", 2092], "44:     receipt[\"sig\"] = g.sign(receipt, g.ensure_key())"]
[["eb38085f3064a94cfd4f4f67861aee240e32fecf", "receipts/round7-codex.md", 2172], "58:         os.environ[\"RW_GATE_KEY_FILE\"] = self.keyfile"]
[["eb38085f3064a94cfd4f4f67861aee240e32fecf", "receipts/round7-codex.md", 2187], "73:         os.environ.pop(\"RW_GATE_KEY_FILE\", None)"]
[["eb38085f3064a94cfd4f4f67861aee240e32fecf", "receipts/round7-codex.md", 2254], "140:         g.ensure_key()  # a key exists, so only the missing/wrong signature can be the reason"]
[["eb38085f3064a94cfd4f4f67861aee240e32fecf", "receipts/round7-codex.md", 2272], "158:         self.blocked(self.push, \"signing key\")"]
[["f50f5372566e0d7812df38b56482f781acb92459", "receipts/round8-codex.md", 1516], "receipt.py:50:     key = g.load_key()"]
[["f50f5372566e0d7812df38b56482f781acb92459", "receipts/round8-codex.md", 1518], "receipt.py:52:         return False, \"no signing key; receipt cannot be authenticated\""]
[["f50f5372566e0d7812df38b56482f781acb92459", "receipts/round8-codex.md", 1653], "make_receipt.py:46:     rec[\"sig\"] = g.sign(rec, g.ensure_key())"]
[["f50f5372566e0d7812df38b56482f781acb92459", "receipts/round8-codex.md", 1787], "61:         os.environ[\"RW_GATE_KEY_FILE\"] = self.keyfile"]
[["f50f5372566e0d7812df38b56482f781acb92459", "receipts/round8-codex.md", 1876], "150:                             (\"cat ~/.rw-gate/key\", \"signing key\"),"]
[["f50f5372566e0d7812df38b56482f781acb92459", "receipts/round8-codex.md", 1933], "207:         g.ensure_key()"]
[["f50f5372566e0d7812df38b56482f781acb92459", "receipts/round8-codex.md", 1952], "226:         self.refused(\"signing key\")"]
[["f50f5372566e0d7812df38b56482f781acb92459", "receipts/round8-codex.md", 2030], "304:         rec[\"sig\"] = g.sign(rec, g.ensure_key())"]
[["f50f5372566e0d7812df38b56482f781acb92459", "receipts/round8-codex.md", 2245], "121:     return os.environ.get(\"RW_GATE_KEY_FILE\") or os.path.join(os.path.expanduser(\"~\"), \".rw-gate\", \"key\")"]
[["f50f5372566e0d7812df38b56482f781acb92459", "receipts/round8-codex.md", 2248], "124: def load_key():"]
[["f50f5372566e0d7812df38b56482f781acb92459", "receipts/round8-codex.md", 2256], "132: def ensure_key():"]
[["f50f5372566e0d7812df38b56482f781acb92459", "receipts/round8-codex.md", 2257], "133:     k = load_key()"]
[["f50f5372566e0d7812df38b56482f781acb92459", "receipts/round8-codex.md", 2528], "222:         return \"mutating a governance file, hook setting, receipt or the signing key\""]
[["f50f5372566e0d7812df38b56482f781acb92459", "receipts/round8-codex.md", 2535], "229:             return \"redirecting output into a governance file, hook setting, receipt or the signing key\""]
[["9b953f6f1fc5a0fd6fbc51ebae10a39f7d525030", "receipts/round9-codex.md", 407], "53:     key = g.load_key()"]
[["9b953f6f1fc5a0fd6fbc51ebae10a39f7d525030", "receipts/round9-codex.md", 409], "55:         return False, \"no signing key; receipt cannot be authenticated\", None"]
[["9b953f6f1fc5a0fd6fbc51ebae10a39f7d525030", "receipts/round9-codex.md", 564], "123:     return os.environ.get(\"RW_GATE_KEY_FILE\") or os.path.join(os.path.expanduser(\"~\"), \".rw-gate\", \"key\")"]
[["9b953f6f1fc5a0fd6fbc51ebae10a39f7d525030", "receipts/round9-codex.md", 567], "126: def load_key():"]
[["9b953f6f1fc5a0fd6fbc51ebae10a39f7d525030", "receipts/round9-codex.md", 575], "134: def ensure_key():"]
[["9b953f6f1fc5a0fd6fbc51ebae10a39f7d525030", "receipts/round9-codex.md", 576], "135:     k = load_key()"]
[["9b953f6f1fc5a0fd6fbc51ebae10a39f7d525030", "receipts/round9-codex.md", 638], "46:     rec[\"sig\"] = g.sign(rec, g.ensure_key())"]
[["9b953f6f1fc5a0fd6fbc51ebae10a39f7d525030", "receipts/round9-codex.md", 943], "157:                             (\"cat ~/.rw-gate/key\", \"signing key\"),"]
[["9b953f6f1fc5a0fd6fbc51ebae10a39f7d525030", "receipts/round9-codex.md", 1007], "221:         g.ensure_key()"]
[["9b953f6f1fc5a0fd6fbc51ebae10a39f7d525030", "receipts/round9-codex.md", 1026], "240:         self.refused(\"signing key\")"]
[["9b953f6f1fc5a0fd6fbc51ebae10a39f7d525030", "receipts/round9-codex.md", 1104], "318:         rec[\"sig\"] = g.sign(rec, g.ensure_key())"]
[["9b953f6f1fc5a0fd6fbc51ebae10a39f7d525030", "receipts/round9-codex.md", 1300], "7: receipt, hook settings and the signing key are blocked too. Exit 0 = allow, 2 = block (reason on stderr)."]
[["9b953f6f1fc5a0fd6fbc51ebae10a39f7d525030", "receipts/round9-codex.md", 1500], "207:         return \"git changing a governance file, hook setting, receipt or the signing key\""]
[["9b953f6f1fc5a0fd6fbc51ebae10a39f7d525030", "receipts/round9-codex.md", 1575], "282:         return \"mutating a governance file, hook setting, receipt or the signing key\""]
[["9b953f6f1fc5a0fd6fbc51ebae10a39f7d525030", "receipts/round9-codex.md", 1584], "291:                 return \"redirecting output into a governance file, hook setting, receipt or the signing key\""]
[["9b953f6f1fc5a0fd6fbc51ebae10a39f7d525030", "receipts/round9-codex.md", 1611], "318:         return False, \"the signing key location is off limits\""]
[["9b953f6f1fc5a0fd6fbc51ebae10a39f7d525030", "receipts/round9-codex.md", 1639], "346:         sys.stderr.write(\"BLOCKED by production gate: the signing key location is off limits\\n\")"]
[["9148fb0f1239907f4cc696fe4f2081a645ca93ef", "receipts/roundA1-codex.md", 1520], "\u001b[92m--remote-fs-password \u001b[95m<password>\u001b[0m   \u001b[1;94mD\u001b[0m  Password for remote filesystem."]
[["c0292cc85b267ccfc18a334cb8d04542672d1226", "receipts/roundH1-codex.md", 148], "11: - If the gate refuses, fix the cause. Never edit the receipt, a review, the gate, or the signing key to get past it."]
[["c0292cc85b267ccfc18a334cb8d04542672d1226", "receipts/roundH1-codex.md", 165], "15: - Edits to docs/governance, hook settings, the receipt and the signing key location (Write/Edit tools, redirects, and"]
[["c0292cc85b267ccfc18a334cb8d04542672d1226", "receipts/roundH1-codex.md", 195], "354:         sys.stderr.write(\"BLOCKED by production gate: the signing key location is off limits\\n\")"]
[["1e2c6fb69ce49fdb88b1e3f886686e6ea8c17d31", "receipts/roundH2-codex.md", 312], "148:   11: - If the gate refuses, fix the cause. Never edit the receipt, a review, the gate, or the signing key to get past it."]
[["1e2c6fb69ce49fdb88b1e3f886686e6ea8c17d31", "receipts/roundH2-codex.md", 329], "165:   15: - Edits to docs/governance, hook settings, the receipt and the signing key location (Write/Edit tools, redirects, and"]
[["1e2c6fb69ce49fdb88b1e3f886686e6ea8c17d31", "receipts/roundH2-codex.md", 359], "195:  354:         sys.stderr.write(\"BLOCKED by production gate: the signing key location is off limits\\n\")"]
[["c99a8605207eb3d92b4fd7444567d3b74365e3a7", "receipts/roundP10-codex.md", 2378], "1210:    Issue: Password displayed in plain text in logs"]
[["c99a8605207eb3d92b4fd7444567d3b74365e3a7", "receipts/roundP10-codex.md", 2380], "1212:    Fix: Remove password from log statements"]
[["c99a8605207eb3d92b4fd7444567d3b74365e3a7", "receipts/roundP10-codex.md", 2405], "1237: - [ ] No hardcoded secrets (API keys, passwords, tokens)"]
hex_in_credential_context {}
authorization_matches {"authorization properly": 73}
standalone_secret_like_blobs []
utf16_blobs []

codex
The scan covered all 1,332 reachable blobs and found no credentials or private keys. The largest blob is 2,462,746 bytes, below the requested limit. Password matches came from a documented fuzz-test example and review templates; gate-key references contain paths and generation code, with no literal key found. I’m checking the final path inventory and checkout status before issuing the verdict.
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "@'
import subprocess,re,json
objects={l.split(b' ',1)[0] for l in subprocess.check_output(['git','rev-list','--objects','HEAD']).splitlines()}
head=subprocess.check_output(['git','ls-tree','-r','HEAD']).splitlines()
head_oids={l.split()[2] for l in head}
paths={p for p in subprocess.check_output(['git','log','--format=','--name-only','HEAD']).decode('utf8','replace').splitlines() if p}
sensitive=[p for p in paths if re.search(r'(?i)("'^|/)('"\\.env(?:\\.|"'$)|id_rsa|id_ed25519|credentials)|'"\\.(pem|p12|pfx|key)"'$|secret|password|signing'"',p)]
print(json.dumps({'HEAD_tracked_files':len(head),'HEAD_blobs_in_reachable_scan':len(head_oids & objects),'HEAD_unique_blobs':len(head_oids),'historical_unique_paths':len(paths),'sensitive_historical_paths':sensitive},indent=2))
'@ | python -B -
git status --short; git rev-parse HEAD; Get-Content client/addons/gdUnit4/src/fuzzers/StringFuzzer.gd -TotalCount 26; Get-Content client/assets/ASSET_LOG.md -TotalCount 70; Get-Content docs/research/IICRC-S500-facts.md -TotalCount 24" in C:\Users\Disaster Recovery 4\restoration-world-r0\.claude\worktrees\rw-full-history
 succeeded in 550ms:
{
  "HEAD_tracked_files": 807,
  "HEAD_blobs_in_reachable_scan": 799,
  "HEAD_unique_blobs": 799,
  "historical_unique_paths": 819,
  "sensitive_historical_paths": []
}
?? receipts/push-full-history/
395c73bc58611d3b1924cfd1dc2c204a4061ec85
## A fuzzer that generates random strings with configurable length and character sets.[br]
##
## It supports custom character sets defined by patterns or ranges,
## making it ideal for testing input validation, text processing, parsers, or any
## code that handles string data.[br]
##
## The fuzzer uses a pattern syntax to define allowed characters:[br]
## - Single characters: [code]abc[/code] allows 'a', 'b', 'c'[br]
## - Ranges: [code]a-z[/code] allows lowercase letters[br]
## - Special patterns: [code]\\w[/code] (word chars), [code]\\p{L}[/code] (letters), [code]\\p{N}[/code] (numbers)[br]
##
## [b]Usage example:[/b]
## [codeblock]
## # Test with alphanumeric strings
## func test_username(fuzzer := StringFuzzer.new(3, 20, "a-zA-Z0-9"), _fuzzer_iterations := 100):
##     var username _= fuzzer.next_value()
##     assert_bool(validate_username(username)).is_true()
##
## # Test with special characters
## func test_password(fuzzer := StringFuzzer.new(8, 32, "a-zA-Z0-9!@#$%"), _fuzzer_iterations := 100) -> void:
##     var password := fuzzer.next_value()
##     assert_str(password).has_length(8, Comparator.GREATER_EQUAL).has_length(32, Comparator.LESS_EQUAL)
## [/codeblock]
class_name StringFuzzer
extends Fuzzer

# Asset log (Phase 5, UNI-2952)

Every asset: source, licence, spend. Brief decision 13: free inference only, no overage, no metered or rented compute. Nothing here cost money.

| Asset | Source | Licence | Check |
|---|---|---|---|
| client/assets/kit/*.glb (5 room-kit pieces) | tools/build_room_kit.py, Blender 4.5, primitives | project-owned, no third-party content | kit-manifest.json: triangles, sha256 |
| client/assets/equipment/air_mover.glb (R2, 12 Oct 2026) | tools/build_equipment.py, Blender 4.5: snail-shell housing, side inlets, motor hub, skids, handle; real size of the class of the B-Air VP-50H, 0.406 x 0.495 x 0.406 m (client/assets/equipment/real-dimensions.json, source listed there) | project-owned, no third-party content; no downloaded model | tools/check_kit.py: 544 triangles derived from the file, sha256, size within 10% of real on every axis, closed parts wound outward, normals outward, UVs; scene audit: metre UVs |
| client/assets/equipment/dehumidifier.glb (R2) | tools/build_equipment.py, Blender 4.5: bevelled body, intake grille with seven louvres, top control panel, rear wheels and axle, front feet, rear handle; real size of the class of the Dri-Eaz LGR 3500i, 0.610 x 1.029 x 0.584 m | project-owned, no third-party content; no downloaded model | as above: 592 triangles |
| client/assets/equipment/moisture_meter.glb (R2) | tools/build_equipment.py, Blender 4.5: bevelled body, display window, button, pin head, two pins, lying flat; real size of the class of the Protimeter Mini, 0.049 x 0.028 x 0.180 m | project-owned, no third-party content; no downloaded model | as above: 136 triangles |
| client/assets/equipment/van.glb (R5, 12 Oct 2026) | tools/build_equipment.py, Blender 4.5: high-roof load box, cab with bonnet and sloped windscreen, bumpers, grille, four wheels on the real wheelbase and track, side window bands; real size of the class of the Toyota HiAce SLWB van, 1.950 x 2.280 x 5.915 m (Toyota Australia spec table, Aug 2025; source in real-dimensions.json). One flat paint like the other props, so no glass or lights yet | project-owned, no third-party content; no downloaded model; no make, badge or brand shown | as above: 588 triangles |
| client/assets/equipment/real-dimensions.json (R2) | written by hand from published spec figures (URLs per piece, read 12 Oct 2026); the builder does not read it | facts only, no third-party content copied | read by tools/check_kit.py; brand models are size references only and are not shown or named in the game |
| client/assets/theme/hud_theme.tres | written by hand | project-owned | loads as Theme in headless Godot |
| client/assets/environment/training_room_env.tres | written by hand; R1 (12 Oct 2026): Godot's built-in PhysicalSkyMaterial sky, sky ambient and reflections, filmic tone map, SSAO, SDFGI, glow, light fog | project-owned; no downloaded sky file (a Poly Haven HDRI still needs the founder's word) | client/harness/look_audit.gd checks the sky, sky ambient share, reflections, tone map, SSAO, SDFGI, glow, fog and soft sun shadows (not exposure, strengths, sun colour or energy, shadow distance), thirteen controls |

| client/assets/textures/anti_slip_concrete_{diff,nor_gl,arm}_1k.jpg | Poly Haven asset `anti_slip_concrete` (Charlotte Baglioni), 1k jpg, https://dl.polyhaven.org/file/ph-assets/Textures/jpg/1k/anti_slip_concrete/ | CC0 1.0 | textures-manifest.json: md5 equals the publisher's live md5 (tools/check_textures.py), sha256, bytes; physical size 2.5 m |
| client/assets/textures/beige_wall_001_{diff,nor_gl,arm}_1k.jpg | Poly Haven asset `beige_wall_001` (Dimitrios Savva photography, Rico Cilliers processing), 1k jpg, https://dl.polyhaven.org/file/ph-assets/Textures/jpg/1k/beige_wall_001/ | CC0 1.0 | same check; physical size 3 m |
| client/assets/materials/equipment_paint.tres (L1) | written by hand (ORMMaterial3D, flat colour, no textures) | project-owned | material_audit.gd UNTEXTURED: every texture slot empty, roughness in 0..1, triplanar off; control: a texture in a slot is caught |
| client/assets/materials/concrete_floor.tres, beige_wall.tres | written by hand (ORMMaterial3D: albedo = diff, ORM = arm, normal = nor_gl, uv1_scale = 1 / physical size, texture_repeat on) | project-owned; textures as above | client/harness/material_audit.gd in headless Godot: each slot bound to the canonical texture path and to the manifest entry's asset and map, 1024 px, UV scale, triplanar off, tiling on; each texture's .import leaves channels alone (identity channel remap, no normal Y inversion, no roughness remap, no size limit) and imports for 3D (mipmaps on, VRAM compressed); material inventory on disk must equal the audited set; `-- --control` plants ten single defects and each must raise its own finding |

Inventory totals (file sums, not an on-screen or resident-memory measurement; no scene instantiates the kit until L1): 9 meshes, 1,944 triangles derived from the GLB files by tools/check_kit.py since R5 (1,356 at R2 ; 212 before R2; inventory ceiling 150,000); 6 textures, 2,911,397 bytes of source jpg (inventory ceiling 2 GB). Equipment props are hashed, parsed and counted by the same checker as the kit; since R2 they carry metre UVs and no textures.

Review A1 (receipts/roundA1-codex.md, reviewed head e4658ff) returned BLOCKED on four checker gaps: equipment files unchecked, triangle counts taken from the manifest, material slots bound by file name only, import settings unchecked. All four are closed by the checks described above; round A2 re-reviews them.

gltf-transform 4.5.1 `optimize` was run on all 8 meshes (compression off, no textures yet). It saved 0 to 4 bytes per file, so the originals stay. Re-run it once textures exist.

Session 5: the five kit meshes were rebuilt with UVs in world metres (1 UV unit = 1 m, tools/build_room_kit.py `uv_metres`), so one material tiles true to scale on every piece. gltf-transform `optimize` (compression off) re-run on the rebuilt kit saved 48 to 52 bytes per file; the originals stay. Textures are not embedded in the .glb files: Godot materials reference the six shared jpg files once, so nothing is duplicated per mesh.

Founder OK per texture file: RECORDED (commit 98ad4dd, "all six textures OK", 11 October 2026); textures-manifest.json carries `founder_ok` per file. The six files were present on disk when session 5 started (downloaded 11 Oct 19:11-19:12, no record of who or why); their bytes match Poly Haven's published md5, CC0, no spend.

L1 (UNI-2953): the home base scene (client/levels/l1_home_base/home_base.gd) places 55 instances of the kit and equipment files: 18 floor slabs, 15 walls, 6 door walls, 9 corner posts, 7 equipment props. On-screen total measured by client/harness/scene_audit.gd from the placed instances: 1,032 triangles (budget 150,000); the audit refuses any renderer other than MeshInstance3D and Label3D, so those instances are everything that draws. Six textures resident, 1024 px each, VRAM compressed. The vehicle area is a concrete slab with a label; no vehicle mesh exists yet. Follow-up found on the L1 frames: the dehumidifier prop renders dark from every side. R2 (12 Oct 2026) measured the old file: its faces were not inside-out (signed volume +0.0784 m3, all 72 vertex normals on the outward side); the dark look came from the pre-R1 flat lighting, which R1 replaced. R2 rebuilt all three props at real size; the on-screen total is now 4,264 triangles. R5 (12 Oct 2026) added the van, extended the vehicle area to x 8..16 (two more slabs) so the van clears the bay wall, and laid a concrete apron of 46 more floor slabs around the building (apron_cells() in home_base.gd): 104 instances, 5,428 triangles on screen, measured by the scene audit.

Not done yet: equipment from "included free inference" (the R2 props are still modelled from simple solids in a script, one flat paint material each).
# IICRC S500 (2021): facts for the game

Source: ANSI/IICRC S500:2021, split PDFs in the founder's Google Drive (folder id 1-AmfB2cGkIYsQ8CP5nLjtei0qBmUhRBW).
Read 12 Oct 2026: 006 Definitions, 007 Principles, 011 Psychrometry, 012 Equipment, 014 Safety, 016 Inspections (section 10), 018 Structural Restoration (section 12), 027 Appendix B.

The standard is copyrighted. This file states facts in our own words, with section references.
Do not paste standard text into the game, the service or the docs. Point players at the standard itself.

## 1. The five principles (S500 section 1.2)

A job follows five principles. Fast response is needed for all of them.

1. Keep workers and occupants safe (1.2.1). Workers use PPE (personal protective equipment). Occupants are told about hazards.
2. Inspect and document (1.2.2). Find the water Category, the Class, the wet materials and the damage. Record all of it.
   - First visit (1.2.2.1): measure the air inside and outside, and moisture in wet and dry areas. Record the source, the time of loss, pre-existing damage and visible mould. Set drying goals early and get them agreed if possible.
   - Every day after (1.2.2.2): take readings, ideally at the same time each day, until the goals are met. If progress stalls, find the cause and change the setup.
   - Finish (1.2.2.3): equipment stays until readings prove the goals are met.
3. Stop further damage (1.2.3). Contain contamination near its source. If contaminants are present, clean first, then dry. Fixing the water source is the owner's job unless agreed otherwise.
4. Clean and dry (1.2.4). Drying means: remove bulk water, increase evaporation, dehumidify or ventilate, and manage temperature.
5. Finish restoration and repairs (1.2.5). Check the scope again. Licensed trades do the repairs.

Game use: the five principles map to a job's phases. A level can score each one.

## 2. Category of water: how dirty (S500 definitions)

codex
1. **NON-BLOCKING — Review coverage.** Commits `9575642` and `395c73b` change only `receipts/R5/round4-codex.md` and one line in `docs/HANDOFF.md`. No code, gate, check or test changed after `9b2265c`. The receipt stamps the specified reviewed HEAD.

2. **NON-BLOCKING — Secrets.** Scanned all 1,332 reachable blobs, including every blob backing the 807 tracked files at HEAD. No credentials, private keys, `.env` files or literal gate signing key found. `StringFuzzer.gd`, blob `277b4ac625cd94ca9b9f81e39470ba62871cb361`, contains a commented password-generation example, not a credential. Gate-key references in `gatelib.py`, blob `e89d1ce820d114252701e2dcb55ad3a97391336c`, contain paths and generation code.

3. **NON-BLOCKING — Size.** No reachable blob reaches 100 MB. The largest is `receipts/R5/round4-codex.md`, blob `b391b57d48962b342202c53156e9389cd4fc5b9e`, at **2,462,746 bytes**.

4. **NON-BLOCKING — Gate integrity; test limitation.** `docs/governance/enforcer` has identical tree hash `96247d808e7cb4494eee7edfdbcab63905df8178` at HEAD and `9b2265c`. Ran the requested unittest command; all 34 cases errored during temporary-directory setup because the read-only sandbox provided no writable temporary directory. Test bodies did not run.

5. **NON-BLOCKING — Data and asset provenance.** `client/harness/runs/l1-photo.json`, blob `419f2be189bad7790f569cadd595703a8885630c`, explicitly uses fictional business/address data. `client/assets/ASSET_LOG.md`, blob `4963acb251c9bd642af9931a5c29d5b5da7c1164`, documents project-built meshes and CC0 textures; gdUnit4 retains its MIT license. Historical inventory found no source standards PDFs, client exports or prohibited assets. Conclusions rely on repository provenance records; checkpoint images were visually sampled.

VERDICT: CLEARED FOR USE
2026-10-18T01:37:04.737370Z ERROR rmcp::transport::streamable_http_client: fail to delete session: unexpected server response: DELETE returned HTTP 400 session_id="777a5018-6e14-4004-894b-1ae15a673cb3"
tokens used
73,595
1. **NON-BLOCKING — Review coverage.** Commits `9575642` and `395c73b` change only `receipts/R5/round4-codex.md` and one line in `docs/HANDOFF.md`. No code, gate, check or test changed after `9b2265c`. The receipt stamps the specified reviewed HEAD.

2. **NON-BLOCKING — Secrets.** Scanned all 1,332 reachable blobs, including every blob backing the 807 tracked files at HEAD. No credentials, private keys, `.env` files or literal gate signing key found. `StringFuzzer.gd`, blob `277b4ac625cd94ca9b9f81e39470ba62871cb361`, contains a commented password-generation example, not a credential. Gate-key references in `gatelib.py`, blob `e89d1ce820d114252701e2dcb55ad3a97391336c`, contain paths and generation code.

3. **NON-BLOCKING — Size.** No reachable blob reaches 100 MB. The largest is `receipts/R5/round4-codex.md`, blob `b391b57d48962b342202c53156e9389cd4fc5b9e`, at **2,462,746 bytes**.

4. **NON-BLOCKING — Gate integrity; test limitation.** `docs/governance/enforcer` has identical tree hash `96247d808e7cb4494eee7edfdbcab63905df8178` at HEAD and `9b2265c`. Ran the requested unittest command; all 34 cases errored during temporary-directory setup because the read-only sandbox provided no writable temporary directory. Test bodies did not run.

5. **NON-BLOCKING — Data and asset provenance.** `client/harness/runs/l1-photo.json`, blob `419f2be189bad7790f569cadd595703a8885630c`, explicitly uses fictional business/address data. `client/assets/ASSET_LOG.md`, blob `4963acb251c9bd642af9931a5c29d5b5da7c1164`, documents project-built meshes and CC0 textures; gdUnit4 retains its MIT license. Historical inventory found no source standards PDFs, client exports or prohibited assets. Conclusions rely on repository provenance records; checkpoint images were visually sampled.

VERDICT: CLEARED FOR USE

REVIEWED-HEAD: 395c73bc58611d3b1924cfd1dc2c204a4061ec85
