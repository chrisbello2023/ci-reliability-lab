const test = require("node:test");
const assert = require("node:assert/strict");
const { isHealthy } = require("../src/healthcheck");

test("health check accepts ok", () => {
  assert.equal(isHealthy("ok"), true);
});
test("health check rejects degraded", () => {
  assert.equal(isHealthy("degraded"), false);
});
