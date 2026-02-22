# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

zkVote is a zero-knowledge private voting dApp on the Aleo blockchain. Two components:
- **Leo Program** (`programs/zkvote/`) — On-chain ZK voting logic
- **React Web App** (`web/`) — Frontend using Provable SDK

The full specification lives in [PROJECT.md](PROJECT.md).

## Commands

### Leo Program (smart contract)
```bash
leo new zkvote                    # Scaffold project
leo build                         # Compile
leo run <transition> <args>       # Test transitions (off-chain only, NO mapping logic)
leo execute <transition> <args>   # Full pipeline with proof generation (tests mappings too)
```

### React Frontend
```bash
cd web
npm install                       # Install dependencies
npm run dev                       # Dev server
npm run build                     # Production build
```

## Architecture

### Privacy Model
- **Records** (private, UTXO-model): Ballot records issued to voters. Consumed on use, not updated in-place.
- **Mappings** (public, account-model): Vote tallies and double-vote tracking. Visible to everyone.
- **Transitions**: Run off-chain on user's machine, generate ZK proofs. Can create/consume records.
- **Async functions**: Run on-chain by validators. Only way to read/write mappings.

### Core Flow
1. Admin creates proposal (stored in mapping with `field` ID)
2. Admin issues private `Ballot` records to eligible voters
3. Voter consumes ballot → transition generates ZK proof off-chain
4. Async finalizer updates public tally + marks `hash(voter_address + proposal_id)` as voted
5. Nobody can link a vote to a voter; tallies are public

### Frontend Architecture
- Proof generation runs in a **Web Worker** (`workers/aleo.worker.ts`) — takes 10-30s in browser
- SDK interaction via `@provablehq/sdk`
- Hooks: `useAleo.ts` (account/connection), `useVote.ts` (vote casting), `useProposals.ts` (fetching tallies)
- Key caching via `AleoKeyProvider` is critical for performance

## Leo Gotchas

- **All conditional branches execute** in ZK circuits — a division-by-zero in an "unreachable" else branch WILL crash
- `leo run` does NOT test async/mapping logic — use `leo execute` or deploy to devnet
- No dynamic arrays, no variable-bound loops, no String type, no Vec, no impl, no traits
- Integer types must be explicit: `u8`, `u16`, `u32`, `u64`, `u128`, `field`, `group`, `scalar`, `address`, `bool`
- Records are consumed, not updated (UTXO model — destroy old, create new)
- `self.signer` = top-level tx signer (use for access control); `self.caller` = immediate caller
- Program names must be unique on-chain — use `zkvote_v1_<random>.aleo` for testnet

## Tech Stack

- **Blockchain**: Aleo (Leo language, Rust-inspired but much simpler)
- **Frontend**: React 18+ / TypeScript / Vite / Tailwind CSS
- **SDK**: `@provablehq/sdk`
- **Package manager**: npm
