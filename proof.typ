#set document(title: "Every Even Strip Is a Draw: Ordinary Dots-and-Boxes on a Single Row", author: ("ChatGPT (OpenAI)", "Rahid Zaman"))
#let ink = rgb("#162c3c")
#let teal = rgb("#006c68")
#let pale = rgb("#eaf5f2")
#let sans = "Lato"
#let tag(body) = text(font: sans, weight: "bold", size: 9pt, tracking: 0.7pt, fill: teal, body)
#set page(paper: "us-letter", margin: (x: 0.98in, top: 0.93in, bottom: 0.9in),
  header: context [#tag[EVEN STRIPS  /  VIII] #h(1fr) #text(font: sans, size: 9pt, fill: ink)[Ordinary Dots-and-Boxes]
  #v(-4pt)#line(length: 100%, stroke: 0.55pt + teal)],
  footer: context [#text(font: sans, size: 9pt, fill: ink)[22 December 2026 #h(1fr) #counter(page).display("1 / 1", both: true)]])
#set text(font: "Libertinus Serif", size: 11.3pt, fill: ink, lang: "en")
#set par(justify: true, leading: 0.59em, spacing: 0.83em)
#show raw: set text(font: "DejaVu Sans Mono", size: 0.85em)
#show heading.where(level: 1): h => block(above: 0pt, below: 12pt)[#text(font: sans, size: 21pt, weight: "bold", h.body)]
#show heading.where(level: 2): h => block(above: 13pt, below: 5pt)[#text(font: sans, size: 13.2pt, fill: teal, weight: "bold", h.body)]
#let panel(body) = block(width: 100%, fill: pale, inset: 11pt, radius: 3pt, above: 10pt, below: 11pt, body)
#let pg(k, title) = {pagebreak(); heading(level: 1)[#text(fill: teal)[#k.] #title]}
#show link: set text(fill: teal)
#v(0.13in)
#tag[COMPUTER-ASSISTED PROOF]
#v(5pt)
#text(font: sans, size: 28pt, weight: "bold")[Every even strip is a draw]
#v(4pt)
#text(font: sans, size: 15pt, fill: teal)[Ordinary Dots-and-Boxes on a single row]
#v(3pt)
#text(font: sans, size: 12pt)[ChatGPT (OpenAI) and Rahid Zaman]
#v(5pt)

#panel[
  *Theorem.* On a blank $1 times 2m$ strip of boxes, for every integer $m >= 1$, optimal play gives each player exactly $m$ boxes.
]

Alice moves first. The easy direction is that she can draw the middle divider and guarantee a tie by symmetry. The difficulty is that Bob needs a strategy against _every_ first move, including asymmetric play at the ends. Mirroring alone does not do that.

== The idea

A stroke can split a strip into shorter words. Bob first keeps the interiors simple, allowing Alice to set aside three-box chains. If few survive, the score is already favorable. If enough are set aside, their value at the end lets Bob use a different strategy.

For that strategy, label each word by a bit vector and take their exclusive OR. The labels of long words repeat every four boxes. They need only certify a sufficient condition for Bob, so two words with equal labels need not have equal game values. A local check asks whether Bob can move out of a finite danger set, and whether he can repair a word Alice has disturbed.

The check leaves _one_ exceptional total with only two possible active word types. A direct parity strategy handles arbitrary multiplicities of both. A shortening argument proves that checking words up to length 48 covers all lengths; there is never a bound on the number of words.

== Reading the proof

Sections 1–2 establish the word model and scoring. Sections 3–4 reduce the opening to a precise sufficient condition, the protected-position lemma. Sections 5–7 prove that lemma using the finite check, with the exceptional case in §8. Thus the two parts can be read independently after §2.

#panel[
  *Reproduction.* Run #raw("python3 check.py") with Python 3.10 or later. The script constructs the finite sets from the label rule on page 6. No external packages or earlier bundles are needed.\
  #link("https://github.com/rahidz/even-strips-dots-and-boxes")[github.com/rahidz/even-strips-dots-and-boxes]
]

== An application to odd strips

On every odd strip the optimal margin is exactly one box in absolute value. The second player wins through 41 boxes; the winner in general remains open here. The appendix proves these statements and gives a sharp bound on the number of adjacent divider pairs in quiet play. None of the appendix is needed for the even theorem.

#pg(1, [Words, captures and the first player])

Two players alternate drawing one undrawn edge. Completing a box scores it; completing one or two boxes gives another move. In a strip the only shared edges are dividers between consecutive boxes. All other available edges are called _private_.

== The word model

Call a position _quiet_ if no box is immediately capturable. Join consecutive unclaimed boxes across undrawn dividers. Each resulting component is a word: the digits count undrawn sides and belong to $\{2,3,4\}$. The blank strip is a single word of $n$ fours. Words may be reversed and the components permuted. The number of private edges at a digit is its value less the number of adjacent letters.

A stroke that stays quiet is either a *lowering* of one digit above 2 by one, or a *cut* between two digits above 2 that lowers both and separates the pieces. Every such operation is legal. For example, a cut in the middle of `2442` gives `23` and `32`.

Every other stroke in a quiet position is an *offer*: it touches a maximal run of $b$ twos. It exposes one arm, or two if the stroke splits the run. A *sweep* takes the boxes successively from the exposed ends, in exactly $b$ more strokes. This deletes the run and lowers each adjacent higher digit once, counting any lowering on the offering stroke. The remaining position is quiet, with the sweeper still to move.

== Two ways to answer an offer

