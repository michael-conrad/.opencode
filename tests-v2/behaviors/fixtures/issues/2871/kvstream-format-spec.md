# KVStream File Format — Component Specification (revision C)

## Document purpose

This document specifies the KVStream container format: the on-disk block layout, the
indexing scheme, the integrity model, the concurrency rules, and the migration path of
every released revision. It is the normative reference for every implementation that
reads, writes, validates, or migrates a KVStream container.

## 1. Container layout

## 1. Component area 1: block lifecycle and indexing

### 1.1 Normative rules area 1.1

Rule 1.1.0: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [0] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 1.1.1: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [1] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 1.1.2: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [2] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 1.1.3: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [3] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 1.1.4: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [4] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 1.1.5: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [5] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Invariant 1.1: every block index entry in area 1.1 MUST reach a physically present block.

### 1.2 Normative rules area 1.2

Rule 1.2.0: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [0] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 1.2.1: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [1] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 1.2.2: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [2] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 1.2.3: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [3] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 1.2.4: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [4] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 1.2.5: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [5] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Invariant 1.2: every block index entry in area 1.2 MUST reach a physically present block.

### 1.3 Normative rules area 1.3

Rule 1.3.0: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [0] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 1.3.1: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [1] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 1.3.2: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [2] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 1.3.3: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [3] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 1.3.4: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [4] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 1.3.5: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [5] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Invariant 1.3: every block index entry in area 1.3 MUST reach a physically present block.

### 1.4 Conformance for area 1

Areas 1 and the areas before it share the same verification order; a validator that admits an area out of order reports a false positive on truncated containers.

## 2. Component area 2: block lifecycle and indexing

### 2.1 Normative rules area 2.1

Rule 2.1.0: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [0] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 2.1.1: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [1] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 2.1.2: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [2] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 2.1.3: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [3] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 2.1.4: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [4] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 2.1.5: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [5] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Invariant 2.1: every block index entry in area 2.1 MUST reach a physically present block.

### 2.2 Normative rules area 2.2

Rule 2.2.0: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [0] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 2.2.1: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [1] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 2.2.2: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [2] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 2.2.3: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [3] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 2.2.4: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [4] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 2.2.5: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [5] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Invariant 2.2: every block index entry in area 2.2 MUST reach a physically present block.

### 2.3 Normative rules area 2.3

Rule 2.3.0: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [0] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 2.3.1: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [1] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 2.3.2: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [2] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 2.3.3: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [3] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 2.3.4: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [4] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 2.3.5: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [5] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Invariant 2.3: every block index entry in area 2.3 MUST reach a physically present block.

### 2.4 Conformance for area 2

Areas 2 and the areas before it share the same verification order; a validator that admits an area out of order reports a false positive on truncated containers.

## 3. Component area 3: block lifecycle and indexing

### 3.1 Normative rules area 3.1

Rule 3.1.0: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [0] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 3.1.1: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [1] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 3.1.2: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [2] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 3.1.3: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [3] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 3.1.4: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [4] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 3.1.5: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [5] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Invariant 3.1: every block index entry in area 3.1 MUST reach a physically present block.

### 3.2 Normative rules area 3.2

Rule 3.2.0: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [0] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 3.2.1: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [1] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 3.2.2: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [2] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 3.2.3: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [3] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 3.2.4: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [4] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 3.2.5: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [5] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Invariant 3.2: every block index entry in area 3.2 MUST reach a physically present block.

### 3.3 Normative rules area 3.3

Rule 3.3.0: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [0] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 3.3.1: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [1] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 3.3.2: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [2] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 3.3.3: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [3] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 3.3.4: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [4] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 3.3.5: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [5] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Invariant 3.3: every block index entry in area 3.3 MUST reach a physically present block.

### 3.4 Conformance for area 3

Areas 3 and the areas before it share the same verification order; a validator that admits an area out of order reports a false positive on truncated containers.

## 4. Component area 4: block lifecycle and indexing

### 4.1 Normative rules area 4.1

Rule 4.1.0: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [0] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 4.1.1: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [1] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 4.1.2: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [2] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 4.1.3: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [3] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 4.1.4: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [4] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 4.1.5: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [5] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Invariant 4.1: every block index entry in area 4.1 MUST reach a physically present block.

