# SST basePath repro

This is a minimal reproduction for an `sst.aws.Nextjs` `basePath` asset routing bug.

## Versions

- `sst`: `4.5.11`
- `next`: `16.2.1`
- `@opennextjs/aws`: `3.9.16` via `openNextVersion`

## What it demonstrates

The app sets `basePath` to `/example-base-path`.

After deploy, the page HTML at:

`<site-url>/example-base-path`

references assets like:

`/example-base-path/_next/static/...`

and:

`/example-base-path/favicon.svg`

but those asset requests return `403`, while the same assets at the root paths:

`/_next/static/...`

and:

`/favicon.svg`

return `200`.

## Repro steps

1. `npm install`
2. `npx sst install --print-logs`
3. `npx sst deploy --stage repro`
4. Note the output URL for `Web`
5. Run:

```bash
npm run verify -- https://<your-web-url>
```

## Expected

If `basePath` is `/example-base-path`, asset requests under `/example-base-path/...` should resolve successfully.

## Actual

The HTML references `/example-base-path/_next/...`, but the deployed static assets only resolve at `/_next/...`.

## Local validation

Before deploy, this repro already validates locally:

- `npm install`
- `npx sst install --print-logs`
- `npm run build`
