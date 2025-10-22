# SDIS - State Machine Replication with Paxos Project

This project was developed as part of the **Distributed Systems (SDIS)** course within the Master’s in Electrical and Computer Engineering at [FEUP](https://sigarra.up.pt/feup/en/UCURR_GERAL.FICHA_UC_VIEW?pv_ocorrencia_id=540610)

The main objective of the course was to introduce students to the design and implementation of distributed software systems, focusing on the challenges of distribution transparency, remote invocation, fault tolerance, and consensus.

For this project, a **State Machine Replication (SMR)** system was implemented using the **Paxos** consensus algorithm, ensuring reliability and consistency across distributed replicas. The work involved designing client-server communication, handling failures, and maintaining agreement between distributed nodes.

Through this project, I gained hands-on experience with distributed coordination, replication mechanisms, and fault-tolerant design—key skills for developing robust and scalable distributed applications. [For a full overview of the project, see the PDF here](https://drive.google.com/file/d/11NF25LFCHQHM-ejAqKsaQQ5VQTKIexkS/view?usp=sharing) or in the pdf folder!

## 🧠 Technologies Used

- **Python 3** – primary language for all agent logic and inter-process communication

- **UDP Sockets (socket library)** – used for message passing between `Proposers`, `Acceptors`, and `Learners`

- **Multiprocessing (via shell scripts)** – concurrent execution of multiple Paxos agents

- **State Machine Design** – each node (Proposer, Acceptor, Learner) transitions between states (`IDLE`, `PROMISE`, `ACCEPTED`, `FINAL`) to simulate distributed consensus

- **Fault Tolerance Simulation** – configurable scenarios including message loss, node failure, and timeout handling

- **Bash Scripting** – for orchestration `(run.sh)` and cleanup (`kill_process.sh`) of all Paxos processes

- **Time-based Event Handling** – socket timeouts (settimeout) and retry logic for failure recovery

- **Logging via Print Statements** – detailed console logs for tracking proposal flow, quorum formation, and decision phases

## 🔁 Algorithm Overview

### **1. Prepare Phase**

**Goal:** Ensure no conflicting proposals are chosen and prepare acceptors for the next proposal.

**Steps:**
1. The proposer generates a unique proposal number `n`, higher than any previously seen number.
2. It sends a `Prepare(n)` message to a **majority of acceptors**.
3. Each acceptor receiving `Prepare(n)` checks if `n` is greater than any proposal number it has seen before:
   - If **yes**:
     - The acceptor promises not to accept proposals numbered less than `n`.
     - It responds with `Promise(n)` containing any previously accepted proposal.
   - If **no**, the message is ignored.

---

### **2. Propose (Accept) Phase**

**Goal:** Propose a value to be accepted by a majority of acceptors.

**Steps:**
1. When the proposer receives a majority of `Promise(n)` messages:
   - If any acceptor has already accepted a proposal, the proposer selects the **highest-numbered accepted value**.
   - Otherwise, it can choose a new value.
2. The proposer sends an `Accept(n, v)` message to the same majority of acceptors.
3. Each acceptor checks its previous promises:
   - If valid, it accepts the proposal and records `(n, v)`.
   - If not (it has since seen a higher `n`), it ignores the message.

---

### **3. Learn Phase**

**Goal:** Inform all nodes that a value has been chosen.

**Steps:**
1. Once a value is accepted by a **majority of acceptors**, it is considered **chosen**.
2. The acceptors send this chosen value to the **learners**.
3. The learners update their state with the chosen value.

---

### ⚙️ System Design Nuances

**Ports and Communication**
- **Proposers**: Must know the ports of all **acceptors** and **learners**.
- **Acceptors**: Must know the ports of all **learners**.
- **Learners**: Must know the ports of other **learners** (for synchronization).
