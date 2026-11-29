# Test dependency boundaries

Choose dependencies by what the test starts, not by whether someone calls it an integration or end-to-end test.

## The test calls the code directly

- If a dependency can be created for each test, pass a fresh instance to the code under test. For example, give a repository its own in-memory database and dispose of it after the test. If the behavior depends on a feature of the production database engine, use an isolated instance of that engine instead.
- If a dependency cannot be created per test, isolate it behind the application's adapter and supply a mock there. For example, test a sign-in decision with the authentication results the application can receive, without creating a Clerk tenant or mocking the sign-in logic itself.

## The test drives a running application

The application can run locally or in a remote test environment. For example, Playwright can drive either through the browser.

When starting the application locally, connect all dependencies by default. Prefer local services. A remote test instance isolated per developer or branch is also suitable. If a service genuinely cannot be connected, replace only its adapter in the local test configuration and keep the rest connected. The test then verifies the application's behavior, not its integration with that service.