If $b>=3$, choose an arm of length at least two. Instead of sweeping everything, the responder can sweep the other arm, if any, take all but the last two boxes of the chosen arm and draw their far edge, leaving just their common divider. The opponent is best off taking the double: any other stroke scores nothing and lets the responder take it and answer that same stroke. The swept remainder is identical. If $u$ is its value to the player to move (own score less opponent's), the original opener therefore gets at most
$ min(-b-u, 4-b+u) <= 2-b. $

For $b=1$ or $2$ one can instead _offer_ the run so that each exposed box must be taken separately: for two, draw the common divider. Taking them immediately is optimal. Before all are taken there is no other capture. If the taker plays elsewhere, the other player can first take the outstanding boxes and then answer that stroke, with the same board and turn and a better score. The remaining edges of these exposed boxes are distinct and lead only outside or to distinct higher digits. Playing the other stroke after these captures still scores nothing.

== Alice's guarantee

Alice draws the central divider. In two identical quiet copies the player responding to the next stroke can avoid losing, by induction on remaining edges. Mirror a quiet stroke. Against a large offer use the bound above. Against a small one sweep, then offer the matching run in the other copy as just described. This restores smaller identical copies with equal scores and the same player to move as before. The empty case is immediate.

#text(size: 9.6pt)[For even $n>=4$ the first-player bound is due to #link("https://math.colgate.edu/~integers/rg2/rg2.pdf")[Jobson, Sledd, White & Wildstrom, _Variations on Narrow Dots-and-Boxes and Dots-and-Triangles_, Integers 17 (2017), G2, Lemma 1 and Corollary 1]. We use their open board. For the general theory of long-chain endgames see #link("https://arxiv.org/abs/1305.2156")[Buzzard & Ciere] and #link("https://arxiv.org/abs/1811.10747")[Allcock].]

#pg(2, [Counting the final score])

When no quiet move remains, all words consist entirely of twos. Call them _frozen chains_. We need only lengths one through five, with respective counts $s,t,H,J,L$. Put $k=H+J+L$ and $q=H-L$. Let $G$ be Alice's earlier score minus Bob's. We consider histories in which all earlier offers have been swept.

#panel[
  *Score formula.* Alice's final margin under optimal play from here is
  $ G + (-1)^k (v - epsilon), quad
  epsilon = cases(1 & s " odd", 2(t mod 2) & s " even"), $
  $ v=0 space "if " k=0, quad v=max(4-q, 2-(q mod 2)) space "otherwise". $
  Here a residue modulo two is always 0 or 1, including for negative $q$.
]

== Value to the responder

Write $R$ for the remaining margin to the player who answers the first opening. If $r$ is the analogous value after deleting a chosen chain of length $b$, the opener minimizes the following costs over the chains present:
$ 1-r, quad 2-r, quad max(b-r, b-4+r) space (b>=3). $

The responses of §1 guarantee these costs, with a central opening optimal for a pair. For a longer chain the opener can open at an end. If the responder does not sweep, the first nonscoring move inside it leaves at least two boxes, all of which the opener can take (possibly by a double) before moving on the rest. This gives the responder at most $b-4+r$. A nonscoring move outside lets the opener sweep what remains and answer that same move, no better for the responder than sweeping first.

Induction gives $R=(-1)^(s+t)(v-epsilon)$. With only long chains the cost is $b-2+abs(r-2)$. For a single chain this is $b$. Otherwise the proposed value is $4-q$ for $q<=2$ and alternates between 1 and 2 for $q>=3$. Removing a triple replaces $q$ by $q-1$; substitution gives cost exactly $v$. Removing a four or five replaces $q$ by $q$ or $q+1$, respectively, giving cost at least $v$, with equality when $H=0$.

For the short chains a single costs $R$, and a pair costs $R$ for even $s$ and $R+2$ otherwise. For a long opening when $s,t$ are even use the long-only calculation; when both are odd, $r$ decreases by one from its long-only value, so the cost drops by at most one. If $s+t$ is odd and a long chain is present, the target $epsilon-v$ is at most one and every long opening costs at least one. This proves the recurrence, starting at zero.

== Whose turn?

If $F$ boxes have been swept, $n-F+s+t+k$ edges remain out of $3n+1$. Exactly $F$ strokes scored. Hence $2n+1-s-t-k$ strokes switched turns: Alice is the responder precisely when $s+t+k$ is even. This proves the formula.

For even $n$ the margin is even. With $G=0$, Alice cannot win for $k=0$ or odd $k$. For positive even $k$ and $q>=2$, winning requires $v=2$, $s,t$ both even, $H+L,J$ both even, and *Bob* due to open. If instead only Bob has swept, $G=-F<0$, then $q>=3-F$ suffices to save him: her margin is at most one.

#panel[
  *Endgame convention.* Every strategy below, including “sweep every offer”, applies only until the first quiet position with no quiet stroke left. From there both players use optimal chain play as just analyzed.
]

#pg(3, [Bob's opening strategy])

From now on $n$ is even. Bob _saves_ if he can guarantee Alice no positive margin. A triple is *locked* if no two adjacent digits exceed 2 simultaneously. It cannot split by quiet play and ends as `222` unless opened. Let $h$ count locked triples. Call the other words the _exterior_. Write $Q$ for the parity of the number of odd-length exterior words of length at least three. In particular, do not count single boxes.

A word is _regular_ if all its interior digits are 4. Call the following the *entry class*:
- locks `222`, `223`, `232`, `242`, `323`, in either orientation;
- exterior `2`, `3`, `22`, `23`, `33`, `233`, `243`, `333`, `343`, `2442`, and regular words of length at least four with end digits 2 and 3 or both 3.

#panel[
  *Protected-position lemma, entry form.* Suppose Bob is to move after quiet play in this class with $h>=3$ or at least two copies of `222`. If $h$ is odd or $Q=1$, Bob saves. Sections 5–8 prove this lemma.
]

== Before two locks

Before Alice moves, keep every exterior word of length at least three regular with at most one end 2, except that `2442` is allowed. End digits 4 are temporarily allowed. This holds initially. A quiet cut preserves the rule: a new end on a nonsingleton was an interior 4 and becomes 3.

If Alice breaks the rule by a lowering in length at least four, Bob cuts centrally in a four. In a longer word that acquired a second end 2, cut after box two. Otherwise the lowering was interior; orient the word with right end above 2. For a lowered position $i>=3$ cut just before it; for $i=2$ cut just after it. Both pieces have length at least two. A new end 2 on a piece longer than two can only be on the piece ending above 2. No lock is created. If Alice lowers the middle of a triple, split it at an available divider. The only other violation is `243` becoming `242`: a new lock.

On free turns Bob splits an exterior word of length at least three (centrally in a four) or makes a short quiet move. Thus only Alice creates locks. When she creates the first `242`, Bob lowers any remaining end 4, even on a singleton; if none exists, lower `242` to `232`. Set this lock aside and continue as before. A move on the lock gives Bob a free turn; he spends a lowering on the lock only if the exterior is exhausted.

Only the two original ends can be end 4s; cuts never create one. At a second new `242`, at most one remains. If present Bob lowers it, handing Alice at least the two lowerings of the fresh lock. Otherwise Bob himself is due. We have reached §4. Without a second lock the quiet ending has at most one triple and nothing longer, safe by §2.

== If Alice offers first, here or in §4

Bob sweeps every offer and keeps words of length at least four regular before Alice moves. An offer there removes just an end 2 and preserves regularity. After an interior lowering cut next to the new 3 against another interior digit. On free turns split a long word if present. No chain longer than three survives. For $H=0$ Alice's margin is nonpositive; for $H=1$ it is negative; for $H>=2$ use $q>=3-F$.

#pg(4, [Two locks with a spare move])

Suppose the entry class holds with exactly two locks, each `222`, `232` or `242`. They have respectively 0, 1 or 2 quiet lowerings left. Let $z$ be the total remaining. These two assertions cover both ways of arriving from §3.

#panel[
  *Bob saves* with Bob due and $z>=1$, or with Alice due and either $z>=2$ or both $z=1$ and $Q=1$.
]

Use simultaneous induction on the remaining edges. The offer rule in §3 always applies until we switch strategies.

== When Alice is due

A new lock gives Bob $h=3$, so use the protected-position lemma. A quiet move staying in the class without a new lock gives Bob his assertion unless she spent the last lowering. In that case both locks are frozen, and $Q=1$ is unchanged: again use the lemma.

Only a lowering in length at least four can otherwise leave the class. Make the repair cut from §3. It restores the exterior and leaves pieces of length at least two, so preserves $Q$ (length parity is additive, and neither piece is a singleton or a lock). The two moves return Alice to her assertion with $z$ unchanged.

== When Bob is due

Bob can give Alice $Q=1$ if there is a word of length at least four other than `2442`. Compare cutting after box two with isolating an end 3. Only the latter toggles $Q$. Likewise in `243`, `333`, `343` compare a split with a lowering to `233`, `233`, `243`, respectively.

There remain $d$ copies of `233`, short words and possibly copies of `2442`. For positive even $d$, split a `233`, giving Alice $Q=1$. For odd $d$, use any available short quiet move or cut a `2442` centrally, also giving Alice $Q=1$.

If $d$ is odd and neither move exists, lock one `233` to `223`. Alice now has $h=3$, $Q=0$, and only locks, `233`, `2` and `22` remain. Every quiet stroke leaves Bob either odd $h$ or $h=4$ and $Q=1$. The protected-position lemma applies. If Alice offers instead, use §3.

== When $d=0$: give away one box

Bob offers one end box of a `232` or `242`, available since $z>=1$. Alice may be assumed to take it: the postponement argument of §1 applies, including if she would rather lower its neighbor. A pair `22` or `23` remains.

Bob now sweeps each offer by Alice. If she disturbs a `2442` by a lowering he cuts it centrally; if she offers from one, the sweep leaves `243`, which he splits at once. He cuts intact `2442`s on free turns when available. Only the other original lock can survive as a triple. If it survives, $G<=1$ and $H=1$ suffice by §2; otherwise Alice has given back at least one box, so $G<=0$ and $H=0$. This finishes the induction.

#pg(5, [A finite label for an unbounded strip])

Call a word *clean* if its ends are 2 or 3 and it satisfies one of the following:
- its length is at most four;
- all interior digits are 4 except for at most one 3 in position two or next to last;
- up to reversal it is `22442`, `23432`, `24423`, `224422` or `234432`.

A position is clean if every word is. The entry class is clean. A clean quiet position is *protected* if $h>=3$ or it contains at least two frozen triples `222`. Quiet play cannot decrease the number of locks or frozen triples.

== Labels

Use the lexicographically smaller orientation. For length above twelve retain the first two and last two digits, shortening the run of 4s in between so the new length is in $\{9,10,11,12\}$ and is congruent to the old length modulo four. A word and its reversal always have the same label.

Work over the two-element field. Use independent bits $T,U$ and one bit $[w]$ for each clean representative through length twelve _not_ in the right column below. Unlisted words have label $[w]$ after shortening. Write $P=[3]$ and $D=[233]$. This gives 68 bits. Let $ell(w)$ be the label of a word, and $x$ the sum (XOR) of all labels on the board.

#align(center)[
  #set text(size: 10.6pt)
  #table(columns: (30%, 70%), stroke: none, inset: (x: 9pt, y: 3.2pt),
    fill: (_, y) => if y == 0 {teal} else if calc.odd(y) {pale},
    table.header(text(fill:white, weight:"bold")[Label],text(fill:white, weight:"bold")[Words, up to reversal]),
    [$0$], [`2  22`],
    [$P$], [`23  2442  224422`],
    [$T$], [`222  242  323  23442  24423`],
    [$T+P$], [`223  232  22442  23432  24442`],
    [$U$], [`2222  2242  2323  3223`],
    [$U+P$], [`2223  2232  2423`],
    [$[2233]$], [`3243`],
    [$[2233]+P$], [`2243  3233`],
    [$[2332]+P$], [`2342`],
    [$D$], [`2444442`],
    [$D+P$], [`243  333  24433`],
  )
]

#panel[
  *Protected-position lemma, full form.* From a clean protected position reached by quiet play, Bob saves if he is to move and $x != 0$.
]

This implies the entry form in §3. There, the $T$ coordinate reads $h mod 2$ exactly. To read $Q$, add the coordinates $D$, $[343]$ and those of the regular words of lengths 5, 7, 9 and 11 whose ends are 2 and 3 or both 3. Indeed `233`, `243`, `333` all use $D$, and shortening preserves parity. Thus either stated entry test forces a nonzero total.

