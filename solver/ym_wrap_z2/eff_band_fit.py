# NOTE (refuter D34 corr. 11): beta_m is only solved for m+3 <= K; beta_10..beta_12 are NOT determined by c_0..c_12 and stay 0 here.
# Effective Z3 interface model: per orientation S(n,t)=sum_{p in Z3} exp(n B_p(t)), B_p=sum_m (al_m + be_m*2cos th_p) t^m.
# Delta sheet part c_k(n) = 4 [t^k] S  (2 from Delta, 2 orientations).  Solve al_m, be_m order by order from exact laws.
from fractions import Fraction as F
from math import factorial
cs=[F(1),F(-1,2),F(-1,2)]
K=12
laws={0:{0:12},4:{1:72},6:{2:12,1:60},8:{2:360},9:{3:4,2:12,1:-16},10:{3:72,2:936,1:-2160},11:{3:72,2:72},12:{4:3,3:1362,2:225,1:-5934}}
for k in range(K+1): laws.setdefault(k,{})
al={m:F(0) for m in range(1,K+1)}; be={m:F(0) for m in range(1,K+1)}
def bpoly(p): return [F(0)]+[al[m]+be[m]*2*cs[p] for m in range(1,K+1)]
def mul(a,b): r=[F(0)]*(K+1)
def series_pow(b,j):
    r=[F(1)]+[F(0)]*K
    for _ in range(j):
        s=[F(0)]*(K+1)
        for i,x in enumerate(r):
            if x==0: continue
            for k2,y in enumerate(b):
                if i+k2<=K: s[i+k2]+=x*y
        r=s
    return r
def coef(k):  # polynomial in n: dict j->coeff
    out={}
    for p in range(3):
        b=bpoly(p)
        for j in range(0,k+1):
            c=series_pow(b,j)[k]/factorial(j)
            if c: out[j]=out.get(j,0)+4*c
    return {j:c for j,c in out.items() if c}
for m in range(1,K+1):
    # unknowns al_m (enters n^1 via sum_p) and be_m (enters n^2 via b3*b_m cross, if m+3<=K) ; solve al_m from c_m n^1
    c=coef(m); target=laws[m].get(1,0); al[m]+= F(target - c.get(1,0), 12)
    if m+3<=K:
        c=coef(m+3); target=laws[m+3].get(2,0)
        # d/d be_m of n^2 coeff in c_{m+3}: 4*sum_p (1/2)*2*b3(p)*2cos = 4*sum_p 2cos*2cos... b3=2cos (be_3=1)
        if m!=3:
            be[m]+= F(target - c.get(2,0), 4*sum(2*x*2*x for x in cs))
        else: be[3]=F(1)
    print('m',m,'al',al[m],'be',be[m])
print('checks (model vs law):')
for k in range(K+1):
    c=coef(k); print(k,{j:str(v) for j,v in sorted(c.items())}, 'law',laws[k], 'OK' if {j:v for j,v in c.items()}=={j:F(v) for j,v in laws[k].items()} else 'MISMATCH')
