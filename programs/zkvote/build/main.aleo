program zkvote.aleo;

struct ProposalInfo:
    title as field;
    yes_votes as u64;
    no_votes as u64;

mapping proposals:
    key as field.public;
    value as ProposalInfo.public;

mapping has_voted:
    key as field.public;
    value as boolean.public;

function dummy:
