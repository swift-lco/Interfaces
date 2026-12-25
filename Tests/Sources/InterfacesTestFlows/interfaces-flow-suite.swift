import TestFlows

enum InterfacesFlowSuite {
    static let suite = TestSuite("interfaces", title: "Interfaces flow tests", tests: [
        shellFlow,
        ptyFlow,
        gitRepoFlow,
        gitRepoAcquisitionFlow,
        gitManagerDiffFlow,
        gitManagerWorktreeFlow,
        gitManagerIntegrationPlanFlow,
        gitManagerIntegrationExecutionFlow,
        osaScriptFlow,
        weasyPrintFlow,
    ])
}