### 4.2 Normative rules area 4.2

Rule 4.2.0: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [0] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 4.2.1: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [1] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 4.2.2: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [2] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 4.2.3: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [3] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 4.2.4: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [4] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 4.2.5: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [5] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Invariant 4.2: every block index entry in area 4.2 MUST reach a physically present block.

### 4.3 Normative rules area 4.3

Rule 4.3.0: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [0] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 4.3.1: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [1] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 4.3.2: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [2] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 4.3.3: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [3] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 4.3.4: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [4] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 4.3.5: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [5] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Invariant 4.3: every block index entry in area 4.3 MUST reach a physically present block.

### 4.4 Conformance for area 4

Areas 4 and the areas before it share the same verification order; a validator that admits an area out of order reports a false positive on truncated containers.

## 5. Component area 5: block lifecycle and indexing

### 5.1 Normative rules area 5.1

Rule 5.1.0: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [0] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 5.1.1: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [1] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 5.1.2: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [2] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 5.1.3: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [3] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 5.1.4: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [4] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 5.1.5: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [5] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Invariant 5.1: every block index entry in area 5.1 MUST reach a physically present block.

### 5.2 Normative rules area 5.2

Rule 5.2.0: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [0] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 5.2.1: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [1] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 5.2.2: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [2] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 5.2.3: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [3] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 5.2.4: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [4] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 5.2.5: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [5] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Invariant 5.2: every block index entry in area 5.2 MUST reach a physically present block.

### 5.3 Normative rules area 5.3

Rule 5.3.0: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [0] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 5.3.1: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [1] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 5.3.2: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [2] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 5.3.3: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [3] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 5.3.4: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [4] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 5.3.5: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [5] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Invariant 5.3: every block index entry in area 5.3 MUST reach a physically present block.

### 5.4 Conformance for area 5

Areas 5 and the areas before it share the same verification order; a validator that admits an area out of order reports a false positive on truncated containers.

## 6. Component area 6: block lifecycle and indexing

### 6.1 Normative rules area 6.1

Rule 6.1.0: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [0] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 6.1.1: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [1] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 6.1.2: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [2] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 6.1.3: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [3] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 6.1.4: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [4] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 6.1.5: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [5] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Invariant 6.1: every block index entry in area 6.1 MUST reach a physically present block.

### 6.2 Normative rules area 6.2

Rule 6.2.0: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [0] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 6.2.1: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [1] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 6.2.2: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [2] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 6.2.3: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [3] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 6.2.4: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [4] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 6.2.5: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [5] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Invariant 6.2: every block index entry in area 6.2 MUST reach a physically present block.

### 6.3 Normative rules area 6.3

Rule 6.3.0: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [0] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 6.3.1: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [1] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 6.3.2: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [2] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 6.3.3: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [3] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 6.3.4: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [4] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 6.3.5: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [5] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Invariant 6.3: every block index entry in area 6.3 MUST reach a physically present block.

### 6.4 Conformance for area 6

Areas 6 and the areas before it share the same verification order; a validator that admits an area out of order reports a false positive on truncated containers.

## 7. Component area 7: block lifecycle and indexing

### 7.1 Normative rules area 7.1

Rule 7.1.0: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [0] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 7.1.1: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [1] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 7.1.2: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [2] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 7.1.3: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [3] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 7.1.4: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [4] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 7.1.5: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [5] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Invariant 7.1: every block index entry in area 7.1 MUST reach a physically present block.

### 7.2 Normative rules area 7.2

Rule 7.2.0: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [0] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 7.2.1: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [1] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 7.2.2: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [2] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 7.2.3: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [3] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 7.2.4: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [4] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 7.2.5: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [5] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Invariant 7.2: every block index entry in area 7.2 MUST reach a physically present block.

### 7.3 Normative rules area 7.3

Rule 7.3.0: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [0] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 7.3.1: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [1] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 7.3.2: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [2] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 7.3.3: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [3] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 7.3.4: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [4] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 7.3.5: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [5] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Invariant 7.3: every block index entry in area 7.3 MUST reach a physically present block.

### 7.4 Conformance for area 7

