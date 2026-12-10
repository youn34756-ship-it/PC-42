"""Exact rational evaluation of plane-wave Lorentz-group graph observables.

Python 3 standard library only. A(u)=[[p(u),q(u)],[q(u),-p(u)]].
The returned value is one point of the full graph observable, not a finite
complete invariant for arbitrary smooth profiles.
"""
from fractions import Fraction as F
from itertools import product


def lorentz(a, b):
    """Matrix in order (t,x,y,z) inducing zeta -> a*zeta+b on the celestial sphere."""
    a, b = F(a), F(b)
    if a == 0:
        raise ValueError('a must be nonzero')
    c = abs(a)
    return (( (a*a+b*b+1)/(2*c), a*b/c, F(0), (a*a-b*b-1)/(2*c)),
            (b/c, a/c, F(0), -b/c),
            (F(0), F(0), a/c, F(0)),
            ((a*a+b*b-1)/(2*c), a*b/c, F(0), (a*a-b*b+1)/(2*c)))


def mm(A, B):
    return tuple(tuple(sum(x*y for x,y in zip(row,col)) for col in zip(*B)) for row in A)


def tr(A):
    return tuple(zip(*A))


def kernel(profile, u, v):
    p,q = profile(u)
    r,s = profile(v)
    return p*r+q*s


def observable(profile, a, b, r):
    """One exactly evaluable ordinate of the closed graph O_A."""
    a,b,r = F(a),F(b),F(r)
    if not a:
        raise ValueError('a must be nonzero')
    return a**4 * kernel(profile, b, b+a*r)


def wave1(u):
    return 1+u*u, u


def wave2(u):
    # Affine u -> 2u+1, scale by 4, and rotate the polarization pair by 90 deg.
    p,q = wave1(2*u+1)
    return -4*q, 4*p


def wave3(u):
    return 1+u*u, 0*u


def minkowski(u):
    return 0*u,0*u


def gram_det(profile,u,v):
    return kernel(profile,u,u)*kernel(profile,v,v)-kernel(profile,u,v)**2


def main():
    eta = tuple(tuple(F(-1 if i==0 else 1) if i==j else F(0) for j in range(4)) for i in range(4))
    pairs = [(F(a),F(b)) for a,b in product([-2,-1,F(1,2),1,2],[-2,0,1,F(1,3)])]
    for a,b in pairs:
        L = lorentz(a,b)
        assert mm(mm(tr(L),eta),L)==eta and L[0][0]>=1
        # Check proper determinant directly via an exact elimination.
        rows = [list(row) for row in L]
        det = F(1)
        for i in range(4):
            j = next(j for j in range(i,4) if rows[j][i])
            if i!=j: rows[i],rows[j] = rows[j],rows[i]; det = -det
            p = rows[i][i]; det *= p
            for k in range(i+1,4):
                ratio=rows[k][i]/p
                rows[k] = [x-ratio*y for x,y in zip(rows[k],rows[i])]
        assert det==1
        for c,d in pairs:
            assert mm(L,lorentz(c,d)) == lorentz(a*c,b+a*d)
    assert gram_det(wave1,F(0),F(1))==1
    assert gram_det(wave3,F(0),F(1))==0
    for (a,b),r in product(pairs,[-2,F(1,2),0,1,3]):
        # O_2(h,r) = O_1(ell*h,r), ell=(2,1), exact.
        assert observable(wave2,a,b,r)==observable(wave1,2*a,2*b+1,r)
    print('20 exact Lorentz matrices, 400 group-product tests, 100 graph-covariance tests: PASS')
    print('L(2,1) in (t,x,y,z):')
    for row in lorentz(2,1): print('  '+', '.join(str(x) for x in row))
    print('r | wave 1 at (2,1) | wave 2 at (1,0) | wave 3 at (1,0) | Minkowski')
    for r in [-1,0,1,2]:
        print(f'{r:2} | {str(observable(wave1,2,1,r)):>8} | {str(observable(wave2,1,0,r)):>8} | {str(observable(wave3,1,0,r)):>8} | {observable(minkowski,1,0,r)}')
    print('Gram determinant at (0,1): wave 1 =',gram_det(wave1,F(0),F(1)), '; wave 3 =',gram_det(wave3,F(0),F(1)))
    print('The exact equivalence/non-equivalence is proved algebraically; finite samples alone do not decide general isometry.')

if __name__=='__main__':
    main()
