# Playwright TypeScript Cucumber Framework

A BDD test automation framework using Playwright, TypeScript, and Cucumber.

## Prerequisites

- Node.js (v16 or higher)
- npm or yarn

## Installation

```bash
npm install
```

## Project Structure

```
src/
├── features/     # Cucumber feature files
├── steps/        # Step definitions
├── pages/        # Page Object Models
└── support/      # Hooks and world configuration
```

## Running Tests

```bash
# Run all tests
npm test

# Run tests in headed mode
npm run test:headed

# Run tests by tag
npm run test:tag @tagname

# Generate report
npm run report
```

## Configuration

- `cucumber.js` - Cucumber configuration
- `tsconfig.json` - TypeScript configuration

## Reports

Test reports are generated in the `reports/` directory after test execution.

## Screenshots

Test screenshots are saved in the `screenshots/` directory.