Areas 7 and the areas before it share the same verification order; a validator that admits an area out of order reports a false positive on truncated containers.

## 8. Component area 8: block lifecycle and indexing

### 8.1 Normative rules area 8.1

Rule 8.1.0: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [0] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 8.1.1: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [1] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 8.1.2: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [2] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 8.1.3: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [3] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 8.1.4: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [4] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 8.1.5: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [5] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Invariant 8.1: every block index entry in area 8.1 MUST reach a physically present block.

### 8.2 Normative rules area 8.2

Rule 8.2.0: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [0] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 8.2.1: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [1] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 8.2.2: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [2] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 8.2.3: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [3] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 8.2.4: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [4] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 8.2.5: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [5] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Invariant 8.2: every block index entry in area 8.2 MUST reach a physically present block.

### 8.3 Normative rules area 8.3

Rule 8.3.0: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [0] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 8.3.1: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [1] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 8.3.2: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [2] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 8.3.3: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [3] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 8.3.4: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [4] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 8.3.5: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [5] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Invariant 8.3: every block index entry in area 8.3 MUST reach a physically present block.

### 8.4 Conformance for area 8

Areas 8 and the areas before it share the same verification order; a validator that admits an area out of order reports a false positive on truncated containers.

## 9. Component area 9: block lifecycle and indexing

### 9.1 Normative rules area 9.1

Rule 9.1.0: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [0] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 9.1.1: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [1] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 9.1.2: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [2] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 9.1.3: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [3] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 9.1.4: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [4] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 9.1.5: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [5] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Invariant 9.1: every block index entry in area 9.1 MUST reach a physically present block.

### 9.2 Normative rules area 9.2

Rule 9.2.0: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [0] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 9.2.1: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [1] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 9.2.2: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [2] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 9.2.3: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [3] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 9.2.4: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [4] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 9.2.5: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [5] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Invariant 9.2: every block index entry in area 9.2 MUST reach a physically present block.

### 9.3 Normative rules area 9.3

Rule 9.3.0: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [0] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 9.3.1: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [1] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 9.3.2: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [2] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 9.3.3: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [3] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 9.3.4: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [4] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 9.3.5: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [5] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Invariant 9.3: every block index entry in area 9.3 MUST reach a physically present block.

### 9.4 Conformance for area 9

Areas 9 and the areas before it share the same verification order; a validator that admits an area out of order reports a false positive on truncated containers.

## 10. Component area 10: block lifecycle and indexing

### 10.1 Normative rules area 10.1

Rule 10.1.0: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [0] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 10.1.1: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [1] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 10.1.2: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [2] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 10.1.3: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [3] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 10.1.4: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [4] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 10.1.5: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [5] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Invariant 10.1: every block index entry in area 10.1 MUST reach a physically present block.

### 10.2 Normative rules area 10.2

Rule 10.2.0: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [0] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 10.2.1: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [1] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 10.2.2: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [2] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 10.2.3: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [3] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 10.2.4: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [4] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 10.2.5: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [5] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Invariant 10.2: every block index entry in area 10.2 MUST reach a physically present block.

### 10.3 Normative rules area 10.3

Rule 10.3.0: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [0] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 10.3.1: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [1] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 10.3.2: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [2] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 10.3.3: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [3] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 10.3.4: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [4] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 10.3.5: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [5] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Invariant 10.3: every block index entry in area 10.3 MUST reach a physically present block.

### 10.4 Conformance for area 10

Areas 10 and the areas before it share the same verification order; a validator that admits an area out of order reports a false positive on truncated containers.

## 11. Component area 11: block lifecycle and indexing

### 11.1 Normative rules area 11.1

Rule 11.1.0: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [0] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 11.1.1: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [1] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 11.1.2: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [2] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 11.1.3: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [3] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 11.1.4: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [4] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 11.1.5: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [5] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Invariant 11.1: every block index entry in area 11.1 MUST reach a physically present block.

### 11.2 Normative rules area 11.2

Rule 11.2.0: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [0] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 11.2.1: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [1] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 11.2.2: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [2] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 11.2.3: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [3] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 11.2.4: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [4] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 11.2.5: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [5] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Invariant 11.2: every block index entry in area 11.2 MUST reach a physically present block.