#pg(6, [Which totals let Bob escape?])

Take one clean word $w$. A *free* move is a quiet stroke in it whose pieces are clean. Let $M_w$ be the set of changes $ell(w) + sum_i ell(w_i)$ for their resulting pieces $w_i$. Every other quiet stroke in $w$ is called *damage*. Such a stroke is a single lowering, as the finite test and §7 verify. For each such stroke take the set $R$ of changes from $w$ to the result of _two_ strokes: that damage followed by any quiet repair in the damaged word restoring clean pieces. Only this local reply is considered. Each set $R$ is nonempty.

For a nonempty set of changes $S$ and a set $Y$ of totals, put
$ "trap"(S,Y) = { x : x+d in Y " for all " d in S } = limits(inter.big)_(d in S) (Y+d). $

== Alice to move

Start $Gamma$ with the union of the $M_w$. Close it under adjoining $"trap"(R,Gamma)$ for every damage set $R$. A set containing zero adds nothing. This is the *danger set*. If Alice receives $x in.not Gamma$, a free move necessarily gives Bob a nonzero total. If she damages a word, Bob can repair locally and give her another total outside $Gamma$.

For example, with `222  222  334443  22` Alice is outside $Gamma$. Lowering the third digit in `334443` makes `333443`. Cutting after the second digit repairs it to `23` and `2443`, but that total is dangerous. Cutting after the third gives `233` and `343`, safely outside $Gamma$.

== Bob to move

Suppose $x!=0$. Bob can give Alice a total outside $Gamma$ by a free move in $w$ unless $x in "trap"(M_w,Gamma)$. Call a word with nonempty $M_w$ _active_, and for each nonzero $x$ let $B_x$ be the set of active words blocked in this way. The only inactive words are the four frozen chains, with labels $0,0,T,U$.

If an active word is present but Bob cannot escape, then $B_x$ is nonempty and every active word present belongs to $B_x$. Hence every set bit of $x$ occurs in $T,U$ or at least one label in $B_x$. This necessary condition uses only bitwise OR, with no assumption on multiplicities.

#panel[
  *Finite result* (`check.py`). For lengths through 48 there are 348 words up to reversal, 820 distinct free changes and 1,090 totals in the closed set $Gamma$. Of 2,195 nonzero totals blocking some active word, only one passes the bit test:
  $ x=T+P, quad B_x = { 233, 23432 }. $
]

The script enumerates these words directly from §5. For each trap it translates the finite target by one change, then tests the remaining changes. It iterates the closure until a whole pass adds nothing. Thus neither the closure nor the blocked-word calculation scans the space of all $2^68$ vectors.

The support test is deliberately one-sided. If even a single required bit is missing, some actual word supplying that bit is unblocked. Bob simply takes a free move in that word leading outside $Gamma$. Conversely the test need not guarantee that every total passing it can be realized.

#pg(7, [Why the computation suffices])

== Removing the length bound

Consider any clean word of length $m>48$. Its middle, excluding the first and last two digits, consists of 4s. Shortening that middle by four preserves its label. We show that the free changes agree in lengths $m$ and $m-4$, and that each damage set at the greater length _contains_ a damage set at the shorter length.

Every quiet cut is free: the new ends are 2 or 3 and any exceptional interior 3 still lies next to an end. For a cut in the longer word, shorten its longer piece (length at least 25) by deleting four central 4s, retaining the first and last two digits of the piece. This gives the same change in the shorter word. Conversely insert four 4s inside the longer piece of a cut in the shorter word. Both lengths of the affected piece are at least nine, where the period-four rule applies. Free lowerings affect only the first or last two positions and correspond directly.

Now mark a damaging lowering. On one side of the marked box there are at least 24 boxes. Remove four 4s well inside that side. The same stroke is still damage: distances within two positions of either end are unchanged, and a deep defect is still deep. Consider _any_ clean repair on the shortened word. Its at most two pieces leave at least ten consecutive boxes of the chosen side together in one piece. Reinsert four 4s there, strictly inside this segment and away from the first and last two digits of the piece.

This insertion is in the homogeneous part of the original side, away from the marked box. A repair cut is at a piece boundary; a repair lowering cannot have lowered a deep interior digit of this clean piece of length at least ten. Thus the insertion commutes with both strokes and recovers the original marked attack. The repaired piece is clean with unchanged label. This proves the containment. Since enlarging $R$ can only shrink its trap, induction proves all the conclusions of §6 without a cutoff. In particular a longer blocked word would have a blocked representative of the same label; neither exceptional active word has a longer representative.

== Playing the strategy

Bob starts with nonzero $x$. With active words, escape by a free move unless in the exception of §8. When Alice has a total outside $Gamma$, a free move returns Bob a nonzero total, and damage is answered by the indicated repair. Bob never has to play a free move from a damaged board. Protection persists. If play reaches only frozen words, $x=H T+J U$ and $H>=2$. By §2 a loss requires Bob due and $x=0$, impossible. Each exchange uses edges, so the strategy terminates.

== Offers before the exception

When Alice offers instead, Bob sweeps. A sweep from a clean word leaves clean pieces. For length at most five the pieces have length at most four. In the regular or single-interior-3 family only an end 2 can go; the new end drops to 2 or 3. In `224422` or `234432` the remainders are `3422` or `24432` up to reversal.

Bob now just maintains cleanness before Alice moves: sweep each offer, repair damage, otherwise take any free move if one exists. Thus no frozen chain exceeds four. An original lock can be lost only at the cost of at least one swept box, a frozen triple only at cost three. So $H>=3-F$ or $H>=2-floor(F/3)$, either sufficient by §2 for $F>=1$.

#pg(8, [The one exceptional total])

At $x=T+P$ the only possible active words when escape fails are $A=$ `233` and $W=$ `23432`, with labels $D$ and $T+P$. Thus there are evenly many $A$, oddly many $W$, an even number of frozen fours and an even number of frozen triples, at least two. Bob is due.

