/// <reference path="./.sst/platform/config.d.ts" />

export default $config({
  app(input) {
    return {
      name: "sst-basepath-repro",
      home: "aws",
      removal: input?.stage === "production" ? "retain" : "remove",
    };
  },
  async run() {
    const web = new sst.aws.Nextjs("Web", {
      path: "web",
      openNextVersion: "3.9.16",
    });

    return {
      url: web.url,
    };
  },
});
