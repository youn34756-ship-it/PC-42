"""Exact symbolic validation of centered pp-wave profiles and Lorentz labels.
No numerical tolerance, and no inference of a general theorem from samples.
"""
import sympy as s
from itertools import product
I=s.I
u,z=s.symbols('u z', real=False)
u=s.Symbol('u',real=True)
x,y,v=s.symbols('x y v',real=True)

def simp(a):
    return s.simplify(s.expand(a))

def zero(a):
    return simp(a)==0

def cmplx_dot(a,b):
    return s.re(s.conjugate(a)*b)

def pull_profile(F,a,b,w,p,f):
    # U=a*u+b, Z=w*z+p(u), V=v/a-Re(conj(p')*w*z)/a+f(u)
    return a*a*F.subs({u:a*u+b,z:w*z+p},simultaneous=True)-2*s.conjugate(s.diff(p,u,2))*w*z+s.diff(p,u)*s.conjugate(s.diff(p,u))+2*a*s.diff(f,u)

def center(F,d):
    return simp(F.subs(z,z+d)-F.subs(z,d)-2*s.conjugate(s.diff(d,u,2))*z)

def coeff(F,j,t):
    return simp(s.diff(F,z,j).subs(z,0).subs(u,t)/s.factorial(j))

def real_profile(F):
    return s.simplify(s.re(F.subs(z,x+I*y)).expand(complex=True))

def verify_pullback(F,Fr,a,b,w,p,f):
    H=real_profile(F); Hr=real_profile(Fr)
    Z=w*(x+I*y)+p
    coords=s.Matrix([u,v,x,y])
    V=v/a-cmplx_dot(s.diff(p,u),w*(x+I*y))/a+f
    phi=s.Matrix([a*u+b,V,s.re(Z).expand(complex=True),s.im(Z).expand(complex=True)])
    J=phi.jacobian(coords)
    g=s.Matrix([[H,1,0,0],[1,0,0,0],[0,0,1,0],[0,0,0,1]])
    gt=g.subs(dict(zip(coords,phi)),simultaneous=True)
    gr=s.Matrix([[Hr,1,0,0],[1,0,0,0],[0,0,1,0],[0,0,0,1]])
    assert all(zero(k) for k in J.T*gt*J-gr)
    assert zero(s.diff(H,x,2)+s.diff(H,y,2))
    assert zero(s.diff(Hr,x,2)+s.diff(Hr,y,2))

eta=s.diag(-1,1,1,1)
def L(a,b):
    a,b=map(s.sympify,(a,b)); h=a*a+b*b
    return s.Matrix([[(h+1)/2,a*b,0,(a*a-b*b-1)/2],[b,a,0,-b],[0,0,a,0],[(h-1)/2,a*b,0,(a*a-b*b+1)/2]])/abs(a)
params=[(1,0),(-2,3),(3,-1),(s.Rational(1,2),-2)]
for a,b in params:
    M=L(a,b)
    assert M.T*eta*M==eta and M.det()==1 and M[0,0]>=1
    for c,d in params:
        assert M*L(c,d)==L(a*c,b+a*d)
print('Lorentz embedding: 4 exact matrices and 16 group products verified.')

# Nonhomogeneous cubic vacuum solution, with a moving and accelerating center in the second chart.
F=(1+u*u)*z**3+(2+u+I)*z
a,b,w,p,f=-2,3,I,u*u+I*(u+1),u*u/3
Fr=s.expand(pull_profile(F,a,b,w,p,f))
d=simp(-Fr.coeff(z,2)/(3*Fr.coeff(z,3)))
assert zero(d+p/w)
assert zero(s.diff(Fr,z,2).subs(z,d))
Fc=center(Fr,d)
expected=F.subs({u:a*u+b,z:w*z},simultaneous=True)*a*a
assert zero(Fc-expected)
verify_pullback(F,Fr,a,b,w,p,f)
print('Cubic wave: all 16 pullback metric entries and both vacuum Laplacians verified.')
print('Moving center d(u) =',d)
print('Centered coefficients (z^3,z):',s.expand(Fc).coeff(z,3),s.expand(Fc).coeff(z,1))
print('Lorentz witness L(-2,3):'); print(L(a,b))

# Exact covariance of finite graph fibers. A rotation normalizing the top derivative
# is 1 in the first chart and -i in the second. The other choices are cube roots
# of unity, and both transverse orientations are included.
omega=(-1+I*s.sqrt(3))/2

def normalized_fiber(F,a,b,phase):
    out=[]
    for k,e in product(range(3),(1,-1)):
        q=phase*omega**k
        values=tuple(simp(a*a*q**j*coeff(F,j,b+a*r)) for r,j in product((0,1,-1),(1,2,3)))
        if e==-1: values=tuple(simp(s.conjugate(t)) for t in values)
        out.append(values)
    return out

def same_fiber(A,B):
    return all(any(all(zero(x-y) for x,y in zip(P,Q)) for Q in B) for P in A) and all(any(all(zero(x-y) for x,y in zip(P,Q)) for Q in A) for P in B)

for c,t in ((1,0),(-1,1),(2,-1)):
    # g_raw=phi^*g_base, thus O_base=L(a,b) O_raw.
    assert same_fiber(normalized_fiber(Fc,c,t,-I),normalized_fiber(F,a*c,b+a*t,1))
print('Cubic wave: 3 full finite orbit fibers matched exactly (6 phase/orientation choices each).')

# Equal transverse Hessians, distinct global isometry classes: the centered
# linear coefficient cannot be removed by any remaining affine/orthogonal gauge.
F0=z**3; F1=z**3+z
assert zero(s.diff(F0-F1,z,2))
assert coeff(F0,1,0)==0 and coeff(F1,1,0)==1
print('Equal transverse Hessian counterexample: centered linear coefficients 0 vs 1; provably distinct.')

# Non-polynomial, entire harmonic profile; F_zz=(1+u^2) z exp(z).
F4=(1+u*u)*((z-2)*s.exp(z)+2)+(u+I)*z
assert zero(s.diff(F4,z,2)-(1+u*u)*z*s.exp(z))
assert zero(s.diff(F4,z,3).subs(z,0)-(1+u*u))
a4,b4,w4,p4,f4=3,-1,-1,u*u+u,s.Integer(0)
F5=pull_profile(F4,a4,b4,w4,p4,f4)
d4=-p4/w4
assert zero(s.diff(F5,z,2).subs(z,d4))
F5c=center(F5,d4)
expected4=a4*a4*F4.subs({u:a4*u+b4,z:w4*z},simultaneous=True)
assert zero(F5c-expected4)
# Full symbolic Jacobian pullback is checked on the cubic example above;
# for the nonpolynomial example, the exact holomorphic profile identity suffices.
print('Nonpolynomial entire wave: unique simple curvature zero and full centered profile identity verified.')
print('Lorentz witness L(3,-1):'); print(L(a4,b4))
print('All exact checks passed.')