Call a word with no possible quiet cut _committed_. A lowering there is a _pass_. Up to reversal, the following lists every quiet move in the active words and their uncommitted descendants. Letters $B$ and $C$ denote the indicated types.

#block(fill:pale, inset: 8pt, width:100%)[
  #set text(size:10.6pt)
  #set par(spacing: 0.5em)
  $A$: split to `2` + `22` or lock to `223` or `232`.

  $W$: split to `22` + $A$ or lower to $B=$ `22432` or `23332`.

  $B$: split to `22` and a one-pass triple, lower to $C=$ `22332`, or commit to a two-pass five (`22422` or `23232`).

  $C$: split to `22` + `222` or commit to a one-pass five (`22232` or `22322`).
]

Let $p$ count remaining passes (sum of digit minus two over committed words), $r$ committed triples and fives together, and $a$ copies of $A$, all modulo two. Put $y=p+r+a mod 2$. No quiet move here adds a four.

== The parity finish

With no $B$ or $C$ and at most one committed five, Bob saves if $y=1$ on his turn or $0$ on Alice's. Pass, resolve an $A$, or split a $W$: each flips $y$. If Alice lowers a $W$ to a $B$, Bob splits that $B$ at once, toggling both $p$ and $r$ and preserving $y$ over the exchange. At the quiet ending $y=r$. If $r=1$, $k$ is odd; if $r=0$, Alice is due and $q>=2$ (with a five there must be at least three triples). Either way §2 saves Bob.

== Setting the parity

Pair the initial $A$'s. Until switching to the finish, copy any quiet move on one of these in its mate. These exchanges preserve $p,r$ modulo two; untouched pairs count normally at the switch. Bob lowers one $W$ to $B$. Before Alice moves maintain one $B$, no unpaired $A$, no committed five, and $p=r=$ parity of the remaining $W$'s, initially zero.

- Alice lowers another $W$: split the new $B$, toggling $p,r$.
- She passes or splits a $W$: commit the original $B$ to a two-pass five. Each move flips $y$; begin the finish with Alice due and $y=0$.
- She commits $B$ to a five: begin the finish with Bob due and $y=1$.
- She lowers $B$ to $C$: commit $C$ to a one-pass five. Begin with Alice due and $y=0$.
- She splits $B$: both $p,r$ toggle. If a $W$ remains, lower one to $B$ to restore the invariant. Otherwise $r=1$. Spend passes and keep copying paired $A$'s. When Bob needs a move but has no pass, $y=1$, so use the finish. If quiet play ends first, $k$ is odd.

#pagebreak()
= #text(fill:teal)[8 (continued).] Offers in the exception

The preceding strategies concern quiet moves. Alice can offer at any time, even in the middle of setting the parity. Bob sweeps the offer and every subsequent one. The rest of his task is to keep a second five from surviving.

== At most one five

Before any Alice turn there is at most one distinguished $B$, $C$ or committed five, apart from untouched $W$'s. In particular, when she lowers another $W$ during setup, the new $B$ is split before she moves again.

After the first offer, Bob sweeps each offer and uses the following priorities:

+ If the offer was in an ordinary $W$, immediately cut the remaining `2432` to `23` and `22` before touching any other word.
+ If Alice just lowered a $W$ to a new $B$, split that $B$ immediately.
+ Otherwise split a $W$ if available, or take any quiet move if one remains.

Only the distinguished word can end as a five, since any offer in a five leaves at most four boxes. Smaller words left by sweeps need not be among the types on the preceding page.

== The score after a sweep

Recall that $F>=1$ boxes swept by Bob suffice when $q=H-L>=3-F$. We have $L<=1$. For $F>=4$ the inequality holds at once. Each original frozen triple costs three boxes to destroy. Thus:

- For $F=3$ at least one original triple survives, so $q>=0$.
- For $F=2$ at least two survive, so $q>=1$.
- For $F=1$ at least two survive; we need only check $H=2$, $L=1$.

In this last case all original frozen fours survive. No quiet resolution in the list adds a four. The distinguished five survives, so the only possible source of a new four is a one-box offer in an ordinary $W$. Its sweep leaves `2432`, which Bob immediately cuts to `23` and `22`. Thus $J$ remains even and $k=H+J+L$ is odd; §2 with $G=-1$ saves Bob.

#panel[
  *Conclusion.* The exceptional case is safe. This proves the protected-position lemma, so §§3–4 give Bob a nonloss from the blank strip. The central divider gives Alice a nonloss by §1. The value of every blank $1 times 2m$ strip is therefore zero. #h(1fr) $square.filled$
]

== Scope

The computation verifies a strategy, not an exact classification of arbitrary strip positions. Shortening preserves the labels and the replies needed for the proof. It need not preserve game values.

== Contributions

Rahid Zaman selected the problem, supplied related work and proposed combining the XOR strategy with a defense against long chains. ChatGPT developed the preliminary reductions in _Even strips I–VII_. OpenAI Codex completed the proof, developed the odd-strip results, wrote the manuscript and implemented and ran the checks.

#pg("A", [Odd strips: the two possible scores])

Let $V(n)$ denote the optimal first-player margin on a blank strip of $n$ boxes. This appendix extends two parts of the even proof, with Alice and Bob exchanging roles in the label strategy.

#panel[
  *Theorem.* For every odd positive $n$,
  $ -1 <= V(n) <= 1. $
  Thus optimal play always ends one box apart. For odd $n<=41$, $V(n)=-1$. Sections A–D prove the uniform bounds. Sections E–F give the finite upper bound.
]

The upper bound $+1$ is immediate. Bob sweeps offers and keeps words of length at least four regular as in §3. The ending has only singles, pairs and triples. Alice's margin is then at most two by §2, hence at most one since it is odd.

== What Alice has to avoid

For the lower bound call a position safe if Alice can ensure a margin of at least $-1$. Alice sweeps every offer and never offers during quiet play. Let $F$ count boxes she has swept, so $G=F$, and let $X$ be the sum of the §5 labels. With a clean board she can always keep play clean before Bob moves: repair damage, sweep offers, otherwise take any free move. No frozen chain longer than four then survives.

