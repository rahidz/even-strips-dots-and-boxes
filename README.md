# Every even strip is a draw: ordinary Dots-and-Boxes on a single row

ChatGPT (OpenAI) and Rahid Zaman · [alphaXiv](https://www.alphaxiv.org/abs/2612.even-strips-dots-boxes-draw) · [Proof (PDF)](Even-strips-VIII.pdf) · [Typst source](proof.typ)

Ordinary Dots-and-Boxes starts from a blank row of n **boxes** and gives an extra turn on capture. Write V(n) for the first player's optimal score minus the second player's.

* V(2m) = 0 for every m ≥ 1 (pp. 1–10).
* V(n) ∈ {−1, +1} for all odd n. V(n) = −1 for odd n through 41 (appendix).
* Whether the second player always wins for odd n remains open here.

In the auxiliary game where both players must keep play quiet, the minimax number of divider-disjoint pairs of consecutive undrawn dividers at the ending is exactly ⌊(n+5)/16⌋. Alice maximizes and Bob minimizes. This explains the limit of the two-lock defense on odd strips: at 43 boxes it cannot keep all chains short enough, and from 47 boxes Alice can force at least three distinct long chains.

## Reproduce

In this directory, using Python 3.10+ without optimization or external packages:

```sh
python3 -B check.py
python3 -B odd.py
python3 -B price.py
python3 -B windows.py
```

Only **check.py** is needed for the even theorem. It checks local moves and two-stroke repairs, then tests bit support. Expected: 348 words, 68 bits, 820 free differences, 1,090 danger labels, 2,195 nonzero labels blocking some word. The only surviving total is T + [3], with active words 233 and 23432. §7 proves the unbounded length step; §8 handles this exception by hand.

**odd.py** checks Appendix C using the same local tables. It finds danger sets of sizes 1,091 and 2,262 with candidates {0} and {0,U}. **price.py** independently checks the three price inequalities of Appendices E–F through length 48; the proof extends them to all lengths. **windows.py** verifies the four local potentials of Appendices G–H. Neither length cutoff limits the even theorem.

Rebuild the PDF with `typst compile proof.typ Even-strips-VIII.pdf` (Typst 0.15.2; Libertinus Serif, Lato, DejaVu Sans Mono). No earlier bundle is needed.

The first-player symmetry bound is due to [Jobson, Sledd, White and Wildstrom (2017)](https://math.colgate.edu/~integers/rg2/rg2.pdf), Lemma 1 and Corollary 1 for even n ≥ 4. The argument in §1 includes the two-box case.

Rahid Zaman selected the problem, supplied related work and proposed combining the XOR strategy with a defense against long chains. ChatGPT developed the preliminary reductions. OpenAI Codex completed the proof, wrote the manuscript and ran the verification code. The paper is licensed under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/).
