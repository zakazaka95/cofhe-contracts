import { expect } from "chai";
import hre from "hardhat";

const { ethers } = hre;

const REVERTING_BINDINGS = [
  "getBool",
  "getUint8",
  "getUint16",
  "getUint32",
  "getUint64",
  "getUint128",
  "getAddress",
  "getRaw",
] as const;

const SAFE_BINDINGS = [
  "getBoolSafe",
  "getUint8Safe",
  "getUint16Safe",
  "getUint32Safe",
  "getUint64Safe",
  "getUint128Safe",
  "getAddressSafe",
  "getRawSafe",
] as const;

describe("FHE decrypt-result zero-handle guards", function () {
  before(async function () {
    const factory = await ethers.getContractFactory("FHEDecryptResultTest");
    this.testContract = await factory.deploy();
    await this.testContract.waitForDeployment();
  });

  for (const binding of REVERTING_BINDINGS) {
    it(`${binding} rejects an uninitialized handle before querying TaskManager`, async function () {
      await expect(this.testContract.getFunction(binding).staticCall(ethers.ZeroHash)).to.be.revertedWith(
        "FHE: getDecryptResult called with uninitialized handle"
      );
    });
  }

  for (const binding of SAFE_BINDINGS) {
    it(`${binding} returns an empty, non-decrypted result for an uninitialized handle`, async function () {
      const [result, decrypted] = await this.testContract.getFunction(binding).staticCall(ethers.ZeroHash);

      if (binding === "getAddressSafe") {
        expect(result).to.equal(ethers.ZeroAddress);
      } else if (binding === "getBoolSafe") {
        expect(result).to.equal(false);
      } else {
        expect(result).to.equal(0n);
      }
      expect(decrypted).to.equal(false);
    });
  }
});