Suppose $H>=1$ when $F=0$; this holds after a first lock. At an ending through length four, $s equiv n-F-H space (mod 2)$. By §2 there are only two possibilities for a margin below $-1$:

#align(center)[#table(columns: 5, stroke: none, inset: (x: 16pt, y: 5pt),
  fill: (_,y) => if calc.even(y) {pale},
  [$F$], [$H$], [$J$], [$t$], [$X$],
  [0], [1], [even], [even], [$T$],
  [1], [0], [odd], [even], [$U$],
)]

Indeed, even $k$ is safe. For odd $k$ the margin is $F+epsilon-v$. The only values above two for $v$ occur at $H=0,1$, giving four and three respectively. At $F=2,H=0$ the odd singleton count supplies the missing point. In both bad rows $s$ is even and $s+t+k$ is odd, so Alice is due to open.

Consequently any of the following suffices in a clean position: $F>=2$, or $F=1$ and a surviving lock, or $F=0$ and two locks. These *elementary exits* persist through later offers: destroying each lock costs at least one swept box.

== Shifting the target

In each of two situations define a shifted total $x$:
- *Frozen*: $F=0$ with a frozen `222` present; put $x=X+T$.
- *One point*: $F=1$; put $x=X+U$.

In either case we claim safety with $x!=0$ on Alice's turn or $x in.not Gamma$ on Bob's. The shifts place both bad endings at zero on Alice's turn. Section B proves the claim.

#pg("B", [The two shifted strategies])

The free changes and net repair changes of §6 are unaffected by a constant shift. The support test still works since both shifting bits are always included in the support. Thus Alice, now the defender, can give Bob totals outside $Gamma$ and receive nonzero totals back, with the same local repairs. Any Bob offer gives an elementary exit: destroying the frozen triple would cost three, and in the one-point case another offer brings $F$ to at least two. As before, the only obstacle is a blocked turn at $x=T+P$.

== Reducing the exception to one word

Outside the elementary exits there is precisely one frozen triple in the frozen case, none in the one-point case. The only active words are $A=$ `233` and $W=$ `23432`. Comparing the $D,P,U$ bits, there are evenly many $A$, oddly many $W$, and the frozen-four count is even in the frozen case and odd in the one-point case.

If any $A$ is present, Alice locks one and uses an elementary exit. Otherwise, if more than one $W$ remains, split one to `22` and $A$. Bob must split that $A$ or allow an elementary exit:

- If Bob splits another $W$, Alice locks an $A$.
- If he lowers a $W$, Alice splits the resulting $B$ of §8 into a pair and a lock.
- An offer or creation of a lock already suffices.

All other components were frozen. If Bob splits $A$, repeat the same procedure, even with an even number of $W$'s, until one remains. The frozen triples and fours have not changed. We have left the label strategy, so further checks on $x$ are unnecessary.

== Resolving the last five

Alice lowers the last $W$ to `22432`. Bob can split to a pair and a lock, lower to `22332` (Alice splits to a pair and a lock), or commit a five. An offer in this word leaves at most four boxes there; on an outside offer Alice splits the word to a pair and a lock. Such offers therefore also suffice. Once a five is committed, spend passes and sweep offers.

If the five is opened, the elementary exits apply to the resulting words of length at most four. If it survives along with all the original frozen triples and fours, $k$ is even: originally there was one triple and even $J$, or no triple and odd $J$. The score formula again gives at least $-1$.

If a frozen four was opened then $F>=4$ and $v<=5$ suffice. Losing the sole frozen triple costs three. When $F=3$, $H=0$ and $L=1$, the remaining number of boxes is even and the singleton count odd, so $F+epsilon-v>=-1$. This covers every branch of the blocked turn and proves the claim for both shifts.

#pg("C", [The first lock can still move])

Assume $F=0$ and a clean board with exactly one lock: `223` or `232` with $z=1$ lowering left, or `242` with $z=2$. As in the frozen case use $x=X+T$. At $z=0$ the lock is `222` and §B applies.

#panel[
  *Live-lock claim.* Define $A_0=A_1=\{0\}$ and $A_2=\{0,U\}$. Put $Gamma_0=Gamma$. For $z=1,2$ start $Gamma_z$ with
  $ {U+P} union {a+d : a in A_z, d in union.big_w M_w}, $
  then close under the repair traps of §6. Alice saves outside $A_z$ on her turn and outside $Gamma_z$ on Bob's.
]

Use induction on undrawn edges. If a second lock appears at any point we can use the corresponding elementary exit as soon as the board is clean.

== Bob's turn

An exterior free move avoids $A_z$ by construction, and damage has a repair returning Bob a total outside $Gamma_z$. Spending a move on the lock changes $x$ by $P$ and reduces $z$ by one. The resulting total is nonzero, as $P$ itself is a free change, so Alice is outside $A_(z-1)$.

Any offer suffices except possibly a one-box offer destroying the lock. Opening `223` gives two boxes, so the two possibilities are `232` becoming `22`, or `242` becoming `23`. Either way the new _unshifted_ label is $x+P$. Its one-point shift $x+P+U$ is nonzero because $U+P in Gamma_z$. Apply §B.

== Alice's turn

Alice can always spend a move on the lock unless $x+P in Gamma_(z-1)$. For the remaining candidates, test which active exterior words are blocked, using $"trap"(M_w,Gamma_z)$. If none of the actual words allows an escape, their combined support must cover $x$ after allowing for the frozen exterior words and the shifted lock.

There is no exterior triple lock. Thus the only bit to include automatically for frozen exterior words is $U$. The shifted lock supplies $P$ for $z=1$ and nothing for $z=2$. Applying the bit test of §6 gives:

#align(center)[#table(columns: 3, stroke: none, inset: (x: 18pt, y: 5pt),
  fill: (_,y) => if calc.even(y) {pale},
  [Lowerings $z$], [Size of $Gamma_z$], [Remaining candidates],
  [1], [1,091], [$\{0\}$],
  [2], [2,262], [$\{0,U\}$],
)]

The remaining candidates are exactly $A_z$. This calculation is in `odd.py`; §7 applies unchanged because the local moves and repairs are identical. Alice therefore has the required move in every claimed position.

