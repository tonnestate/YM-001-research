// T202: exact rank of the truncated SU(2) Wilson time-transfer operator T_k on the periodic spatial L=2 cube
// (8 sites, 24 links, degree 6). By T201 Satz 221 (equality form): rank T_k = dim of gauge-invariant functions
// with all link spins ≤ J = (k−1)/2 = Σ_{j_ℓ ≤ J} ∏_x mult(spin 0 in ⊗_{ℓ ∋ x} V_{j_ℓ}).
// Spins stored as 2j ∈ {0..2J}. Exact u128 counting via site-by-site dynamic programming over frontier links.
use std::collections::HashMap;
fn mult0(sp: &[u8]) -> u128 {
    // multiplicity of spin 0 in ⊗ V_{s/2}: propagate distribution over total 2j
    let mut d: Vec<u128> = vec![1]; // index = 2j
    for &s in sp {
        let s = s as usize;
        let mut n = vec![0u128; d.len() + s];
        for (j2, &c) in d.iter().enumerate() {
            if c == 0 { continue; }
            // j ⊗ s/2 = |j−s/2| .. j+s/2 in steps of 1 (2j steps of 2)
            let lo = if j2 >= s { j2 - s } else { s - j2 };
            let mut t = lo;
            while t <= j2 + s { n[t] += c; t += 2; }
        }
        d = n;
    }
    d[0]
}
fn main() {
    let l = 2usize;
    let idx = |x: usize, y: usize, z: usize| (x % l) + l * ((y % l) + l * (z % l));
    // links: (site, direction) → endpoints
    let mut links = vec![];
    for z in 0..l { for y in 0..l { for x in 0..l {
        let s = idx(x, y, z);
        links.push((s, idx(x + 1, y, z))); links.push((s, idx(x, y + 1, z))); links.push((s, idx(x, y, z + 1)));
    }}}
    let ns = l * l * l;
    for &twoj in &[1u8, 2, 3] {
        // DP over sites 0..ns: state maps link index → assigned spin for links touching processed sites but not all endpoints done
        let mut states: HashMap<Vec<(usize, u8)>, u128> = HashMap::new();
        states.insert(vec![], 1);
        for site in 0..ns {
            let inc: Vec<usize> = (0..links.len()).filter(|&i| links[i].0 == site || links[i].1 == site).collect();
            let mut next: HashMap<Vec<(usize, u8)>, u128> = HashMap::new();
            for (st, &cnt) in &states {
                let known: HashMap<usize, u8> = st.iter().cloned().collect();
                let free: Vec<usize> = inc.iter().cloned().filter(|i| !known.contains_key(i)).collect();
                let total = (twoj as usize + 1).pow(free.len() as u32);
                for code in 0..total {
                    let mut c = code; let mut asg = known.clone();
                    for &f in &free { asg.insert(f, (c % (twoj as usize + 1)) as u8); c /= twoj as usize + 1; }
                    let sp: Vec<u8> = inc.iter().map(|i| asg[i]).collect(); // each link counted per endpoint
                    let m = mult0(&sp);
                    if m == 0 { continue; }
                    // new frontier: links with an endpoint > site still unprocessed
                    let mut fr: Vec<(usize, u8)> = asg.into_iter()
                        .filter(|&(i, _)| { let (a, b) = links[i]; a > site || b > site }).collect();
                    fr.sort();
                    *next.entry(fr).or_insert(0) += cnt * m;
                }
            }
            states = next;
        }
        let rank: u128 = states.values().sum();
        println!("L=2 spatial cube, J={}/2 (k={}): exact rank T_k = {} (≈ 2^{:.2}); Satz 221 lower bound 2^{} ",
                 twoj, twoj + 1, rank, (rank as f64).log2(), l * l * l / 4);
    }
}
