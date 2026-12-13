const test = require("node:test");
const assert = require("node:assert/strict");
const { isHealthy } = require("../../src/healthcheck");

test("integration fixture exposes health-check contract", () => {
  assert.equal(isHealthy("ok"), true);
});
