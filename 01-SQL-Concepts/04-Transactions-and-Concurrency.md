# Transactions and Concurrency Control

## 1. Introduction to Database Transactions

A database transaction is a sequence of operations performed as a single logical unit of work.

A transaction may include inserting, updating or deleting data from a database.

The main purpose of a transaction is to ensure that database operations are completed correctly and reliably.

**Example:**

Consider transferring ₹5,000 from Account A to Account B.

The transaction involves two operations:

1. Deduct ₹5,000 from Account A.
2. Add ₹5,000 to Account B.

Both operations must be completed successfully. If one operation fails, the transaction should be rolled back to prevent an incorrect balance.

## 2. ACID Properties of Transactions

ACID properties ensure that database transactions are processed reliably.

### 2.1 Atomicity

Atomicity means that a transaction is treated as a single unit. Either all operations are completed or none of them are applied.

Example: In a bank transfer, money should not be deducted from one account without being credited to the other.

### 2.2 Consistency

Consistency ensures that a transaction moves the database from one valid state to another while maintaining defined rules and constraints.

Example: A bank account should not violate its defined balance constraints after a transaction.

### 2.3 Isolation

Isolation ensures that concurrent transactions do not interfere with each other in a way that produces incorrect results.

Example: Two users accessing the same bank account should not cause an incorrect balance due to overlapping operations.

### 2.4 Durability

Durability ensures that committed transaction changes remain saved even if the system experiences a failure.

Example: Once a bank transfer is successfully committed, its changes should remain stored.

## 3. Transaction States

A transaction passes through different states during execution.

- **Active:** The transaction is currently executing.
- **Partially Committed:** The final operation has been executed, but the transaction has not yet completed its commit process.
- **Committed:** The transaction has completed successfully, and its changes are permanently saved.
- **Failed:** The transaction cannot continue because of an error or failure.
- **Aborted:** The transaction has been rolled back, and its changes have been undone.
- **Terminated:** The transaction has finished and leaves the transaction processing system.

## 4. Transaction Operations

Common transaction operations include:

- `BEGIN`: Starts a transaction.
- `READ`: Reads data from the database.
- `WRITE`: Updates data in the database.
- `COMMIT`: Saves the transaction changes.
- `ROLLBACK`: Cancels uncommitted changes.

Example:

```sql
START TRANSACTION;

UPDATE Accounts
SET Balance = Balance - 5000
WHERE Account_ID = 101;

UPDATE Accounts
SET Balance = Balance + 5000
WHERE Account_ID = 102;

COMMIT;
```

If an error occurs before the transaction is committed, `ROLLBACK` can be used to undo the uncommitted changes.

## 5. Concurrency Control

Concurrency control is the process of managing multiple transactions that execute at the same time in a database.

It ensures that simultaneous transactions do not create incorrect or inconsistent results.

**Example:**

Two users try to book the last available seat on a flight at the same time. Without proper concurrency control, both users might receive confirmation for the same seat.

Concurrency control helps prevent such situations.

## 6. Problems in Concurrent Transactions

When multiple transactions access the same data simultaneously, different problems can occur.

### 6.1 Lost Update Problem

A lost update occurs when one transaction overwrites changes made by another transaction.

Example: Two users read the same account balance. Both make changes, but the second update overwrites the first update.

### 6.2 Dirty Read

A dirty read occurs when one transaction reads data that has been modified by another transaction but has not yet been committed.

If the second transaction rolls back, the first transaction has used invalid data.

### 6.3 Non-Repeatable Read

A non-repeatable read occurs when a transaction reads the same record twice and gets different values because another transaction modified and committed that record between the two reads.

### 6.4 Phantom Read

A phantom read occurs when a transaction executes the same query twice and gets a different set of rows because another transaction inserted or deleted records that satisfy the query condition.

## 7. Serial and Concurrent Schedules

A schedule represents the order in which operations from multiple transactions are executed.

### 7.1 Serial Schedule

A serial schedule executes one transaction completely before starting another transaction.

Example:

- Transaction T1 completes all its operations.
- Transaction T2 starts after T1 finishes.

Serial schedules avoid interference between transactions but may reduce system performance.

### 7.2 Concurrent Schedule

A concurrent schedule allows operations from multiple transactions to be interleaved.

It improves resource utilisation and system performance but requires proper concurrency control.

## 8. Serialisability

Serialisability is a correctness concept used to determine whether a concurrent schedule produces the same result as some serial execution of the same transactions.

A serialisable schedule helps maintain database consistency while allowing concurrent execution.

### Conflict Serialisability

Conflict serialisability checks whether a schedule can be transformed into a serial schedule by swapping non-conflicting operations.

