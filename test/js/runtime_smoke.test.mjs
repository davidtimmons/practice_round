import assert from "node:assert/strict";
import { describe, it } from "node:test";

describe("Node.js runtime", () => {
  it("exposes its version in process.versions.node", () => {
    assert.equal(typeof process.versions.node, "string");
    assert.match(process.versions.node, /^\d+\.\d+\.\d+/);
  });

  it("runs deterministic JavaScript computations", () => {
    const sumOfSquares = (values) =>
      values.reduce((total, value) => total + value * value, 0);

    const input = [1, 2, 3, 4, 5];

    assert.equal(sumOfSquares(input), 55);
    assert.equal(sumOfSquares(input), sumOfSquares([...input]));
  });
});
