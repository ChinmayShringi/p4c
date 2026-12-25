
struct h_t {
	bit<8> v
}

header eth_hdr instanceof h_t

struct main_metadata_t {
	bit<32> pna_main_input_metadata_input_port
	bit<32> pna_main_output_metadata_output_port
}
metadata instanceof main_metadata_t

regarray direction size 0x100 initval 0
apply {
	rx m.pna_main_input_metadata_input_port
	validate h.eth_hdr
	mov h.eth_hdr.v 0x0
	tx m.pna_main_output_metadata_output_port
}


