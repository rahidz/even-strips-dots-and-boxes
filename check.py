"""Finite part of the even-strip proof. Standard Python 3.10+, no input."""
from collections import defaultdict
from itertools import product

LIMIT = 48
EXTRA = {"22442", "23432", "24423", "224422", "234432"}


def canonical(w):
    return min(w, w[::-1])


def clean(w):
    return w[0] != '4' and w[-1] != '4' and (
        len(w) <= 4 or canonical(w) in EXTRA or
        (w[1] in '34' and not w[2:-1].strip('4')) or
        (w[-2] in '34' and not w[1:-2].strip('4')))


def alphabet():
    for n in range(1, 5):
        for digits in product('234', repeat=n):
            yield ''.join(digits)
    yield from EXTRA
    for n in range(5, LIMIT + 1):
        for a, b, c in product('23', '23', '34'):
            yield a + c + '4' * (n - 3) + b


WORDS = {canonical(w) for w in alphabet() if clean(w)}
EXCEPTIONS = {
    w: tuple(value.split())
    for value, row in [
        ('', '2 22'),
        ('3', '23 2442 224422'),
        ('T', '222 242 323 23442 24423'),
        ('T 3', '223 232 22442 23432 24442'),
        ('U', '2222 2242 2323 3223'),
        ('U 3', '2223 2232 2423'),
        ('2233', '3243'),
        ('2233 3', '2243 3233'),
        ('2332 3', '2342'),
        ('233', '2444442'),
        ('233 3', '243 333 24433'),
    ] for w in row.split()
}
NAMES = ['T', 'U'] + sorted(w for w in WORDS - EXCEPTIONS.keys() if len(w) <= 12)
BIT = {w: 1 << i for i, w in enumerate(NAMES)}


def label(w):
    w = canonical(w)
    if len(w) > 12:
        w = w[:2] + '4' * (5 + (len(w) - 9) % 4) + w[-2:]
    return sum(BIT[i] for i in EXCEPTIONS.get(w, (w,)))


def moves(w):
    for i, c in enumerate(w):
        if c == '2':
            continue
        t = str(int(c) - 1)
        yield (w[:i] + t + w[i+1:],)
        if i and w[i-1] != '2':
            yield w[:i-1] + str(int(w[i-1]) - 1), t + w[i+1:]


def change(w, pieces):
    x = label(w)
    for piece in pieces:
        x ^= label(piece)
    return x


def local_tables():
    free, repairs = {}, set()
    for w in WORDS:
        free[w] = set()
        for pieces in moves(w):
            if all(map(clean, pieces)):
                free[w].add(change(w, pieces))
            else:
                damaged, = pieces
                replies = frozenset(change(w, p) for p in moves(damaged) if all(map(clean, p)))
                assert replies, (w, damaged)
                if 0 not in replies:
                    repairs.add(replies)
    assert {w for w in WORDS if not free[w]} == {'2', '22', '222', '2222'}
    return free, repairs


def trapped(deltas, danger):
    """All x for which every allowed translation leads to danger."""
    first, *rest = deltas
    return {y ^ first for y in danger if all(y ^ first ^ d in danger for d in rest)}


def closure(seed, repairs):
    danger = set(seed)
    while True:
        previous = len(danger)
        for replies in repairs:
            danger.update(trapped(replies, danger))
        if len(danger) == previous:
            return danger


def main():
    free, repairs = local_tables()
    differences = set.union(*free.values())
    print(f'{len(WORDS)} words, {len(BIT)} bits, {len(differences)} move differences')
    danger = closure(differences, repairs)
    print(f'{len(danger)} danger labels')

    blocked = defaultdict(set)
    for w, moveset in free.items():
        if moveset:
            for x in trapped(moveset, danger):
                if x:
                    blocked[x].add(w)
    # Every set bit of the total must come from at least one actual word.
    possible = {}
    for x, words in blocked.items():
        support = BIT['T'] | BIT['U']
        for w in words:
            support |= label(w)
        if not x & ~support:
            possible[x] = words
    print(f'{len(blocked)} nonzero labels blocking some word; {len(possible)} survive support')
    assert possible == {BIT['T'] ^ BIT['3']: {'233', '23432'}}, possible
    print('Only exception: T + 3; active words 233, 23432.')


if __name__ == '__main__':
    if not __debug__:
        raise SystemExit('Run without -O.')
    main()
