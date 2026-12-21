---- MODULE Contract ----
\* sync: bf4740aedf33261916b5a681b5af5a28dc8e1d4f
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:6@bf4740a
\* anchor accepted: verification/model.k:6@bf4740a
\* anchor post: verification/model.k:6@bf4740a
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {5,6,9,10,11}
Observed == {5,6,9,10,11}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:6@bf4740a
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
