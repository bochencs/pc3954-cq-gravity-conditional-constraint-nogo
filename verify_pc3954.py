"""Exact checks of the Maxwell preparations and momentum obstruction.

These finite identities complement the analytic proof. No sampling or
floating-point tolerances are needed. Run with python3 -I -B.
"""
from fractions import Fraction as Q
from itertools import product
from math import isqrt


def require(test):
    if not test:
        raise ArithmeticError("identity failed")


def packet(m):
    """Check the flux law and its overlap with unit translations of the labels."""
    j = isqrt(m)
    e = Q(7, 5)
    hsq = 2 * e / (m * m + j * (j + 1))
    width = 2 * j + 1
    mean = Q(sum(range(-j, j + 1)), width)
    variance = Q(sum(n*n for n in range(-j, j + 1)), width)
    require(mean == 0 and 3 * variance == j * (j + 1))
    require(hsq * (m*m + 3*variance) / 2 == e)
    labels = set(range(-j, j+1))
    for shift in (0, 1, -2, 5):
        overlap = sum(n + shift in labels for n in labels)
        require(overlap == max(0, width - abs(shift)))
    if m <= 16:
        for i in (0, 1):
            cube = list(product(labels, repeat=3))
            norms = [sum((n + m * (a == i))**2 for a, n in enumerate(v))
                     for v in cube]
            require(hsq * sum(norms) / (2 * len(cube)) == e)


def oscillator():
    """Gaussian conjugation in units with frequency and action equal to one.

    After removing the Gaussian, the Hamiltonian is 1 + x.d - Laplacian/2.
    Complex integer coefficients are pairs of rational numbers.
    """
    def add(out, a, b, c):
        key = (a, b)
        if c != (0, 0):
            u, v = out.get(key, (0, 0))
            out[key] = (u+c[0], v+c[1])
            if out[key] == (0, 0):
                del out[key]

    for s in (-1, 1):
        wave = {(1, 0): (1, 0), (0, 1): (0, -s)}
        h, p = {}, {}
        for (a, b), (u, v) in wave.items():
            add(h, a, b, ((1+a+b)*u, (1+a+b)*v))
            for da, db, n in ((2, 0, a), (0, 2, b)):
                w = Q(-n*(n-1), 2)
                add(h, a-da, b-db, (w*u, w*v))
            add(p, a-1, b+1, (a*v, -a*u))
            add(p, a+1, b-1, (-b*v, b*u))
        require(h == {k: (2*u, 2*v) for k, (u, v) in wave.items()})
        require(p == {k: (s*u, s*v) for k, (u, v) in wave.items()})


def adm():
    """Check the flat diagonal data and the volume-preserving first variation."""
    pi = (1, 2, 3)
    b = (1, -1, 0)
    require(sum(b) == 0)
    require(sum(x*x for x in pi) - Q(sum(pi)**2, 2) == -4)
    slope = 2 * sum(x*x*y for x, y in zip(pi, b))
    slope -= sum(pi)*sum(x*y for x, y in zip(pi, b))
    require(slope == 0)
    for e in (Q(1, 3), Q(2), Q(37, 11)):
        for p in (Q(1, 19), Q(5, 7)):
            for vacuum in (Q(-1, 31), Q(0), Q(1, 43)):
                sigma_sq = (e + p + vacuum) / 4
                require(sigma_sq > 0 and -4*sigma_sq + e + p + vacuum == 0)
            rates = tuple(-slope * (e / 4) - e * b[i] for i in (0, 1))
            require(rates == (-e, e) and rates[0] != rates[1])


def crossed():
    """Check equality of linear forms on a basis and the spectral bound."""
    for p in (Q(3, 2), Q(1, 19), Q(1, 10**30)):
        for n in range(-12, 13):
            x = p*n
            require(abs(x) <= x*x/p)
        for j in range(8):
            u, v, w, z, a, b, c, d = (Q(int(i == j)) for i in range(8))
            # Positive branches u,v and negative branches w,z.
            first = p*(u-z) + a+d
            second = p*(v-w) + b+c
            difference = (u+w)/2 - (v+z)/2
            require(first-second == 2*p*difference + (a+d)-(b+c))
        for eps, t in product((Q(1, 97), Q(1, 7)), (Q(1, 100), Q(1, 5))):
            law = [(1-t, eps, 0, 0), (t/3, -eps, -1, 2*p),
                   (2*t/3, eps/3, 2, -3*p)]
            require(sum(weight for weight, *_ in law) == 1)
            remainder = sum(weight*f*(g+x) for weight, f, g, x in law)/t
            cost = sum(weight*(abs(g)+abs(x)) for weight, _, g, x in law)/t
            require(abs(remainder) <= eps * cost)


def main():
    for m in (1, 2, 3, 4, 7, 9, 16, 51, 121, 999, 123456):
        packet(m)
    oscillator()
    adm()
    crossed()
    print("PASS  exact packet, photon, ADM, spectral and crossed-constraint checks")


if __name__ == "__main__":
    main()