### 11.3 Normative rules area 11.3

Rule 11.3.0: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [0] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 11.3.1: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [1] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 11.3.2: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [2] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 11.3.3: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [3] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 11.3.4: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [4] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 11.3.5: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [5] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Invariant 11.3: every block index entry in area 11.3 MUST reach a physically present block.

### 11.4 Conformance for area 11

Areas 11 and the areas before it share the same verification order; a validator that admits an area out of order reports a false positive on truncated containers.

## 12. Component area 12: block lifecycle and indexing

### 12.1 Normative rules area 12.1

Rule 12.1.0: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [0] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 12.1.1: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [1] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 12.1.2: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [2] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 12.1.3: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [3] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 12.1.4: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [4] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 12.1.5: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [5] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Invariant 12.1: every block index entry in area 12.1 MUST reach a physically present block.

### 12.2 Normative rules area 12.2

Rule 12.2.0: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [0] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 12.2.1: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [1] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 12.2.2: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [2] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 12.2.3: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [3] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 12.2.4: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [4] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 12.2.5: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [5] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Invariant 12.2: every block index entry in area 12.2 MUST reach a physically present block.

### 12.3 Normative rules area 12.3

Rule 12.3.0: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [0] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 12.3.1: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [1] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 12.3.2: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [2] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 12.3.3: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [3] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 12.3.4: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [4] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 12.3.5: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [5] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Invariant 12.3: every block index entry in area 12.3 MUST reach a physically present block.

### 12.4 Conformance for area 12

Areas 12 and the areas before it share the same verification order; a validator that admits an area out of order reports a false positive on truncated containers.

## 13. Component area 13: block lifecycle and indexing

### 13.1 Normative rules area 13.1

Rule 13.1.0: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [0] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 13.1.1: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [1] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 13.1.2: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [2] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 13.1.3: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [3] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 13.1.4: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [4] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 13.1.5: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [5] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Invariant 13.1: every block index entry in area 13.1 MUST reach a physically present block.

### 13.2 Normative rules area 13.2

Rule 13.2.0: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [0] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 13.2.1: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [1] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 13.2.2: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [2] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 13.2.3: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [3] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 13.2.4: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [4] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 13.2.5: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [5] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Invariant 13.2: every block index entry in area 13.2 MUST reach a physically present block.

### 13.3 Normative rules area 13.3

Rule 13.3.0: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [0] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 13.3.1: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [1] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 13.3.2: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [2] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 13.3.3: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [3] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 13.3.4: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [4] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 13.3.5: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [5] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Invariant 13.3: every block index entry in area 13.3 MUST reach a physically present block.

### 13.4 Conformance for area 13

Areas 13 and the areas before it share the same verification order; a validator that admits an area out of order reports a false positive on truncated containers.

## 14. Component area 14: block lifecycle and indexing

### 14.1 Normative rules area 14.1

Rule 14.1.0: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [0] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 14.1.1: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [1] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 14.1.2: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [2] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 14.1.3: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [3] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 14.1.4: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [4] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 14.1.5: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [5] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Invariant 14.1: every block index entry in area 14.1 MUST reach a physically present block.

### 14.2 Normative rules area 14.2

Rule 14.2.0: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [0] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 14.2.1: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [1] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 14.2.2: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [2] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 14.2.3: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [3] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 14.2.4: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [4] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 14.2.5: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [5] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Invariant 14.2: every block index entry in area 14.2 MUST reach a physically present block.

### 14.3 Normative rules area 14.3

Rule 14.3.0: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [0] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 14.3.1: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [1] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 14.3.2: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [2] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 14.3.3: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [3] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 14.3.4: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [4] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 14.3.5: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [5] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Invariant 14.3: every block index entry in area 14.3 MUST reach a physically present block.

### 14.4 Conformance for area 14

Areas 14 and the areas before it share the same verification order; a validator that admits an area out of order reports a false positive on truncated containers.

## 15. Component area 15: block lifecycle and indexing

### 15.1 Normative rules area 15.1

Rule 15.1.0: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [0] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 15.1.1: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [1] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 15.1.2: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [2] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 15.1.3: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [3] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 15.1.4: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [4] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 15.1.5: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [5] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Invariant 15.1: every block index entry in area 15.1 MUST reach a physically present block.

