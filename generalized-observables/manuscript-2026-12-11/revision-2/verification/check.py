"""Finite exact checks of the shift reduction and plane-wave algebra.
These regressions do not decide whether an arbitrary machine is total.
"""
import itertools
import sympy as sp

def s(j):
    """Concatenate all binary words by length then lexicographic order."""
    if j < 0:
        return 0
    L = 1
    while j >= L * (1 << L):
        j -= L * (1 << L)
        L += 1
    w, pos = divmod(j, L)
    return (w >> (L - 1 - pos)) & 1

def occurrence(word):
    L = len(word)
    value = 0
    for digit in word:
        value = 2 * value + digit
    return sum(l * (1 << l) for l in range(1, L)) + L * value

def stages(events, nmax):
    k = 0
    frozen = {0: s(0)}
    shifts = [k]
    for n in range(1, nmax+1):
        if events(n):
            w = [1] + [frozen[j] for j in range(-n+1,n)] + [0]
            k = occurrence(w) + n
        assert all(s(j+k)==bit for j, bit in frozen.items())
        frozen[-n], frozen[n] = s(-n+k), s(n+k)
        if events(n):
            assert frozen[-n] == 1
        shifts.append(k)
    return frozen, shifts

count = 0
for L in range(1, 9):
    for word in itertools.product((0,1), repeat=L):
        i = occurrence(word)
        assert tuple(s(i+j) for j in range(L)) == word
        count += 1
print('Explicit universal-sequence occurrence tests:', count)
for events in [set(), {1}, {2,5,8}, {1,2,3,6,12}]:
    frozen, shifts = stages(events.__contains__, 32)
    k = shifts[-1]
    assert all(s(j+k)==val for j,val in frozen.items())
    assert all(shifts[n]==k for n in range(max(events,default=0),33))
    print('Finite schedule', sorted(events), 'central 65 bits = one shift, verified.')
frozen, shifts = stages(lambda n: n%2 == 0, 48)
assert all(frozen[-n] == 1 for n in range(2,49,2))
print('Infinite-event example: first 24 forced negative-index ones verified (finite prefix only).')

# At an integer m, write u=m+z and S(m+z)=bit+O(z^2).
z, bit, c2, c3, eps = sp.symbols('z bit c2 c3 eps', real=True)
expr = 1 + eps*sp.sin(sp.pi*z)**2*(2+sp.sin(2*sp.pi*z)+bit+c2*z*z+c3*z**3)
coeff = sp.series(expr,z,0,4).removeO().expand()
assert coeff.coeff(z,0) == 1
assert sp.simplify(2*coeff.coeff(z,2)-2*eps*sp.pi**2*(2+bit)) == 0
assert sp.simplify(6*coeff.coeff(z,3)-12*eps*sp.pi**3) == 0
# Each cardinal basis function has the stated value and derivative.
for j in range(-5,6):
    term = (sp.sin(sp.pi*(z-j))/(sp.pi*(z-j)))**2
    assert sp.limit(term,z,0) == (1 if j==0 else 0)
    assert sp.limit(sp.diff(term,z),z,0) == 0
print('Cardinal interpolation integer values and first derivatives: 11 exact tests.')
print('Profile markers: p(m)=1; p_second(m)=2 eps pi^2 (2+bit); p_third(m)=12 eps pi^3.')

# Direct differential-geometric verification for an arbitrary profile p(u).
u,v,x,y = sp.symbols('u v x y',real=True)
q = (u,v,x,y)
p = sp.Function('p')(u)
H=p*(x*x-y*y)
g = sp.Matrix([[H,1,0,0],[1,0,0,0],[0,0,1,0],[0,0,0,1]])
gi=g.inv()
assert g.det()==-1
G=[[[sp.simplify(sum(gi[a,d]*(sp.diff(g[d,c],q[b])+sp.diff(g[d,b],q[c])-sp.diff(g[b,c],q[d]))/2 for d in range(4))) for c in range(4)] for b in range(4)] for a in range(4)]
# R^a_{b c d} = partial_c Gamma^a_{d b} - partial_d Gamma^a_{c b} + ...
R=[[[[sp.simplify(sp.diff(G[a][d][b],q[c])-sp.diff(G[a][c][b],q[d])+sum(G[a][c][l]*G[l][d][b]-G[a][d][l]*G[l][c][b] for l in range(4))) for d in range(4)] for c in range(4)] for b in range(4)] for a in range(4)]
ric=sp.Matrix(4,4,lambda b,d:sp.simplify(sum(R[a][b][a][d] for a in range(4))))
assert ric==sp.zeros(4)
def r(a,b,c,d): return sp.simplify(sum(g[a,l]*R[l][b][c][d] for l in range(4)))
assert r(0,2,0,2)==-p
assert r(0,3,0,3)==p
nz = [(a,b,c,d) for a,b,c,d in itertools.product(range(4),repeat=4) if r(a,b,c,d)!=0]
assert len(nz)==8
assert all(G[a][b][1]==0 for a,b in itertools.product(range(4),repeat=2))
assert all(G[0][b][c]==0 for b,c in itertools.product(range(4),repeat=2))
assert G[2][0][0]==-p*x and G[3][0][0]==p*y
print('Generic metric: determinant -1; all 16 Ricci entries vanish; 8 nonzero curvature entries.')
print('R_uxux = -p(u); R_uyuy = p(u); partial_v parallel; transverse geodesic equations linear.')
# Exact coordinate rescaling: (u,v,x,y)->(a u+b,v/a,x,y).
a,b=sp.symbols('a b',real=True, nonzero=True)
F=sp.Matrix([a*u+b,v/a,x,y]); J=F.jacobian(q)
qprofile=sp.Function('Q')(u)
target=g.subs(p,qprofile).subs(u,a*u+b)
expected=g.subs(p,a*a*sp.Function('Q')(a*u+b))
assert sp.simplify(J.T*target*J-expected)==sp.zeros(4)
print('Affine null-coordinate pullback: all 16 identities verified.')
print('All finite exact regressions passed.')
