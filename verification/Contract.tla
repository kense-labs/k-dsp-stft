---- MODULE Contract ----
\* sync: bab8680ad6f41a1d458a1122a7f898a1b9c0fe6f
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@bab8680
\* anchor accepted: verification/model.k:5@bab8680
\* anchor post: verification/model.k:5@bab8680
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {2}
Observed == {2}
PostOK == {1,2,3,4,5,6}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@bab8680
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
