---
description: Quick start guide for AI assistants working on this codebase
globs:
alwaysApply: true
---

# Development Guide

This is a .NET solution with Azure backend components, Dataverse backend and frontend components.

## Working with this Codebase

This project uses specialized **slash commands** and **AI agents** to streamline development:

- Agents will automatically handle area-specific tasks following project standards
- All specialized tooling enforces consistent patterns and best practices

## Build & Test

Always validate changes before completing work:

```bash
# Build the solution
dotnet build templatecompanyname.slnx --configuration Release

# Run tests
dotnet test templatecompanyname.slnx --configuration Release
```

## Development Workflow

1. Understand the requirement
2. Use appropriate slash commands or let agents handle specialized tasks
3. Build and test to ensure quality
4. Follow established patterns in the codebase

**Quality standards are enforced** - ensure your changes build successfully and pass all tests.

## Project Structure

- [.config](.config): Local .NET tool manifest.
- [.pipelines](.pipelines): Azure DevOps pipeline definitions.
- [src](src): Application code.
  - [Azure](src/Azure): Azure-side Dataverse integration and asynchronous business logic.
    - [DataverseService](src/Azure/DataverseService): Services for accessing Dataverse from Azure. Optional Azure Function Apps and APIs can use this project.
  - [Dataverse](src/Dataverse): Plugins, console jobs, and web resources.
    - [Plugins](src/Dataverse/Plugins): Plugin and Custom API code. The .NET Framework 4.8 build is deployed to Dataverse; the .NET 10 build is used by tests.
    - [ConsoleJobs](src/Dataverse/ConsoleJobs): Standalone jobs that connect to Dataverse.
    - [WebResources](src/Dataverse/WebResources): Form-event scripts and self-contained HTML pages (`src/html/`).
  - [Shared](src/Shared): Libraries used by both Azure and Dataverse projects.
    - [SharedDomain](src/Shared/SharedDomain): Shared domain types and utilities, including `XrmDeltaMapper`. Keep code used by only one application in that application.
    - [SharedContext](src/Shared/SharedContext): Dataverse data-access helpers and generated proxy types. Regenerate files under `Generated/` rather than editing them by hand.
- [test/Tests](test/Tests): XrmMockup test infrastructure and tests for Azure and Dataverse code.
- [Infrastructure](Infrastructure): Azure infrastructure-as-code (Bicep).
