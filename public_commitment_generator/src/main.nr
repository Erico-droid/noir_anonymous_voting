use std::hash::pedersen_hash;

// computes Pedersen([vote, salt]).
fn main(vote: Field, salt: Field) {
    let commit = pedersen_hash([vote, salt]);
    println(commit);
}
