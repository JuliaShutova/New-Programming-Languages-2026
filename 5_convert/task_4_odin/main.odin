package main

import "core:fmt"
import "core:strings"

main :: proc() {
    input := "gene=TP53\norganism=Homo_sapiens\nlength=19149"
    lines := strings.split_lines(input)
    defer delete(lines)

    fmt.println("<config>")
    for line in lines {
        trimmed := strings.trim_space(line)
        if len(trimmed) == 0 {
            continue
        }
        parts := strings.split_n(trimmed, "=", 2)
        defer delete(parts)
        if len(parts) == 2 {
            key := strings.trim_space(parts[0])
            val := strings.trim_space(parts[1])
            fmt.printf("  <%s>%s</%s>\n", key, val, key)
        }
    }
    fmt.println("</config>")
}
