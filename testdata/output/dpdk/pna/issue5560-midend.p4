#include <core.p4>
#include <dpdk/pna.p4>

header h_t {
    bit<8> v;
}

struct Headers {
    h_t eth_hdr;
}

struct main_metadata_t {
}

parser MainParserImpl(packet_in pkt, out Headers hdr, inout main_metadata_t user_meta, in pna_main_parser_input_metadata_t istd) {
    state start {
        transition accept;
    }
}

control PreControlImpl(in Headers hdr, inout main_metadata_t user_meta, in pna_pre_input_metadata_t istd, inout pna_pre_output_metadata_t ostd) {
    apply {
    }
}

control MainControlImpl(inout Headers hdr, inout main_metadata_t user_meta, in pna_main_input_metadata_t istd, inout pna_main_output_metadata_t ostd) {
    @hidden action issue5560l32() {
        hdr.eth_hdr = (h_t){v = 8w0};
    }
    @hidden table tbl_issue5560l32 {
        actions = {
            issue5560l32();
        }
        const default_action = issue5560l32();
    }
    apply {
        tbl_issue5560l32.apply();
    }
}

control MainDeparserImpl(packet_out pkt, in Headers hdr, in main_metadata_t user_meta, in pna_main_output_metadata_t ostd) {
    apply {
    }
}

PNA_NIC<Headers, main_metadata_t, Headers, main_metadata_t>(MainParserImpl(), PreControlImpl(), MainControlImpl(), MainDeparserImpl()) main;
