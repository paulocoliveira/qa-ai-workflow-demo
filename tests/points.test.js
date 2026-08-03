import test from "node:test";
import assert from "node:assert/strict";

import {
  resetStore,
  createAccount,
  getAccount,
  transferPoints,
  listTransfers,
} from "../src/points.js";

test.beforeEach(() => {
  resetStore();
});

test("transfers points between active accounts", () => {
  createAccount({ id: "ana", balance: 100 });
  createAccount({ id: "bruno", balance: 10 });

  const result = transferPoints({
    from: "ana",
    to: "bruno",
    amount: 30,
    requestId: "req-1",
  });

  assert.equal(result.status, "completed");
  assert.equal(getAccount("ana").balance, 70);
  assert.equal(getAccount("bruno").balance, 40);
});

test("rejects transfers when sender has insufficient funds", () => {
  createAccount({ id: "ana", balance: 20 });
  createAccount({ id: "bruno", balance: 10 });

  assert.throws(
    () =>
      transferPoints({
        from: "ana",
        to: "bruno",
        amount: 30,
        requestId: "req-2",
      }),
    /INSUFFICIENT_FUNDS/,
  );
});

test("does not process the same request id twice", () => {
  createAccount({ id: "ana", balance: 100 });
  createAccount({ id: "bruno", balance: 10 });

  transferPoints({
    from: "ana",
    to: "bruno",
    amount: 30,
    requestId: "same-req",
  });

  const second = transferPoints({
    from: "ana",
    to: "bruno",
    amount: 30,
    requestId: "same-req",
  });

  assert.equal(second.status, "duplicate");
  assert.equal(getAccount("ana").balance, 70);
  assert.equal(getAccount("bruno").balance, 40);
  assert.equal(listTransfers().length, 1);
});
