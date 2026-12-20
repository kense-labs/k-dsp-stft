---- MODULE Contract ----
\* sync: c72752824b35c958a22d74a76e89ce1c935379ef
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@c727528
\* anchor accepted: verification/model.k:5@c727528
\* anchor post: verification/model.k:5@c727528
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {2}
Observed == {2}
PostOK == {1,2,3,4,5,6}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@c727528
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
