//! Exact dimension of the gauge-invariant, spin-truncated Hilbert space on the 3-torus L=2 (8 sites, 24 links, 6-valent vertices),
//! by exact interface contraction (PNP-style state contraction over the z-interface): dim = sum_z F0(z) F1(z),
//! F_layer(z) = sum_{in-plane spins} prod_{v in layer} T_v, T_v = multiplicity of the trivial rep in the vertex tensor product.
//! SU(2): links carry 2j in 0..=N; T = mult(0 in (x) V_j). U(1): links carry n in -N..=N, T = [sum_out - sum_in = 0].
fn su2_mult0(js:&[usize])->u64{ // iterated Clebsch-Gordan on multiplicity vectors indexed by 2j
  let mut v=vec![0u64;64]; v[0]=1; for &j in js{ let mut w=vec![0u64;64]; for (a,&m) in v.iter().enumerate(){ if m==0{continue;}
    let mut c=if a>j{a-j}else{j-a}; while c<=a+j{ if c<64{w[c]+=m;} c+=2; } } v=w; } v[0] }
fn idx(x:usize,y:usize,z:usize)->usize{x+2*y+4*z}
fn main(){ let a:Vec<String>=std::env::args().collect(); let grp=a.get(1).map(|s|s.as_str()).unwrap_or("su2"); let nmax:usize=a.get(2).and_then(|s|s.parse().ok()).unwrap_or(1);
  let b= if grp=="u1"{2*nmax+1}else{nmax+1}; // bond dimension
  // links: (site,dir) -> id = 3*site+dir; outgoing of site s: (s,d); incoming: (s-d,d) = (s+d mod 2, d)
  let nb=|s:usize,d:usize|->usize{ let (x,y,z)=(s&1,(s>>1)&1,(s>>2)&1); match d{0=>idx(1-x,y,z),1=>idx(x,1-y,z),_=>idx(x,y,1-z)} };
  // vertex value given spins of its 6 links (3 out, 3 in)
  let val=|spin:&dyn Fn(usize)->usize, s:usize|->u64{ let outl=[3*s,3*s+1,3*s+2]; let inl=[3*nb(s,0),3*nb(s,1)+1,3*nb(s,2)+2];
    if grp=="u1"{ let o:i64=outl.iter().map(|&l|spin(l) as i64-nmax as i64).sum(); let i:i64=inl.iter().map(|&l|spin(l) as i64-nmax as i64).sum(); (o==i) as u64 }
    else { let js:Vec<usize>=outl.iter().chain(inl.iter()).map(|&l|spin(l)).collect(); su2_mult0(&js) } };
  // memoise SU(2) vertex values over 6-tuples
  let nz=8usize; let zl:Vec<usize>=(0..8).filter(|s|(s>>2)&1==0).map(|s|3*s+2).chain((0..8).filter(|s|(s>>2)&1==1).map(|s|3*s+2)).collect(); // 8 z-links
  let mut total:u128=0; let nzc=b.pow(nz as u32);
  for layer in 0..2usize{ let _=layer; }
  let inplane=|z:usize|->Vec<usize>{ (0..8).filter(|s|(s>>2)&1==z).flat_map(|s|[3*s,3*s+1]).collect() };
  let (ip0,ip1)=(inplane(0),inplane(1)); let nip=b.pow(8);
  let mut f=[vec![0u128;nzc],vec![0u128;nzc]];
  let mut cache:std::collections::HashMap<Vec<usize>,u64>=std::collections::HashMap::new(); let _=&mut cache;
  for zc in 0..nzc{ let mut spins=vec![0usize;24]; let mut t=zc; for &l in &zl{ spins[l]=t%b; t/=b; }
    for (li,ip) in [(0usize,&ip0),(1,&ip1)]{ let mut acc:u128=0;
      for pc in 0..nip{ let mut t=pc; for &l in ip.iter(){ spins[l]=t%b; t/=b; } let sp=|l:usize|spins[l];
        let mut prod:u64=1; for s in (0..8).filter(|s|(s>>2)&1==li){ prod*=val(&sp,s); if prod==0{break;} } acc+=prod as u128; }
      f[li][zc]=acc; } }
  for zc in 0..nzc{ total+=f[0][zc]*f[1][zc]; }
  println!("{grp} L=2 torus, cutoff N={nmax} (bond dim {b}): dim gauge-invariant truncated Hilbert space = {total}  (= {:.3e})",total as f64);
}