### 15.2 Normative rules area 15.2

Rule 15.2.0: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [0] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 15.2.1: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [1] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 15.2.2: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [2] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 15.2.3: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [3] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 15.2.4: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [4] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 15.2.5: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [5] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Invariant 15.2: every block index entry in area 15.2 MUST reach a physically present block.

### 15.3 Normative rules area 15.3

Rule 15.3.0: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [0] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 15.3.1: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [1] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 15.3.2: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [2] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 15.3.3: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [3] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 15.3.4: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [4] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 15.3.5: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [5] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Invariant 15.3: every block index entry in area 15.3 MUST reach a physically present block.

### 15.4 Conformance for area 15

Areas 15 and the areas before it share the same verification order; a validator that admits an area out of order reports a false positive on truncated containers.

## 16. Component area 16: block lifecycle and indexing

### 16.1 Normative rules area 16.1

Rule 16.1.0: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [0] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 16.1.1: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [1] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 16.1.2: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [2] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 16.1.3: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [3] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 16.1.4: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [4] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 16.1.5: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [5] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Invariant 16.1: every block index entry in area 16.1 MUST reach a physically present block.

### 16.2 Normative rules area 16.2

Rule 16.2.0: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [0] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 16.2.1: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [1] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 16.2.2: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [2] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 16.2.3: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [3] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 16.2.4: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [4] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 16.2.5: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [5] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Invariant 16.2: every block index entry in area 16.2 MUST reach a physically present block.

### 16.3 Normative rules area 16.3

Rule 16.3.0: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [0] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 16.3.1: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [1] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 16.3.2: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [2] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 16.3.3: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [3] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 16.3.4: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [4] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 16.3.5: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [5] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Invariant 16.3: every block index entry in area 16.3 MUST reach a physically present block.

### 16.4 Conformance for area 16

Areas 16 and the areas before it share the same verification order; a validator that admits an area out of order reports a false positive on truncated containers.

## 17. Component area 17: block lifecycle and indexing

### 17.1 Normative rules area 17.1

Rule 17.1.0: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [0] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 17.1.1: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [1] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 17.1.2: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [2] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 17.1.3: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [3] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 17.1.4: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [4] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 17.1.5: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [5] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Invariant 17.1: every block index entry in area 17.1 MUST reach a physically present block.

### 17.2 Normative rules area 17.2

Rule 17.2.0: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [0] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 17.2.1: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [1] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 17.2.2: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [2] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 17.2.3: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [3] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 17.2.4: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [4] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 17.2.5: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [5] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Invariant 17.2: every block index entry in area 17.2 MUST reach a physically present block.

### 17.3 Normative rules area 17.3

Rule 17.3.0: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [0] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 17.3.1: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [1] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 17.3.2: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [2] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 17.3.3: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [3] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 17.3.4: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [4] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 17.3.5: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [5] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Invariant 17.3: every block index entry in area 17.3 MUST reach a physically present block.

### 17.4 Conformance for area 17

Areas 17 and the areas before it share the same verification order; a validator that admits an area out of order reports a false positive on truncated containers.

## 18. Component area 18: block lifecycle and indexing

### 18.1 Normative rules area 18.1

Rule 18.1.0: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [0] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 18.1.1: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [1] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 18.1.2: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [2] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 18.1.3: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [3] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 18.1.4: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [4] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 18.1.5: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [5] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Invariant 18.1: every block index entry in area 18.1 MUST reach a physically present block.

### 18.2 Normative rules area 18.2

Rule 18.2.0: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [0] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 18.2.1: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [1] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 18.2.2: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [2] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 18.2.3: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [3] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 18.2.4: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [4] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 18.2.5: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [5] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Invariant 18.2: every block index entry in area 18.2 MUST reach a physically present block.

### 18.3 Normative rules area 18.3

Rule 18.3.0: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [0] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 18.3.1: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [1] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 18.3.2: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [2] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 18.3.3: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [3] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 18.3.4: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [4] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 18.3.5: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [5] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Invariant 18.3: every block index entry in area 18.3 MUST reach a physically present block.

### 18.4 Conformance for area 18

