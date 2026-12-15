import { describe, expect, it } from "vitest";
import { VERSION } from "../src/index.js";

describe("{{ project-name }}", () => {
  it("test_should_expose_package_version", () => {
    expect(VERSION).toBe("0.1.0");
  });
});
