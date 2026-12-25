/*
 * SPDX-FileCopyrightText: 2026 The P4 Language Consortium
 *
 * SPDX-License-Identifier: Apache-2.0
 */

#include <core.p4>
#include <dpdk/pna.p4>

header h_t { bit<8> v; }

struct Headers { h_t eth_hdr; }

struct main_metadata_t {}

parser MainParserImpl(packet_in pkt, out Headers hdr, inout main_metadata_t user_meta,
                      in pna_main_parser_input_metadata_t istd) {
    state start { transition accept; }
}

control PreControlImpl(in Headers hdr, inout main_metadata_t user_meta,
                       in pna_pre_input_metadata_t istd,
                       inout pna_pre_output_metadata_t ostd) {
    apply {}
}

control MainControlImpl(inout Headers hdr, inout main_metadata_t user_meta,
                        in pna_main_input_metadata_t istd,
                        inout pna_main_output_metadata_t ostd) {
    apply {
        h_t[1] hdr_arr = { { 8w0 } };
        hdr.eth_hdr = hdr_arr[0];
    }
}

control MainDeparserImpl(packet_out pkt, in Headers hdr, in main_metadata_t user_meta,
                         in pna_main_output_metadata_t ostd) {
    apply {}
}

PNA_NIC(MainParserImpl(), PreControlImpl(), MainControlImpl(), MainDeparserImpl()) main;
