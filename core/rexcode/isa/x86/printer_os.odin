// rexcode  ·  Brendan Punsky (dotbmp@github), original author

#+build !freestanding
#+build !js
#+build !orca
package rexcode_x86

import "core:os"
import "core:strings"

// print: Print instructions to stdout
print :: proc(
	instructions: []Instruction,
	inst_info:    []Instruction_Info,
	label_defs:   []Label_Definition,
	tokens:       ^[dynamic]Token = nil,
	options:      ^Print_Options = nil,
	label_names:  ^Label_Names = nil,
) {
	sb := strings.builder_make(context.temp_allocator)
	#force_inline sbprint(&sb, instructions, inst_info, label_defs, tokens, options, label_names)
	result := strings.to_string(sb)
	os.write_string(os.stdout, result)
}

// println: Print instructions to stdout with trailing newline
println :: proc(
	instructions: []Instruction,
	inst_info:    []Instruction_Info,
	label_defs:   []Label_Definition,
	tokens:       ^[dynamic]Token = nil,
	options:      ^Print_Options = nil,
	label_names:  ^Label_Names = nil,
) {
	sb := strings.builder_make(context.temp_allocator)
	#force_inline sbprintln(&sb, instructions, inst_info, label_defs, tokens, options, label_names)
	result := strings.to_string(sb)
	os.write_string(os.stdout, result)
}

// fprint: Print instructions to a file handle
fprint :: proc(
	fd:           ^os.File,
	instructions: []Instruction,
	inst_info:    []Instruction_Info,
	label_defs:   []Label_Definition,
	tokens:       ^[dynamic]Token = nil,
	options:      ^Print_Options = nil,
	label_names:  ^Label_Names = nil,
) {
	sb := strings.builder_make(context.temp_allocator)
	#force_inline sbprint(&sb, instructions, inst_info, label_defs, tokens, options, label_names)
	result := strings.to_string(sb)
	os.write_string(fd, result)
}

// fprintln: Print instructions to a file handle with trailing newline
fprintln :: proc(
	fd:           ^os.File,
	instructions: []Instruction,
	inst_info:    []Instruction_Info,
	label_defs:   []Label_Definition,
	tokens:       ^[dynamic]Token = nil,
	options:      ^Print_Options = nil,
	label_names:  ^Label_Names = nil,
) {
	sb := strings.builder_make(context.temp_allocator)
	#force_inline sbprintln(&sb, instructions, inst_info, label_defs, tokens, options, label_names)
	result := strings.to_string(sb)
	os.write_string(fd, result)
}