Two operations conflict when:

- They belong to different transactions.
- They access the same data item.
- At least one operation is a write operation.

A precedence graph can be used to test conflict serialisability.

If the graph contains no cycle, the schedule is conflict serialisable.

## 9. Lock-Based Concurrency Control

Locking is a technique used to control access to database records during transaction execution.

A transaction must obtain the required lock before accessing a data item.

### 9.1 Shared Lock (S Lock)

A Shared Lock allows multiple transactions to read the same data item at the same time.

However, other transactions cannot modify that item while the shared locks are held.

### 9.2 Exclusive Lock (X Lock)

An Exclusive Lock allows a transaction to read and write a data item.

Other transactions cannot hold a conflicting shared or exclusive lock on that item.

## 10. Two-Phase Locking (2PL)

Two-Phase Locking is a concurrency control protocol that helps ensure conflict serialisability.

It has two phases:

**1. Growing Phase**

- A transaction can acquire new locks.
- It cannot release any locks.

**2. Shrinking Phase**

- A transaction can release existing locks.
- It cannot acquire new locks.

Once a transaction releases its first lock, it enters the shrinking phase.

## 11. Deadlocks

A deadlock occurs when two or more transactions wait indefinitely for resources locked by each other.

**Example:**

- Transaction T1 holds a lock on Resource A and waits for Resource B.
- Transaction T2 holds a lock on Resource B and waits for Resource A.

Neither transaction can continue because both are waiting for the other to release its lock.

### Deadlock Handling Techniques

- **Deadlock Prevention:** Uses rules to prevent deadlock conditions from occurring.
- **Deadlock Avoidance:** Checks whether granting a resource request can lead to an unsafe state.
- **Deadlock Detection:** Identifies deadlocks after they occur.
- **Deadlock Recovery:** Resolves deadlocks by aborting or rolling back selected transactions.

## 12. Timestamp-Based Concurrency Control

Timestamp-based concurrency control assigns a unique timestamp to each transaction.

The timestamp determines the order in which conflicting operations should be processed.

The database system uses these timestamps to decide whether an operation is allowed or must be rejected.

This method helps maintain a serial execution order without relying on traditional locking.

## 13. Database Recovery

Database recovery is the process of restoring a database to a correct and consistent state after a failure.

Failures may occur due to power loss, system crashes, hardware problems or transaction errors.

### Recovery Techniques

**1. Log-Based Recovery**

The database maintains a log of transaction operations. The log helps identify which changes need to be redone or undone after a failure.

**2. Checkpointing**

A checkpoint records a known recovery position in the database system. It helps reduce the amount of log information that must be processed during recovery.

**3. Undo Operation**

Undo reverses changes made by incomplete or aborted transactions.

**4. Redo Operation**

Redo reapplies changes made by committed transactions when necessary during recovery.

## 14. Distributed Transaction Processing

A distributed transaction involves operations performed across multiple databases or systems connected through a network.

All participating systems must coordinate to ensure that the transaction is completed consistently.

### Two-Phase Commit Protocol (2PC)

Two-Phase Commit is a protocol used to coordinate transactions across distributed database systems.

It consists of two phases:

**Phase 1: Prepare Phase**

The coordinator asks all participating systems whether they are ready to commit the transaction.

Each participant responds with a vote indicating whether it can commit or must abort.

**Phase 2: Commit or Abort Phase**

- If all participants vote to commit, the coordinator instructs them to commit.
- If any participant votes to abort, the coordinator instructs them to abort.

This protocol helps maintain atomicity across distributed systems, although failures can cause participants to wait for the coordinator.

## 15. Importance of Transactions and Concurrency Control

Transaction management and concurrency control are essential in systems where multiple users access data simultaneously.

Common applications include:

- Banking systems for secure money transfers.
- E-commerce platforms for order and payment processing.
- Railway and airline reservation systems.
- Online payment gateways.
- Inventory management systems.
- Healthcare systems for maintaining reliable patient records.

These mechanisms help prevent incorrect updates, maintain consistency and support reliable database operations.

## 16. Key Takeaways

- A transaction is a logical unit of database work.
- ACID properties ensure reliable transaction processing.
- Transaction states describe the progress of a transaction.
- Concurrency control manages simultaneous database operations.
- Lost updates, dirty reads and other anomalies can affect data accuracy.
- Serialisability helps ensure correct concurrent execution.
- Locks and Two-Phase Locking control access to shared data.
- Deadlocks occur when transactions wait indefinitely for each other.
- Timestamp-based methods provide another approach to concurrency control.
- Recovery techniques restore databases after failures.
- Two-Phase Commit coordinates transactions across distributed systems.