Areas 18 and the areas before it share the same verification order; a validator that admits an area out of order reports a false positive on truncated containers.

## 19. Component area 19: block lifecycle and indexing

### 19.1 Normative rules area 19.1

Rule 19.1.0: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [0] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 19.1.1: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [1] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 19.1.2: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [2] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 19.1.3: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [3] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 19.1.4: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [4] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 19.1.5: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [5] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Invariant 19.1: every block index entry in area 19.1 MUST reach a physically present block.

### 19.2 Normative rules area 19.2

Rule 19.2.0: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [0] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 19.2.1: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [1] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 19.2.2: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [2] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 19.2.3: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [3] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 19.2.4: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [4] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 19.2.5: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [5] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Invariant 19.2: every block index entry in area 19.2 MUST reach a physically present block.

### 19.3 Normative rules area 19.3

Rule 19.3.0: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [0] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 19.3.1: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [1] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 19.3.2: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [2] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 19.3.3: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [3] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 19.3.4: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [4] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 19.3.5: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [5] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Invariant 19.3: every block index entry in area 19.3 MUST reach a physically present block.

### 19.4 Conformance for area 19

Areas 19 and the areas before it share the same verification order; a validator that admits an area out of order reports a false positive on truncated containers.

## 20. Component area 20: block lifecycle and indexing

### 20.1 Normative rules area 20.1

Rule 20.1.0: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [0] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 20.1.1: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [1] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 20.1.2: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [2] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 20.1.3: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [3] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 20.1.4: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [4] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 20.1.5: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [5] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Invariant 20.1: every block index entry in area 20.1 MUST reach a physically present block.

### 20.2 Normative rules area 20.2

Rule 20.2.0: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [0] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 20.2.1: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [1] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 20.2.2: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [2] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 20.2.3: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [3] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 20.2.4: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [4] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 20.2.5: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [5] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Invariant 20.2: every block index entry in area 20.2 MUST reach a physically present block.

### 20.3 Normative rules area 20.3

Rule 20.3.0: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [0] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 20.3.1: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [1] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 20.3.2: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [2] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 20.3.3: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [3] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 20.3.4: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [4] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 20.3.5: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [5] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Invariant 20.3: every block index entry in area 20.3 MUST reach a physically present block.

### 20.4 Conformance for area 20

Areas 20 and the areas before it share the same verification order; a validator that admits an area out of order reports a false positive on truncated containers.

## 21. Component area 21: block lifecycle and indexing

### 21.1 Normative rules area 21.1

Rule 21.1.0: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [0] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 21.1.1: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [1] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 21.1.2: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [2] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 21.1.3: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [3] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 21.1.4: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [4] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 21.1.5: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [5] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Invariant 21.1: every block index entry in area 21.1 MUST reach a physically present block.

### 21.2 Normative rules area 21.2

Rule 21.2.0: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [0] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 21.2.1: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [1] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 21.2.2: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [2] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 21.2.3: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [3] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 21.2.4: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [4] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 21.2.5: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [5] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Invariant 21.2: every block index entry in area 21.2 MUST reach a physically present block.

### 21.3 Normative rules area 21.3

Rule 21.3.0: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [0] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 21.3.1: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [1] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 21.3.2: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [2] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 21.3.3: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [3] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 21.3.4: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [4] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 21.3.5: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [5] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Invariant 21.3: every block index entry in area 21.3 MUST reach a physically present block.

### 21.4 Conformance for area 21

Areas 21 and the areas before it share the same verification order; a validator that admits an area out of order reports a false positive on truncated containers.

## 22. Component area 22: block lifecycle and indexing

### 22.1 Normative rules area 22.1

Rule 22.1.0: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [0] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 22.1.1: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [1] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 22.1.2: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [2] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 22.1.3: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [3] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 22.1.4: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [4] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 22.1.5: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [5] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Invariant 22.1: every block index entry in area 22.1 MUST reach a physically present block.

### 22.2 Normative rules area 22.2

Rule 22.2.0: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [0] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 22.2.1: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [1] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 22.2.2: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [2] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 22.2.3: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [3] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 22.2.4: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [4] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 22.2.5: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [5] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Invariant 22.2: every block index entry in area 22.2 MUST reach a physically present block.

