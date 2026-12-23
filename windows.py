"""Appendices G–H: finite windows for the quiet-game lower bound."""
from functools import cache

from check import moves


def valid(w):
    return (len(w) <= 7 or w[1:-1].strip('4') in ('', '3')
            or not w[2:-1].strip('4') or not w[1:-2].strip('4'))


def replies(pieces):
    for i, w in enumerate(pieces):
        for p in moves(w):
            yield pieces[:i] + p + pieces[i+1:]


def total(pieces, left, right):
    return sum(value(w, left and i == 0, right and i == len(pieces) - 1)
               for i, w in enumerate(pieces))


@cache
def value(w, left, right):
    if len(w) < 3:
        return 0
    if all('2' in w[i:i+2] for i in range(len(w) - 1)):
        return 0 if left == 'marked' else 2
    best = 0
    bounds = []
    for p in moves(w):
        if all(map(valid, p)):
            child = total(p, left, right)
            best = max(best, child)
            bounds.append(child + 1)
            if len(p) == 1:
                u, = p
                if left == 'marked' and w[0] != u[0]:
                    # A crossing cut also clears the mark in the right window.
                    bounds.append(value(u, False, right))
                elif (left and w[0] != u[0]) or (right and w[-1] != u[-1]):
                    bounds.append(child)
        else:
            bounds.append(max((total(q, left, right) for q in replies(p)
                               if all(map(valid, q))), default=0))
    return min(2 * (best // 2), min(bounds))


if __name__ == '__main__':
    if not __debug__:
        raise SystemExit('Run without -O.')
    for n, left, right, expected in [(11, True, True, 1), (17, True, True, 2),
                                     (11, False, False, 1), (18, 'marked', False, 2)]:
        score = value('4' * n, left, right)
        assert score == expected, (n, left, right, score)
        print(f'Window of {n} boxes ({left}, {right}): potential {score}')
