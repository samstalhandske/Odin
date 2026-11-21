#+build !freestanding
#+build !js
#+build !orca
package rexcode_wasm

import "core:os"
import "core:strings"

print_wat :: proc(m: Module, file: ^os.File, opts := DEFAULT_WAT_OPTIONS) {
	sb := strings.builder_make(context.allocator)
	defer strings.builder_destroy(&sb)
	sbprint_wat(&sb, m, opts)
	os.write_string(file, strings.to_string(sb))
}
