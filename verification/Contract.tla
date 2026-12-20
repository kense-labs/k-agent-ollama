---- MODULE Contract ----
\* sync: 5b138f32509e7890ce62b9c7309aac05f752d37b
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@5b138f3
\* anchor accepted: verification/model.k:5@5b138f3
\* anchor post: verification/model.k:5@5b138f3
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {5,6,8,9}
Observed == {5,6,8,9}
PostOK == {1,2,3,4,5,6,7,8,9}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@5b138f3
Evaluate == /\ sample = 0
            /\ \E i \in 1..Cases :
                /\ sample' = i
                /\ accepted' = (i \in Observed)
                /\ post' = (i \in PostOK)
\* anchor Done: model-only — terminal observation
Done == /\ sample > 0
        /\ UNCHANGED vars
Next == Evaluate \/ Done
ContractHolds == (sample = 0) \/ ((accepted = (sample \in Expected)) /\ post)
====
