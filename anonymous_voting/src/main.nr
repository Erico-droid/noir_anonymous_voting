// src/main.nr
use std::hash::pedersen_hash;

fn main(
    public_commit: Field,    
    vote: Field,              
    salt: Field,              
    b0: Field, b1: Field, b2: Field, b3: Field // 4 candidates
) {
    //  each b_i is boolean
    assert(b0 * (b0 - 1) == 0);
    assert(b1 * (b1 - 1) == 0);
    assert(b2 * (b2 - 1) == 0);
    assert(b3 * (b3 - 1) == 0);

    // exactly one candidate chosen
    let sum = b0 + b1 + b2 + b3;
    assert(sum == 1);

    // Reconstruct vote 
    let reconstructed = b0 * 1 + b1 * 2 + b2 * 3 + b3 * 4;
    assert(vote == reconstructed);

    //  commitment
    let commit = pedersen_hash([vote, salt]);

    // 5) Public check against provided commitment
    assert(commit == public_commit);
}
