"""Appendix C: the two live-lock tests for the odd lower bound."""
from check import BIT, closure, label, local_tables, trapped

if not __debug__:
    raise SystemExit('Run without -O.')

P, U = BIT['3'], BIT['U']
free, repairs = local_tables()
differences = set.union(*free.values())
assert P in differences
danger = closure(differences, repairs)

for z, forbidden in [(1, {0}), (2, {0, U})]:
    # Spending one move on the lock escapes unless x + P was dangerous.
    support = {y ^ P: U | (P if z == 1 else 0) for y in danger}
    seed = {U ^ P} | {d ^ x for d in differences for x in forbidden}
    danger = closure(seed, repairs)
    for w, changes in free.items():
        locked = len(w) == 3 and all('2' in w[i:i+2] for i in (0, 1))
        if changes and not locked:
            for x in trapped(changes, danger) & support.keys():
                support[x] |= label(w)
    possible = {x for x, mask in support.items() if not x & ~mask}
    assert possible == forbidden, possible
    print(f'{z} spare(s): {len(danger)} danger labels; candidates 0' +
          (', U' if U in possible else ''))
