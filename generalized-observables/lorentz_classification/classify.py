"""Exact direct Lorentz observable on the decorated flat MGHD family.

The input to the finite regression is the relevant clusters in developing
coordinates, not samples of an arbitrary metric. The analytic procedure for
recovering them from the metric is described in proof.md. Infinite background
clusters are represented symbolically by the fixed free group Gamma.
"""
from itertools import combinations
import sympy as s

I=s.eye(4)
eta=s.diag(-1,1,1,1)

def lor(M):
    t,x,y=s.symbols('t x y')
    S=M*s.Matrix([[t+x,y],[y,t-x]])*M.T
    f=s.Matrix([(S[0,0]+S[1,1])/2,(S[0,0]-S[1,1])/2,S[0,1]])
    L=s.diag(f.jacobian([t,x,y]),1)
    assert L.T*eta*L==eta and L.det()==1 and L[0,0]>0
    return L

a=lor(s.Matrix([[1,2],[0,1]])); b=lor(s.Matrix([[1,0],[2,1]]))

def hyper(u,v):
    u,v=s.sympify(u),s.sympify(v)
    r=u*u+v*v
    return s.Matrix([(1+r)/(1-r),2*u/(1-r),2*v/(1-r),0])

R=s.Rational
C=[hyper(0,0),hyper(R(1,100),0),hyper(0,R(2,100)),hyper(R(1,100),R(3,100))]
normal=s.Matrix([0,0,0,1])

def cosh(p,q): return -(p.T*eta*q)[0]

assert len({cosh(p,q) for p,q in combinations(C,2)})==6
assert max(cosh(C[0],p) for p in C)<R(1004,1000)
assert max(cosh(p,q) for p,q in combinations(C,2))<R(21,20)
# Each core vertex is identified by its unique distances to the other core vertices.
ref=s.Matrix.hstack(*C[:3],normal)
assert ref.det()!=0

def recover(cluster,n):
    from itertools import permutations
    candidates=[]
    for tri in permutations(cluster,3):
        if all(cosh(tri[i],tri[j])==cosh(C[i],C[j]) for i,j in combinations(range(3),2)):
            F=s.Matrix.hstack(*tri,n)*ref.inv()
            if F.T*eta*F==eta: candidates.append(F)
    assert len(candidates)==1
    return candidates[0]

def key(M): return tuple(M)

def inverse(L): return eta*L.T*eta

def observable(marked,root=I,coordinate_transform=I):
    # Marker sets are finite in these regressions, but the background Gamma
    # contains all group words, including the chosen root. The metric's
    # boundary determines each cluster; changing the developing frame applies Q.
    Q=coordinate_transform
    root_core=[Q*root*p for p in C[:3]]
    root_frame=recover(root_core,Q*normal)
    out=[]
    for g in marked:
        cluster=list(reversed([Q*g*p for p in C]))
        F=recover(cluster,Q*normal)
        out.append(inverse(root_frame)*F)
    return out

def compare(S,T):
    if len(S)!=len(T): return None
    if not S: return I
    keysT={key(t) for t in T}
    for t in T:
        L=t*inverse(S[0])
        if {key(L*q) for q in S}==keysT:
            return L
    return None

S1=[I,a,b]; S2=[a,a*a,a*b]; S3=[I,a,inverse(b)]
# Independently choose a different developing Lorentz frame (including reflection)
# and a different reference cluster for the same geometry.
Q=s.diag(1,-1,1,1)*b*a
O1=observable(S1)
O2=observable(S2,root=b,coordinate_transform=Q)
O3=observable(S3)
L12=compare(O1,O2); L13=compare(O1,O3)
assert L12 is not None and L12==inverse(b)*a
assert L13 is None
print('a =',a.tolist()); print('b =',b.tolist())
print('Core cluster pairwise distances (cosh):', [str(cosh(p,q)) for p,q in combinations(C[:3],2)])
print('All six four-point cluster distances distinct:',len({cosh(p,q) for p,q in combinations(C,2)})==6)
print('O1 mark set: {I,a,b}')
print('O2 mark set: {b^-1 a, b^-1 a^2, b^-1 ab}')
print('O3 mark set: {I,a,b^-1}')
print('O1 -> O2 exact comparison matrix:',L12.tolist())
print('Lorentz identity:',L12.T*eta*L12==eta,'determinant:',L12.det())
print('O1 vs O3: no exact left translation among all three candidates:',L13 is None)
print('Changing the developing frame and reference cluster: verified.')
