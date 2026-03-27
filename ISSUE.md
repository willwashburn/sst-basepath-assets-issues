# Bug: `sst.aws.Nextjs` breaks `basePath` asset routing

## Repro

Standalone repro:

- [sst.config.ts](/tmp/sst-basepath-repro/sst.config.ts#L3)
- [next.config.ts](/tmp/sst-basepath-repro/web/next.config.ts#L3)
- [README.md](/tmp/sst-basepath-repro/README.md#L1)

Local validation already passes:

- `npm install`
- `npx sst install --print-logs`
- `npm run build`

Deploy and verify:

1. `npx sst deploy --stage repro`
2. Note the `Web` URL
3. `npm run verify -- https://<deployed-web-url>`

## Expected

With `basePath: "/example-base-path"`, these should resolve:

- `GET /example-base-path/_next/static/...` -> `200`
- `GET /example-base-path/favicon.svg` -> `200`

## Actual

The HTML references base-path-prefixed assets, but only root asset paths work:

- `GET /example-base-path/_next/static/...` -> `403`
- `GET /_next/static/...` -> `200`
- `GET /example-base-path/favicon.svg` -> `403`
- `GET /favicon.svg` -> `200`

This reproduces on a standalone `sst.aws.Nextjs` site with no custom proxy in front of it.

## Root Cause

This looks like an SST CloudFront router bug.

OpenNext `v3.9.16` emits base-path-aware S3 copy metadata:

https://github.com/opennextjs/opennextjs-aws/blob/v3.9.16/packages/open-next/src/build/generateOutput.ts#L198-L208

But SST’s router strips the base path only for matching, then reuses the original request URI when rewriting to S3:

- [router.ts](/tmp/sst-upstream/platform/src/components/aws/router.ts#L2745)
- [router.ts](/tmp/sst-upstream/platform/src/components/aws/router.ts#L2758)
- [router.ts](/tmp/sst-upstream/platform/src/components/aws/router.ts#L2768)

So a request like:

- `/example-base-path/_next/static/chunks/app.css`

matches using:

- `/_next/static/chunks/app.css`

but gets rewritten to S3 as:

- `/_assets/example-base-path/_next/static/chunks/app.css`

instead of:

- `/_assets/_next/static/chunks/app.css`

## Candidate Fix

Use `baselessUri` consistently for site requests routed to S3.

I have a branch with the fix and regression tests:

https://github.com/willwashburn/sst/compare/dev...fix/router-basepath-s3-assets
