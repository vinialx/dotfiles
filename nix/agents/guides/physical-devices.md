# Physical devices

For code that sends commands to doors, readers, controllers or other IoT devices, directly or through a gateway or broker.

## Commands and state

- Tell apart: delivery to the broker, the application acknowledgement from the device, and the physical actuation. An acknowledgement confirms only what the device reports.
- Do not infer physical state from a connection, an acknowledgement, elapsed time or the desired configuration.
- Never repeat a physical actuation automatically after an uncertain result. Use idempotency and read the device history before any retry.
- Commands that act now (open a door) expire in seconds. Synchronization commands wait in order (a queue per device), and a full queue refuses with a reason instead of dropping silently.
- Synchronize by desired versus confirmed state per item; a stale result is ignored by command id.
- Document the behavior on disconnection, timeout, broker failure, backend restart and pending command.
- Use epochs or fencing so an old session cannot update state or confirm commands.

## Identity and credentials

- One credential per device with broker permissions limited to what it needs. A MAC address is not a credential.
- TLS with certificate validation in production; pin the device CA when the device has its own.
- Device passwords are sealed for the component that uses them and never printed or logged.
- Define secure storage, rotation and revocation of device credentials, and what happens to open sessions after revocation.
- Activation codes: expiry, one use, scope, revocation, hash only (`design.md`, one-time credentials).
- Validate identity, tenant and enabled state of the device on every message; isolate topics or queues per device; deny wildcards outside the authorized scope.
- Protect against replay, duplicates, old sessions, reconnection and retained messages.

## Testing

- A fake device or simulator covers the protocol, not the hardware. List what it does not simulate (lockouts, nonce expiry, slow devices, large answers).
- Behavior that depends on the hardware is checked on the real device, with date, model, firmware, steps and results recorded in the project's device test records.
- Never lock a real device in a test (wrong passwords count toward lockouts). Know the lockout threshold.
- Restore the device state you changed (time zones, enrolled people) and say what you restored.
