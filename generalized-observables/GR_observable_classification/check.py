"""Exact symbolic checks for the Bianchi I global classification construction.
The code tests concrete analytic families; it is not a general decision algorithm.
"""
import sympy as s
from itertools import permutations
R=s.Rational
eta=s.Matrix([[0,-1,0,0],[-1,0,0,0],[0,0,1,0],[0,0,0,1]])
J=s.diag(1,1,-1,-1)
def N(t):
    return s.Matrix([[1,0,0,0],[t*t/2,1,t,0],[t,0,1,0],[0,0,0,1]])
def L(t,e):
    return N(s.sympify(t))*(J if e==-1 else s.eye(4))
a,b=s.symbols('a b',real=True)
for e in [-1,1]:
    assert s.simplify(L(a,e).T*eta*L(a,e)-eta)==s.zeros(4)
    assert s.simplify(L(a,e).det())==1
    for f in [-1,1]:
        assert s.simplify(L(a,e)*L(b,f)-L(a+e*b,e*f))==s.zeros(4)
print('Lorentz preservation, determinant and group law: symbolic checks passed.')
print('Time reversal plus shift t -> 5-t:'); print(L(5,-1))

# Vacuum Kasner: check the vacuum conditions and nonconstant Kretschmann scalar.
p=(R(-1,3),R(2,3),R(2,3)); q=(R(-2,7),R(3,7),R(6,7))
def coeff(p):
    return s.simplify(4*(sum(x*x*(x-1)**2 for x in p)+sum(p[i]**2*p[j]**2 for i in range(3) for j in range(i+1,3))))
for P in (p,q):
    assert sum(P)==sum(x*x for x in P)==1
    assert coeff(P)>0
    print('Kasner p =',P, '; Kretschmann coefficient =',coeff(P))
t=s.symbols('t',positive=True)
def S(P,t): return s.diag(*(t**(2*x) for x in P))
A=s.Matrix([[1,1,0],[0,2,1],[0,0,3]])
B=A.inv()
# S2(t')=B.T*S(p,5-t')*B, t'<5. Substitution t'=5-t.
S2_at_reflected=B.T*S(p,t)*B
assert s.simplify(A.T*S2_at_reflected*A-S(p,t))==s.zeros(3)
print('Kasner coordinate-mixed and time-reflected metric: exact congruence for all t>0.')
# At t=1, S=I. For I=(0,infinity), affine time map preserving I is identity.
T=2**21
v1=tuple(s.simplify(T**(2*x)) for x in p)
v2=tuple(s.simplify(T**(2*x)) for x in q)
assert sorted(v1)!=sorted(v2)
print('Kasner distinct metrics: normalized eigenvalues at t=1, r=2^21-1:')
print('p:',v1,' q:',v2)
# Show exact tests on two standard matter-dominated and radiation-dominated models.
# a=t^(2/3) and a=t^(1/2); common root t=1, evaluation t+r=8.
assert 8**R(4,3)==16
print('Dust vs radiation FLRW: normalized spatial metric at t=1,r=7 is 16 I vs 8 I.')

# A noncommuting example where each normalized matrix has the same eigenvalues
# but the joint family cannot be simultaneously orthogonally conjugated.
z=s.symbols('z',real=True)
v=s.Matrix([(1-z*z)/(1+z*z),2*z/(1+z*z),0])
e1=s.Matrix([1,0,0])
assert s.simplify((v.T*v)[0])==1
S_a=s.eye(3)+z*z*e1*e1.T
S_b=s.eye(3)+z*z*v*v.T
for M in (S_a,S_b): assert M.subs(z,0)==s.eye(3)
# Both I+z^2 vv^T have eigenvalues {1,1,1+z^2} for every real z.
tr_a=s.trace(S_a.subs(z,1)*S_a.subs(z,2))
tr_b=s.trace(S_b.subs(z,1)*S_b.subs(z,2))
assert tr_a!=tr_b
print('Time-dependent rotating principal axes: joint trace at t=0,r=1,2: ',tr_a,'vs',tr_b)
# Verify scalar-curvature anchor for each on I=(-1,infinity).
# R=2 tr(K')+(tr K)^2+tr(K^2), K=1/2 S^-1 S'.
for M in (S_a,S_b):
    K=s.simplify(M.inv()*M.diff(z)/2)
    scalar=s.simplify(2*s.diff(s.trace(K),z)+s.trace(K)**2+s.trace(K*K))
    assert scalar.subs(z,0)!=scalar.subs(z,1)
    print('Curvature anchor: R(0) =',scalar.subs(z,0),'; R(1) =',scalar.subs(z,1))
print('All exact checks passed.')