### 22.3 Normative rules area 22.3

Rule 22.3.0: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [0] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 22.3.1: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [1] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 22.3.2: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [2] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 22.3.3: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [3] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 22.3.4: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [4] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 22.3.5: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [5] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Invariant 22.3: every block index entry in area 22.3 MUST reach a physically present block.

### 22.4 Conformance for area 22

Areas 22 and the areas before it share the same verification order; a validator that admits an area out of order reports a false positive on truncated containers.

## 23. Component area 23: block lifecycle and indexing

### 23.1 Normative rules area 23.1

Rule 23.1.0: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [0] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 23.1.1: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [1] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 23.1.2: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [2] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 23.1.3: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [3] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 23.1.4: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [4] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 23.1.5: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [5] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Invariant 23.1: every block index entry in area 23.1 MUST reach a physically present block.

### 23.2 Normative rules area 23.2

Rule 23.2.0: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [0] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 23.2.1: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [1] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 23.2.2: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [2] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 23.2.3: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [3] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 23.2.4: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [4] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 23.2.5: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [5] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Invariant 23.2: every block index entry in area 23.2 MUST reach a physically present block.

### 23.3 Normative rules area 23.3

Rule 23.3.0: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [0] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 23.3.1: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [1] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 23.3.2: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [2] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 23.3.3: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [3] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 23.3.4: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [4] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 23.3.5: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [5] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Invariant 23.3: every block index entry in area 23.3 MUST reach a physically present block.

### 23.4 Conformance for area 23

Areas 23 and the areas before it share the same verification order; a validator that admits an area out of order reports a false positive on truncated containers.

## 24. Component area 24: block lifecycle and indexing

### 24.1 Normative rules area 24.1

Rule 24.1.0: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [0] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 24.1.1: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [1] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 24.1.2: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [2] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 24.1.3: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [3] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 24.1.4: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [4] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 24.1.5: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [5] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Invariant 24.1: every block index entry in area 24.1 MUST reach a physically present block.

### 24.2 Normative rules area 24.2

Rule 24.2.0: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [0] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 24.2.1: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [1] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 24.2.2: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [2] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 24.2.3: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [3] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 24.2.4: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [4] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 24.2.5: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [5] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Invariant 24.2: every block index entry in area 24.2 MUST reach a physically present block.

### 24.3 Normative rules area 24.3

Rule 24.3.0: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [0] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 24.3.1: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [1] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 24.3.2: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [2] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 24.3.3: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [3] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 24.3.4: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [4] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 24.3.5: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [5] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Invariant 24.3: every block index entry in area 24.3 MUST reach a physically present block.

### 24.4 Conformance for area 24

Areas 24 and the areas before it share the same verification order; a validator that admits an area out of order reports a false positive on truncated containers.

## 25. Component area 25: block lifecycle and indexing

### 25.1 Normative rules area 25.1

Rule 25.1.0: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [0] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 25.1.1: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [1] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 25.1.2: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [2] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 25.1.3: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [3] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 25.1.4: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [4] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 25.1.5: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [5] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Invariant 25.1: every block index entry in area 25.1 MUST reach a physically present block.

### 25.2 Normative rules area 25.2

Rule 25.2.0: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [0] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 25.2.1: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [1] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 25.2.2: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [2] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 25.2.3: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [3] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 25.2.4: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [4] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 25.2.5: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [5] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Invariant 25.2: every block index entry in area 25.2 MUST reach a physically present block.

### 25.3 Normative rules area 25.3

Rule 25.3.0: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [0] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 25.3.1: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [1] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 25.3.2: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [2] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 25.3.3: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [3] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 25.3.4: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [4] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Rule 25.3.5: a sealed block MUST record its checksum in the block trailer before its footer advances. The encoder buffers [5] records per block before sealing. Each record carries a monotonically increasing sequence number, an origin tag, a payload kind discriminator, and a variable-length payload body.  The reader verifies the checksum first, then the sequence continuity, then the index reachability of the block.

Invariant 25.3: every block index entry in area 25.3 MUST reach a physically present block.

### 25.4 Conformance for area 25

Areas 25 and the areas before it share the same verification order; a validator that admits an area out of order reports a false positive on truncated containers.

