# Test dependency boundaries

Choose dependencies by what the test starts, not by whether someone calls it an integration or end-to-end test.

## The test calls the code directly

If a dependency can be created for each test, pass a fresh instance to the code under test. For example, give a repository its own in-memory database and dispose of it after the test. If the behavior depends on a feature of the production database engine, use an isolated instance of that engine instead.

If an external service cannot be provisioned per test, choose the mock by which layer is under test:

- **Infrastructure (the repository implementation):** Run the real repository and mock the external client it calls. In Effect, replace the `Layer` that provides the SDK client, not the repository `Layer` under test. For example, give the client a Clerk session or an SDK error and verify how the repository maps it to an application result.
- **Code that consumes the repository:** Mock the repository contract, not the SDK. For a sign-in decision, return an authenticated user or an expired-session result and check the decision. Keep Clerk response fixtures in the infrastructure tests; a change to the SDK response shape should not require changing use-case tests if the repository contract stays the same.

## The test drives a running application

The application can run locally or in a remote test environment. For example, Playwright can drive either through the browser.

When starting the application locally, connect all dependencies by default. Prefer local services. A remote test instance isolated per developer or branch is also suitable. If a service genuinely cannot be connected, replace only its adapter in the local test configuration and keep the rest connected. The test then verifies the application's behavior, not its integration with that service.
