export default function Page() {
  return (
    <main className="page-shell">
      <div className="card">
        <p className="eyebrow">SST basePath repro</p>
        <h1>Next.js page under /example-base-path</h1>
        <p>
          This page imports global CSS and a favicon so the deployed HTML emits
          both <code>/example-base-path/_next/static/...</code> and{" "}
          <code>/example-base-path/favicon.svg</code>.
        </p>
      </div>
    </main>
  );
}
