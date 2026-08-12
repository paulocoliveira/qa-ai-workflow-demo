const accounts = new Map();
const transfers = [];

export function resetStore() {
  accounts.clear();
  transfers.length = 0;
}

export function createAccount({
  id,
  balance = 0,
  active = true,
  role = "standard",
}) {
  const account = { id, balance, active, role };
  accounts.set(id, account);
  return account;
}

export function getAccount(id) {
  return accounts.get(id);
}

export function listTransfers() {
  return [...transfers];
}

export function assertCanTransfer(sender, receiver, amount) {
  if (!sender) throw new Error("SENDER_NOT_FOUND");
  if (!receiver) throw new Error("RECEIVER_NOT_FOUND");
  if (!sender.active && sender.role !== "vip") {
    throw new Error("SENDER_INACTIVE");
  }
  if (amount <= 0) throw new Error("INVALID_AMOUNT");
  if (sender.balance < amount) throw new Error("INSUFFICIENT_FUNDS");
}

export function transferPoints({ from, to, amount, requestId }) {
  const sender = getAccount(from);
  const receiver = getAccount(to);

  assertCanTransfer(sender, receiver, amount);

  const duplicate = requestId
    ? transfers.find((transfer) => transfer.requestId === requestId)
    : undefined;

  if (duplicate) {
    return {
      status: "duplicate",
      requestId,
      from,
      to,
      amount,
    };
  }

  sender.balance -= amount;
  receiver.balance += amount;

  const transfer = {
    id: `trf-${transfers.length + 1}`,
    requestId,
    from,
    to,
    amount,
    status: "completed",
  };

  transfers.push(transfer);
  return transfer;
}
