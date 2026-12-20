---- MODULE Contract ----
\* sync: 3495caf1b75c404d7a1538b4d3089f9b92407182
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@3495caf
\* anchor accepted: verification/model.k:5@3495caf
\* anchor post: verification/model.k:5@3495caf
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19}
Observed == {3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@3495caf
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
