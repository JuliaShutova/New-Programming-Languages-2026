use std::sync::Arc;
use std::thread;

fn main() {
    let dna = Arc::new("ATGCGCTAGCGCTTAAGCGCTAGCTAGCGATCGATCGGCCATCGAT".repeat(1000));
    let num_threads = 4;
    let chunk_size = (dna.len() + num_threads - 1) / num_threads;
    let mut handles = Vec::new();

    for i in 0..num_threads {
        let dna_ref = Arc::clone(&dna);
        let start = i * chunk_size;
        let end = ((i + 1) * chunk_size).min(dna_ref.len());

        let handle = thread::spawn(move || {
            let slice = &dna_ref[start..end];
            slice.bytes().filter(|&b| b == b'G' || b == b'C').count()
        });
        handles.push(handle);
    }

    let mut total_gc = 0;
    for handle in handles {
        total_gc += handle.join().unwrap();
    }

    let gc_percent = (total_gc as f64 / dna.len() as f64) * 100.0;
    println!("Длина ДНК: {}", dna.len());
    println!("Количество G и C: {}", total_gc);
    println!("GC-состав: {:.2}%", gc_percent);
}
