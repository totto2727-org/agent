# Test dependency boundaries

Choose dependencies by what the test exercises, not by whether someone calls it an integration or end-to-end test.

## The test calls the code directly

For example, a Vitest test imports a function or mounts a component. This includes Vitest Browser Mode with the Playwright provider: running the component in a browser does not turn it into a whole-application test.

If a dependency can be created for each test, pass a fresh instance to the code under test. For example, give a repository its own in-memory database and dispose of it after the test. If the behavior depends on a feature of the production database engine, use an isolated instance of that engine instead.

If an external service cannot be provisioned per test, choose the mock by which layer is under test:

- **Infrastructure (the repository implementation):** Run the real repository and mock the external client it calls. In Effect, replace the `Layer` that provides the SDK client, not the repository `Layer` under test. For example, give the client a Clerk session or an SDK error and verify how the repository maps it to an application result.
- **Code that consumes the repository:** Mock the repository contract, not the SDK. For a sign-in decision, return an authenticated user or an expired-session result and check the decision. Keep Clerk response fixtures in the infrastructure tests; a change to the SDK response shape should not require changing use-case tests if the repository contract stays the same.

## The test drives a running application

For example, a Playwright Test or case-yard scenario exercises the running application through its public interface rather than importing the code under test.

### The target is a remote deployment

Drive the deployed application through its URL. The test exercises the connections already configured for that deployment; it does not choose endpoints or replace adapters. This is still a deployment test if the browser runs on a developer's machine.

### The target is a locally reproduced environment

Start the application locally and connect its dependencies by default. If a production-like service is easy to run locally, connect to that real instance instead of mocking it. For example, if production uses PostgreSQL and it runs readily on the developer's machine, point the application at local PostgreSQL rather than mocking database calls. A remote instance isolated per developer or branch is also suitable when a local instance is impractical. Using a remote database does not make the local application a remote deployment. If a service cannot be connected, replace only its adapter in the local test configuration. The test does not verify integration with that service.
