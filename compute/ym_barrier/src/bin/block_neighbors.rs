// T166: count, for link partitions of the d-dim periodic lattice, how many other blocks share a plaquette with each block,
// and check that every block has an interior site (all 2d links at that site in the block).
// usage: block_neighbors d L m   (cube tiling side m, links assigned by lower endpoint; m=0 -> checkerboard stars)
use std::collections::HashSet;
fn main() {
    let a: Vec<usize> = std::env::args().skip(1).map(|s| s.parse().unwrap()).collect();
    let (d, l, m) = (a[0], a[1], a[2]);
    assert!(m == 0 || l % m == 0, "m must divide L");
    assert!(m != 0 || l % 2 == 0, "stars need even L");
    let nsite = l.pow(d as u32);
    let coord = |s: usize| -> Vec<usize> { (0..d).map(|k| (s / l.pow(k as u32)) % l).collect() };
    let idx = |c: &Vec<usize>| -> usize { c.iter().enumerate().map(|(k, &x)| x * l.pow(k as u32)).sum() };
    let shift = |s: usize, mu: usize, up: bool| -> usize { let mut c = coord(s); c[mu] = if up { (c[mu] + 1) % l } else { (c[mu] + l - 1) % l }; idx(&c) };
    let link = |s: usize, mu: usize| s * d + mu;
    // block of a link
    let block = |s: usize, mu: usize| -> usize {
        if m == 0 { // checkerboard stars: the even endpoint
            let par: usize = coord(s).iter().sum::<usize>() % 2;
            if par == 0 { s } else { shift(s, mu, true) }
        } else { let c: Vec<usize> = coord(s).iter().map(|x| x / m).collect(); c.iter().enumerate().map(|(k, &x)| x * (l / m).pow(k as u32)).sum() }
    };
    let mut bl = vec![0usize; nsite * d];
    for s in 0..nsite { for mu in 0..d { bl[link(s, mu)] = block(s, mu); } }
    let nb: HashSet<usize> = bl.iter().cloned().collect();
    let mut nbr: std::collections::HashMap<usize, HashSet<usize>> = nb.iter().map(|&b| (b, HashSet::new())).collect();
    for s in 0..nsite { for mu in 0..d { for nu in (mu + 1)..d {
        let ls = [link(s, mu), link(shift(s, mu, true), nu), link(shift(s, nu, true), mu), link(s, nu)];
        for &x in &ls { for &y in &ls { if bl[x] != bl[y] { nbr.get_mut(&bl[x]).unwrap().insert(bl[y]); } } }
    }}}
    // interior site check
    let mut has_int: HashSet<usize> = HashSet::new();
    for s in 0..nsite {
        let b0 = bl[link(s, 0)];
        let all = (0..d).all(|mu| bl[link(s, mu)] == b0 && bl[link(shift(s, mu, false), mu)] == b0);
        if all { has_int.insert(b0); }
    }
    let counts: Vec<usize> = nbr.values().map(|v| v.len()).collect();
    let mean = counts.iter().sum::<usize>() as f64 / counts.len() as f64;
    println!("d={d} L={l} m={m} blocks={} N_min={} N_max={} N_mean={mean:.3} blocks_with_interior_site={}",
        counts.len(), counts.iter().min().unwrap(), counts.iter().max().unwrap(), has_int.len());
}
