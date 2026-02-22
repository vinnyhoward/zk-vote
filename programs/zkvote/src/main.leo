program zkvote.aleo {

    // =========================================================
    // RECORDS — Private State (encrypted, UTXO model)
    // =========================================================
    // A Ballot is a private token issued to a voter by an admin.
    // It grants the right to vote on a specific proposal.
    // When used to cast a vote, the ballot is CONSUMED (destroyed),
    // just like spending a Bitcoin UTXO. There is no in-place update.
    record Ballot {
        owner: address,        // The voter who holds this ballot
        proposal_id: field,    // Which proposal this ballot is for
        weight: u64,           // Vote weight (1 for simple, more for weighted voting)
    }

    // =========================================================
    // STRUCTS — Plain data containers (no ownership)
    // =========================================================
    // Stores proposal metadata and running vote tallies.
    // Lives inside the `proposals` mapping.
    struct ProposalInfo {
        title: field,          // Encoded title (Leo has no String type)
        yes_votes: u64,        // Running tally of yes votes
        no_votes: u64,         // Running tally of no votes
    }

    // =========================================================
    // MAPPINGS — Public State (visible to everyone, on-chain)
    // =========================================================

    // proposal_id => proposal info with vote tallies
    // Anyone can query this to see current results.
    mapping proposals: field => ProposalInfo;

    // hash(voter_address + proposal_id) => has this person voted?
    // Prevents double-voting WITHOUT revealing who voted.
    // The key is a hash, so observers see "someone voted on proposal X"
    // but cannot determine WHO that someone is.
    mapping has_voted: field => bool;

    // =========================================================
    // TRANSITIONS — Entry points (to be implemented in Parts B-D)
    // =========================================================
    // Placeholder: Leo requires at least one transition to compile.
    // This will be replaced by create_proposal, issue_ballot, and cast_vote.
    transition dummy() {}
}