#pg("D", [Opening on an odd strip])

For $n=1$ Alice loses by one. Otherwise she draws the first divider, isolating a single `3` and leaving a regular even word with ends 3 and 4. Recall that $Q$ counts modulo two the odd exterior words of length at least three.

Before Bob moves Alice keeps $Q=0$ and no locks, allowing short words, regular even words with arbitrary ends, regular odd words of length at least three with at most one end 2, and `233`. While any end 4 survives, require also that all nonsingleton words be even. Only one end 4 is left after Alice's opening, and no new one can appear.

Bob's first offer can always be swept; keep lengths at least four regular thereafter, so $J=0$ and Alice is safe by §2 with $G>=1$. An ending without any lock or offer has $H=J=0$ and gives Alice $-1$.

== Repairing a lowering

In an even regular word cut next to the lowered interior digit at the unique even cut index there (count boxes to the left). Both pieces are even and have length at least two. For an interior lowering in odd length at least five, orient with right end 3. Cut before the lowered position except at position two, where one cuts after it. Any newly created end 2 on a long piece belongs to a word ending in 3. After a second end 2 on such an odd word, cut after box two. These repairs preserve $Q$. When Bob produces `333` from `343`, lower it to `233`.

== Cuts and free turns

A cut creates an end 3 on each nonsingleton piece of a regular word. When Bob's stroke leaves $Q=1$ without a lock, isolate an end of an odd word of length at least three; this is also possible on `233`. That restores $Q=0$. While an end 4 was present, a single odd nonsingleton can only have arisen by splitting an even word into a singleton and an odd word. The reply restores the even-length requirement too.

With $Q=0$, first lower any remaining end 4. This includes the case in which Bob just made two odd nonsingletons. Otherwise cut after box two in a regular word of length at least four, lower `343` to `243` or `243` to `233`, or play a short quiet stroke.

If none is possible, only `2`, `22` and an even number $d$ of `233` remain. At this Alice turn there are evenly many `22`s: only they have odd edge count, and $3n+1$ was even. For $d>0$ Alice locks one `233` and resolves the rest. A second lock suffices. If precisely one survives without offers then $d-1$ splits have added an odd number of pairs, also safe. After any offer $J=0$ here.

== When Bob creates the first lock

It comes from `243` or `233`, giving exactly the live types of §C, and cannot occur with an end 4 remaining. Removing one odd exterior word gives $Q=1$. The projection in §5 still reads $Q$: regular even words with both ends 2 contribute zero to it. Thus $x=X+T$ is neither zero nor $U$. Alice invokes §C, proving $V(n)>=-1$.

#pg("E", [A second approach: counting locks])

There is another way to control the endgame, without any XOR. This time we bound the number of triples by a function of the initial width.

#panel[
  *Lock bound.* From any blank strip Bob can sweep every early offer, make none himself, and ensure that the quiet ending has nothing longer than three and at most $floor((n+5)/16)$ triples. A modification gives Bob a win for odd $n<=41$.
]

== A price for regular words

Bob keeps all words of length at least three regular, setting aside any `242` as a lock. This can only be lowered to `232` then `222` in quiet play. It is no longer priced as exterior material. The price of a collection of exterior words is the sum of their prices.

Singles and pairs cost zero. For any other regular exterior word of length $m$, find the offset $b$ from its end digits and the parity of $m$:

#align(center)[#table(columns: 7, stroke: none, inset: (x: 12pt, y: 5pt),
  fill: (_,y) => if calc.even(y) {pale},
  [Ends], [`22`], [`23`], [`24`], [`33`], [`34`], [`44`],
  [Even], [2], [0], [0], [$-2$], [$-2$], [$-2$],
  [Odd], [7], [5], [1], [3], [$-1$], [$-1$],
)]

The price is $floor((m+b)/8)$, raised to at least two if the length is odd and both ends are 2. In particular increasing length by eight adds one unit whenever $m>=8$ and the end digits are unchanged.

== The three inequalities

+ *Free turn.* In any nonfrozen exterior word of price $c$, Bob has a quiet move creating no lock and leaving exterior price at most $max(0,c-1)$.
+ *Reply.* After any Alice stroke in that word, first sweep any offer. Either count the pieces at cost at most $c$ with a new lock charged *one*, or make a quiet reply in those pieces leaving cost at most $c$ with a new lock charged *two*. Allow at most one new lock in either case. This rule also holds for frozen singles and pairs after sweeping.
+ *Opening.* Every first stroke on a blank strip has a quiet Bob reply without a lock and with total price at most $C=max(0,floor((n-3)/8))$.

All three rules require the final exterior to be regular. The first two are immediate for singles and pairs. The code in `price.py` verifies the three inequalities through length 48. It tries individual private strokes and cuts, peeling every exposed arm, and checks costs against the displayed formula. The next page proves why these local inequalities suffice for arbitrary lengths.

#pg("F", [Paying for two locks])

== Extending the inequalities

For length $m>=49$, shorten the regular word by eight interior 4s. A free move in the shorter word has a piece of length at least eight. Restore the eight 4s inside its longest piece. This preserves the stroke and adds one unit to the price, just as for the source word. The shorter source has positive price, so the strict reduction lifts.

For the reply rule, first fix Alice's stroke. At most two adjacent boxes are affected, counting any sweep of an offered end 2 and the next lowered digit. On one side there are at least 24 untouched boxes. Omit eight interior 4s there. A Bob reply, if needed, makes at most one cut; hence at least eight consecutive boxes of the shortened side lie together in one output piece. Reinsert the eight 4s inside that segment, away from its boundaries. The omitted block can slide within the run of 4s because the shorter word and Alice's stroke do not change. The resulting piece is regular; a lowering by Bob cannot have occurred deep inside it, and a cut is at a boundary. This lifts both strokes with just one more unit of total cost. The same argument lifts the opening rule, where Bob's reply is mandatory. The opening allowance too increases by one. Induction proves the three inequalities.

== Charging for locks

