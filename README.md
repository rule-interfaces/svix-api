# svix-api

Use this package when a program manages its webhooks through Svix: applications, endpoints, event types, messages and attempts, streams and ingest.

Class: composition.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

The API description `Tests/Fixtures/openapi.json` keeps its vendor's licence, MIT (`Tests/Fixtures/openapi.LICENSE`, with `Tests/Fixtures/NOTICE.md`). Our AGPL and commercial licence cover only what we add.

This package is independent of Svix: Svix neither makes nor endorses it.

## Install

- `.package(url: "https://github.com/rule-interfaces/svix-api", branch: "main")`
- `.product(name: "Svix", package: "svix-api")`
- `.product(name: "Svix HTTP Client", package: "svix-api")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Svix Test Support", package: "svix-api")`

## Products

- `Svix` (library)
- `Svix HTTP Client` (library)
- `Svix Test Support` (library)

## Traits

- `HTTPClient`
- `Generator`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Operations

`Svix.API` holds the 270 operations of the description of Svix's API from which Svix's own SDKs are generated, [codegen/lib-openapi.json](https://github.com/svix/svix-webhooks/blob/3e76618dccd36293d3fdee1c4bfb5fca038ea3ec/codegen/lib-openapi.json) at commit 3e76618, version 1.960.0. It is pinned as published at `Tests/Fixtures/openapi.json`, and the `Generated` folders of `Sources/Svix`, `Sources/Svix Types` and `Sources/Svix Contracts 1` and `2` are written from it: `swift run --traits Generator "Svix Generator" generate`.

A call is named by its path without `api/v1`. `Svix.client(token:over:)` sends to the region that the token ends with.

## Left out

- The check of a received webhook's signature: it is not part of the API that the description gives.

## Notice

`Tests/Fixtures/openapi.json` is Svix's, under the MIT licence in `Tests/Fixtures/openapi.LICENSE`.
