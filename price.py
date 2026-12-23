"""Appendix E: all-width control of the number of triple locks."""
from functools import cache
from itertools import combinations_with_replacement
from math import inf

OFFSETS = {
    # Endpoint pair: (even length, odd length)
    "22": (2, 7), "23": (0, 5), "24": (0, 1),
    "33": (-2, 3), "34": (-2, -1), "44": (-2, -1),
}


def lower(c):
    return str(int(c) - 1)


def sweep(w):
    if w.endswith('1'):
        w = w[::-1]
    if not w.startswith('1'):
        return w
    i = 1
    while i < len(w) and w[i] == '2':
        i += 1
    return '' if i == len(w) else lower(w[i]) + w[i+1:]


def strokes(w):
    """All legal one-edge strokes in a quiet word, before sweeps."""
    for i, c in enumerate(w):
        if int(c) > (i > 0) + (i + 1 < len(w)):
            yield (w[:i] + lower(c) + w[i+1:],)
        if i:
            yield w[:i-1] + lower(w[i-1]), lower(c) + w[i+1:]


def children(w, quiet):
    for pieces in strokes(w):
        if quiet and any('1' in piece for piece in pieces):
            continue
        yield tuple(min(v, v[::-1]) for piece in pieces if (v := sweep(piece)))


def repairs(p):
    for j, part in enumerate(p):
        for r in children(part, True):
            yield p[:j] + r + p[j+1:]


@cache
def price(w):
    n = len(w)
    if n <= 2:
        return 0
    if w[1:-1].strip('4') or w == '242':
        return inf
    ends = w[0] + w[-1]  # All children are in canonical orientation.
    c = (n + OFFSETS[ends][n % 2]) // 8
    return max(2, c) if n % 2 and ends == '22' else c


def cost(pieces, charge):
    locks = pieces.count('242')
    if locks > 1 or (locks and not charge):
        return inf
    return locks * charge + sum(price(w) for w in pieces if w != '242')


def verify(w):
    c = price(w)
    assert any(cost(p, 0) <= max(0, c - 1) for p in children(w, True)), w
    for p in children(w, False):
        if cost(p, 1) > c:
            assert any(cost(q, 2) <= c for q in repairs(p)), (w, p)


if __name__ == '__main__':
    if not __debug__:
        raise SystemExit('Run without -O.')
    for n in range(1, 49):
        if n >= 3:
            for a, b in combinations_with_replacement('234', 2):
                w = a + '4' * (n - 2) + b
                if w != '242':
                    verify(w)
        budget = max(min(cost(q, 0) for q in repairs(p))
                     for p in children('4' * n, True))
        assert budget <= max(0, (n - 3) // 8), (n, budget)
    print('All price and opening inequalities hold through length 48.')