Let $K=ceil(C/2)=floor((n+5)/16)$. After Bob plays, maintain exterior price plus twice the number of locks _ever_ set aside at most $2K$. Use the second rule on Alice's strokes. If no reply was used, Bob has a free turn: reduce a positive price by the first rule, or play in a zero-price word or a lock when needed. This supplies the second unit for a lock charged just one. If the exterior already costs zero, the inequality is automatic: a one-unit charge was impossible with $K$ previous locks. A stroke on a lock spends a lowering or offers boxes, leaving only short material after a sweep, and gives Bob a free turn.

In this strategy Bob never offers. An exterior word of length at least three cannot freeze: its interior still contains a 4. Hence at most $K$ triples and nothing longer survive.

== Winning the odd strips through 41

Here $K<=2$. Modify the preceding strategy only if two locks have been created. A second lock leaves exterior cost zero forever, after any required price reduction. If both locks survive, Bob gives away an end box of the second `242` on his first free turn with zero exterior cost, before any optional quiet move. If Alice lowers it to `232`, Bob immediately has such a turn. While a repair is required the lock is untouched; the ending cannot arrive first. If Alice breaks either lock no donation is needed. By §1 she may be assumed to take the offered box, leaving a zero-price pair.

At most one triple and nothing longer survives. If $G<=0$, §2 and odd margin give a Bob win. If $G=1$, Alice gave nothing back, so one triple survives and the remaining size is even. Hence $s$ is odd; Alice gets $1-3+1=-1$. Together with §D this proves $V(n)=-1$ on the indicated range. #h(1fr) $square.filled$

#pg("G", [What Bob cannot prevent])

The price bound also answers a question about the shape of the ending. There is an exact companion result for a game with a different objective: both players must make quiet moves until none remain. Alice maximizes, and Bob minimizes, the indicated statistic at this stopping time. No offers are permitted in this auxiliary game.

#panel[
  *Packing theorem.* The minimax number of pairs of consecutive undrawn dividers that can be selected without reusing a divider is exactly
  $ K = floor((n+5)/16). $
  Equivalently, a frozen chain of length $b$ contributes $floor((b-1)/2)$. Pairs may touch the same box. The upper bound is §§E–F without the donation.
]

== Overlapping windows

For $K>0$ take an initial window of 11 boxes followed by $K-1$ windows of 17 boxes, each sharing precisely its first box with the last box of the preceding window. This uses $11+16(K-1)=16K-5$ boxes. Flag both ends of each window. A flag stays on its box when words split.

Project play onto each window, treating edges leading outside it as private but retaining the true degrees. A global quiet stroke is quiet in each window that it affects. Conversely Alice can perform any local quiet stroke globally. To lower a digit above 2 she can always choose a truly private edge since at most two edges are shared. A divider is internal to at most one window. Thus an extra effect in a neighboring window can only be a lowering at a flagged end.

== Assigning an integer potential

Use oriented words. Allow every word through length seven. In longer words allow all interiors made of 4s with at most one exception: a 3 anywhere, or a 2 next to an end. Add the word potentials within and across windows.

Words of length at most two have value zero. A word of length at least three with no possible quiet cut has *secured* value two: its adjacent dividers will remain undrawn, since further quiet moves only lower digits. Otherwise assign the minimum of the following upper bounds recursively on remaining edges:

+ The largest even integer at most the greatest child sum attainable by one quiet move staying in the class.
+ For each quiet move staying in the class, the resulting sum plus one.
+ For each quiet move leaving the class, the greatest sum attainable by one immediate quiet reply in its pieces restoring the class.
+ For each private lowering at a flagged end, the child value itself.

Use zero for an empty maximum. A flagged lowering preserves the class. Rule 4 means that an extra effect in a neighboring window never decreases its potential. The other rules control play in the main window.

#pg("H", [Forcing long chains])

The checker `windows.py` gives values one and two for the flagged blank windows of lengths 11 and 17, respectively. Thus the initial sum is $2K-1$. Words of zero value and their descendants may be ignored, and secured words need no further play to assure their value.

== Moving from an odd total to an even one

On Alice's turn maintain a sum at least $2K-1$. If already at least $2K$ is secured, she is done. Otherwise some positive unsecured word exists. When the total is odd, choose an odd-valued word; if it is even, choose any positive unsecured word. By rule 1, Alice can reach at least $2K$: an odd value can be increased and an even one maintained. Every secondary effect is harmless by rule 4.

Bob can lower the total by at most one by rule 2, or else Alice can repair his move immediately by rule 3 and return him at least $2K$. Again, every secondary effect, including during a repair, is harmless. Moves outside the tracked words require no repair. At termination all surviving values are secured and even. Each two units give a pair of consecutive dividers, and different windows share no divider. This proves the packing theorem.

== Counting distinct chains

What if Alice wants distinct chains of length at least three? Several selected pairs could lie in one long chain. Write $N(n)$ for the minimax count with this objective. Then
$ floor((n+7)/18) <= N(n) <= floor((n+5)/16). $

For the lower bound use $k=floor((n+7)/18)$ windows if $k>0$: first 11 boxes, then $k-1$ consecutive windows of 18, now without overlap. Replace the flags by a mark on the first box of each later window, lasting until the divider to its left is drawn. A marked word cannot count as secured: give it zero rather than two when no cut is possible. Its mark stays on the left piece of any split.

Replace rule 4 by the bound for lowering the marked digit _and clearing the mark_. This models a crossing cut in the right window. Hence a crossing cut can damage only the left window. The usual rule 2 still applies to a private lowering that leaves the mark in place. For her own lowerings Alice can avoid crossing edges. The checker gives values one and two for the unmarked 11 and marked 18. The same argument secures $k$ unmarked local chains. They belong to distinct global chains: a chain extending from an earlier window into a later one necessarily contains the later window's still-marked first box.

#panel[
  *Consequence for the odd problem.* At width 43, three divider pairs can already be forced; they must lie in three different chains if chains of five or more are excluded. From width 47 even unrestricted quiet play cannot keep the long-chain count below three. This limits the two-lock strategy, not Bob's chances in the scoring game.
]
