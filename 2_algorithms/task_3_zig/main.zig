const std = @import("std");

pub fn main() !void {
    const allocator = std.heap.page_allocator;
    const rna = "AUGCGAUGCUAAUGCGAUGCGAUG";
    const k: usize = 3;

    var counts = std.StringHashMap(usize).init(allocator);
    defer counts.deinit();

    var i: usize = 0;
    while (i + k <= rna.len) : (i += 1) {
        const kmer = rna[i .. i + k];
        const entry = try counts.getOrPut(kmer);
        if (entry.found_existing) {
            entry.value_ptr.* += 1;
        } else {
            entry.value_ptr.* = 1;
        }
    }

    var best_kmer: []const u8 = "";
    var best_count: usize = 0;
    var it = counts.iterator();
    while (it.next()) |kv| {
        if (kv.value_ptr.* > best_count) {
            best_count = kv.value_ptr.*;
            best_kmer = kv.key_ptr.*;
        }
    }

    std.debug.print("РНК: {s}\n", .{rna});
    std.debug.print("Самый частый {d}-мер: {s} (встречается {d} раз)\n", .{ k, best_kmer, best_count });
}
