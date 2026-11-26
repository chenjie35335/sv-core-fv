module wrapper (
    input clock,
    input reset,

    output        commit_valid,
    output        commit_excp,
    output [31:0] commit_inst,
    output [31:0] commit_pc,
    output [31:0] commit_npc,

    output [ 4:0] writeback_rs1Addr,
    output [ 4:0] writeback_rs2Addr,
    output [31:0] writeback_rs1Data,
    output [31:0] writeback_rs2Data,
    output [ 4:0] writeback_rdAddr,
    output [31:0] writeback_rdData,
    output        writeback_csrWr,
    output [11:0] writeback_csrAddr,
    output [31:0] writeback_csrNdata,

    output        mem_read_valid,
    output [31:0] mem_read_addr,
    output [ 5:0] mem_read_memWidth,
    output [31:0] mem_read_data,
    output        mem_write_valid,
    output [31:0] mem_write_addr,
    output [ 5:0] mem_write_memWidth,
    output [31:0] mem_write_data,

    output [ 1:0] mode,
    output [31:0] csr_mvendorid,
    output [31:0] csr_marchid,
    output [31:0] csr_mimpid,
    output [31:0] csr_mhartid,
    output [31:0] csr_mconfigptr,
    output [31:0] csr_mstatus,
    output [31:0] csr_misa,
    output [31:0] csr_mie,
    output [31:0] csr_mtvec,
    output [31:0] csr_mstatush,
    output [31:0] csr_mscratch,
    output [31:0] csr_mepc,
    output [31:0] csr_mcause,
    output [31:0] csr_mip,
    output [31:0] csr_mtval,
    output [31:0] csr_mseccfg,
    output [31:0] csr_mseccfgh,
    output [31:0] csr_pmpcfg0,
    output [31:0] csr_pmpcfg1,
    output [31:0] csr_pmpcfg2,
    output [31:0] csr_pmpcfg3,
    output [31:0] csr_pmpcfg4,
    output [31:0] csr_pmpcfg5,
    output [31:0] csr_pmpcfg6,
    output [31:0] csr_pmpcfg7,
    output [31:0] csr_pmpcfg8,
    output [31:0] csr_pmpcfg9,
    output [31:0] csr_pmpcfg10,
    output [31:0] csr_pmpcfg11,
    output [31:0] csr_pmpcfg12,
    output [31:0] csr_pmpcfg13,
    output [31:0] csr_pmpcfg14,
    output [31:0] csr_pmpcfg15,
    output [31:0] csr_pmpaddr0,
    output [31:0] csr_pmpaddr1,
    output [31:0] csr_pmpaddr2,
    output [31:0] csr_pmpaddr3,
    output [31:0] csr_pmpaddr4,
    output [31:0] csr_pmpaddr5,
    output [31:0] csr_pmpaddr6,
    output [31:0] csr_pmpaddr7,
    output [31:0] csr_pmpaddr8,
    output [31:0] csr_pmpaddr9,
    output [31:0] csr_pmpaddr10,
    output [31:0] csr_pmpaddr11,
    output [31:0] csr_pmpaddr12,
    output [31:0] csr_pmpaddr13,
    output [31:0] csr_pmpaddr14,
    output [31:0] csr_pmpaddr15,
    output [31:0] csr_pmpaddr16,
    output [31:0] csr_pmpaddr17,
    output [31:0] csr_pmpaddr18,
    output [31:0] csr_pmpaddr19,
    output [31:0] csr_pmpaddr20,
    output [31:0] csr_pmpaddr21,
    output [31:0] csr_pmpaddr22,
    output [31:0] csr_pmpaddr23,
    output [31:0] csr_pmpaddr24,
    output [31:0] csr_pmpaddr25,
    output [31:0] csr_pmpaddr26,
    output [31:0] csr_pmpaddr27,
    output [31:0] csr_pmpaddr28,
    output [31:0] csr_pmpaddr29,
    output [31:0] csr_pmpaddr30,
    output [31:0] csr_pmpaddr31,
    output [31:0] csr_pmpaddr32,
    output [31:0] csr_pmpaddr33,
    output [31:0] csr_pmpaddr34,
    output [31:0] csr_pmpaddr35,
    output [31:0] csr_pmpaddr36,
    output [31:0] csr_pmpaddr37,
    output [31:0] csr_pmpaddr38,
    output [31:0] csr_pmpaddr39,
    output [31:0] csr_pmpaddr40,
    output [31:0] csr_pmpaddr41,
    output [31:0] csr_pmpaddr42,
    output [31:0] csr_pmpaddr43,
    output [31:0] csr_pmpaddr44,
    output [31:0] csr_pmpaddr45,
    output [31:0] csr_pmpaddr46,
    output [31:0] csr_pmpaddr47,
    output [31:0] csr_pmpaddr48,
    output [31:0] csr_pmpaddr49,
    output [31:0] csr_pmpaddr50,
    output [31:0] csr_pmpaddr51,
    output [31:0] csr_pmpaddr52,
    output [31:0] csr_pmpaddr53,
    output [31:0] csr_pmpaddr54,
    output [31:0] csr_pmpaddr55,
    output [31:0] csr_pmpaddr56,
    output [31:0] csr_pmpaddr57,
    output [31:0] csr_pmpaddr58,
    output [31:0] csr_pmpaddr59,
    output [31:0] csr_pmpaddr60,
    output [31:0] csr_pmpaddr61,
    output [31:0] csr_pmpaddr62,
    output [31:0] csr_pmpaddr63,
    output [31:0] csr_mcycle,
    output [31:0] csr_minstret,
    output [31:0] csr_mhpmcounter3,
    output [31:0] csr_mhpmcounter4,
    output [31:0] csr_mhpmcounter5,
    output [31:0] csr_mhpmcounter6,
    output [31:0] csr_mhpmcounter7,
    output [31:0] csr_mhpmcounter8,
    output [31:0] csr_mhpmcounter9,
    output [31:0] csr_mhpmcounter10,
    output [31:0] csr_mhpmcounter11,
    output [31:0] csr_mhpmcounter12,
    output [31:0] csr_mhpmcounter13,
    output [31:0] csr_mhpmcounter14,
    output [31:0] csr_mhpmcounter15,
    output [31:0] csr_mhpmcounter16,
    output [31:0] csr_mhpmcounter17,
    output [31:0] csr_mhpmcounter18,
    output [31:0] csr_mhpmcounter19,
    output [31:0] csr_mhpmcounter20,
    output [31:0] csr_mhpmcounter21,
    output [31:0] csr_mhpmcounter22,
    output [31:0] csr_mhpmcounter23,
    output [31:0] csr_mhpmcounter24,
    output [31:0] csr_mhpmcounter25,
    output [31:0] csr_mhpmcounter26,
    output [31:0] csr_mhpmcounter27,
    output [31:0] csr_mhpmcounter28,
    output [31:0] csr_mhpmcounter29,
    output [31:0] csr_mhpmcounter30,
    output [31:0] csr_mhpmcounter31,
    output [31:0] csr_mcycleh,
    output [31:0] csr_minstreth,
    output [31:0] csr_mhpmcounter3h,
    output [31:0] csr_mhpmcounter4h,
    output [31:0] csr_mhpmcounter5h,
    output [31:0] csr_mhpmcounter6h,
    output [31:0] csr_mhpmcounter7h,
    output [31:0] csr_mhpmcounter8h,
    output [31:0] csr_mhpmcounter9h,
    output [31:0] csr_mhpmcounter10h,
    output [31:0] csr_mhpmcounter11h,
    output [31:0] csr_mhpmcounter12h,
    output [31:0] csr_mhpmcounter13h,
    output [31:0] csr_mhpmcounter14h,
    output [31:0] csr_mhpmcounter15h,
    output [31:0] csr_mhpmcounter16h,
    output [31:0] csr_mhpmcounter17h,
    output [31:0] csr_mhpmcounter18h,
    output [31:0] csr_mhpmcounter19h,
    output [31:0] csr_mhpmcounter20h,
    output [31:0] csr_mhpmcounter21h,
    output [31:0] csr_mhpmcounter22h,
    output [31:0] csr_mhpmcounter23h,
    output [31:0] csr_mhpmcounter24h,
    output [31:0] csr_mhpmcounter25h,
    output [31:0] csr_mhpmcounter26h,
    output [31:0] csr_mhpmcounter27h,
    output [31:0] csr_mhpmcounter28h,
    output [31:0] csr_mhpmcounter29h,
    output [31:0] csr_mhpmcounter30h,
    output [31:0] csr_mhpmcounter31h,
    output [31:0] csr_mcountinhibit,
    output [31:0] csr_mhpmevent3,
    output [31:0] csr_mhpmevent4,
    output [31:0] csr_mhpmevent5,
    output [31:0] csr_mhpmevent6,
    output [31:0] csr_mhpmevent7,
    output [31:0] csr_mhpmevent8,
    output [31:0] csr_mhpmevent9,
    output [31:0] csr_mhpmevent10,
    output [31:0] csr_mhpmevent11,
    output [31:0] csr_mhpmevent12,
    output [31:0] csr_mhpmevent13,
    output [31:0] csr_mhpmevent14,
    output [31:0] csr_mhpmevent15,
    output [31:0] csr_mhpmevent16,
    output [31:0] csr_mhpmevent17,
    output [31:0] csr_mhpmevent18,
    output [31:0] csr_mhpmevent19,
    output [31:0] csr_mhpmevent20,
    output [31:0] csr_mhpmevent21,
    output [31:0] csr_mhpmevent22,
    output [31:0] csr_mhpmevent23,
    output [31:0] csr_mhpmevent24,
    output [31:0] csr_mhpmevent25,
    output [31:0] csr_mhpmevent26,
    output [31:0] csr_mhpmevent27,
    output [31:0] csr_mhpmevent28,
    output [31:0] csr_mhpmevent29,
    output [31:0] csr_mhpmevent30,
    output [31:0] csr_mhpmevent31,
    output [31:0] csr_mhpmevent3h,
    output [31:0] csr_mhpmevent4h,
    output [31:0] csr_mhpmevent5h,
    output [31:0] csr_mhpmevent6h,
    output [31:0] csr_mhpmevent7h,
    output [31:0] csr_mhpmevent8h,
    output [31:0] csr_mhpmevent9h,
    output [31:0] csr_mhpmevent10h,
    output [31:0] csr_mhpmevent11h,
    output [31:0] csr_mhpmevent12h,
    output [31:0] csr_mhpmevent13h,
    output [31:0] csr_mhpmevent14h,
    output [31:0] csr_mhpmevent15h,
    output [31:0] csr_mhpmevent16h,
    output [31:0] csr_mhpmevent17h,
    output [31:0] csr_mhpmevent18h,
    output [31:0] csr_mhpmevent19h,
    output [31:0] csr_mhpmevent20h,
    output [31:0] csr_mhpmevent21h,
    output [31:0] csr_mhpmevent22h,
    output [31:0] csr_mhpmevent23h,
    output [31:0] csr_mhpmevent24h,
    output [31:0] csr_mhpmevent25h,
    output [31:0] csr_mhpmevent26h,
    output [31:0] csr_mhpmevent27h,
    output [31:0] csr_mhpmevent28h,
    output [31:0] csr_mhpmevent29h,
    output [31:0] csr_mhpmevent30h,
    output [31:0] csr_mhpmevent31h
,
    output csrUpdates_0_valid,
    output [11:0] csrUpdates_0_addr,
    output [31:0] csrUpdates_0_data,
    output csrUpdates_1_valid,
    output [11:0] csrUpdates_1_addr,
    output [31:0] csrUpdates_1_data,
    output csrUpdates_2_valid,
    output [11:0] csrUpdates_2_addr,
    output [31:0] csrUpdates_2_data,
    output csrUpdates_3_valid,
    output [11:0] csrUpdates_3_addr,
    output [31:0] csrUpdates_3_data,
    output csrUpdates_4_valid,
    output [11:0] csrUpdates_4_addr,
    output [31:0] csrUpdates_4_data,
    output csrUpdates_5_valid,
    output [11:0] csrUpdates_5_addr,
    output [31:0] csrUpdates_5_data,
    output csrUpdates_6_valid,
    output [11:0] csrUpdates_6_addr,
    output [31:0] csrUpdates_6_data,
    output csrUpdates_7_valid,
    output [11:0] csrUpdates_7_addr,
    output [31:0] csrUpdates_7_data,
    output csrUpdates_8_valid,
    output [11:0] csrUpdates_8_addr,
    output [31:0] csrUpdates_8_data,
    output csrUpdates_9_valid,
    output [11:0] csrUpdates_9_addr,
    output [31:0] csrUpdates_9_data,
    output csrUpdates_10_valid,
    output [11:0] csrUpdates_10_addr,
    output [31:0] csrUpdates_10_data,
    output csrUpdates_11_valid,
    output [11:0] csrUpdates_11_addr,
    output [31:0] csrUpdates_11_data,
    output csrUpdates_12_valid,
    output [11:0] csrUpdates_12_addr,
    output [31:0] csrUpdates_12_data,
    output csrUpdates_13_valid,
    output [11:0] csrUpdates_13_addr,
    output [31:0] csrUpdates_13_data,
    output csrUpdates_14_valid,
    output [11:0] csrUpdates_14_addr,
    output [31:0] csrUpdates_14_data,
    output csrUpdates_15_valid,
    output [11:0] csrUpdates_15_addr,
    output [31:0] csrUpdates_15_data,
    output csrUpdates_16_valid,
    output [11:0] csrUpdates_16_addr,
    output [31:0] csrUpdates_16_data,
    output csrUpdates_17_valid,
    output [11:0] csrUpdates_17_addr,
    output [31:0] csrUpdates_17_data,
    output csrUpdates_18_valid,
    output [11:0] csrUpdates_18_addr,
    output [31:0] csrUpdates_18_data,
    output csrUpdates_19_valid,
    output [11:0] csrUpdates_19_addr,
    output [31:0] csrUpdates_19_data,
    output csrUpdates_20_valid,
    output [11:0] csrUpdates_20_addr,
    output [31:0] csrUpdates_20_data,
    output csrUpdates_21_valid,
    output [11:0] csrUpdates_21_addr,
    output [31:0] csrUpdates_21_data,
    output csrUpdates_22_valid,
    output [11:0] csrUpdates_22_addr,
    output [31:0] csrUpdates_22_data,
    output csrUpdates_23_valid,
    output [11:0] csrUpdates_23_addr,
    output [31:0] csrUpdates_23_data,
    output csrUpdates_24_valid,
    output [11:0] csrUpdates_24_addr,
    output [31:0] csrUpdates_24_data,
    output csrUpdates_25_valid,
    output [11:0] csrUpdates_25_addr,
    output [31:0] csrUpdates_25_data,
    output csrUpdates_26_valid,
    output [11:0] csrUpdates_26_addr,
    output [31:0] csrUpdates_26_data,
    output csrUpdates_27_valid,
    output [11:0] csrUpdates_27_addr,
    output [31:0] csrUpdates_27_data,
    output csrUpdates_28_valid,
    output [11:0] csrUpdates_28_addr,
    output [31:0] csrUpdates_28_data,
    output csrUpdates_29_valid,
    output [11:0] csrUpdates_29_addr,
    output [31:0] csrUpdates_29_data,
    output csrUpdates_30_valid,
    output [11:0] csrUpdates_30_addr,
    output [31:0] csrUpdates_30_data,
    output csrUpdates_31_valid,
    output [11:0] csrUpdates_31_addr,
    output [31:0] csrUpdates_31_data,
    output csrUpdates_32_valid,
    output [11:0] csrUpdates_32_addr,
    output [31:0] csrUpdates_32_data,
    output csrUpdates_33_valid,
    output [11:0] csrUpdates_33_addr,
    output [31:0] csrUpdates_33_data,
    output csrUpdates_34_valid,
    output [11:0] csrUpdates_34_addr,
    output [31:0] csrUpdates_34_data,
    output csrUpdates_35_valid,
    output [11:0] csrUpdates_35_addr,
    output [31:0] csrUpdates_35_data,
    output csrUpdates_36_valid,
    output [11:0] csrUpdates_36_addr,
    output [31:0] csrUpdates_36_data,
    output csrUpdates_37_valid,
    output [11:0] csrUpdates_37_addr,
    output [31:0] csrUpdates_37_data,
    output csrUpdates_38_valid,
    output [11:0] csrUpdates_38_addr,
    output [31:0] csrUpdates_38_data,
    output csrUpdates_39_valid,
    output [11:0] csrUpdates_39_addr,
    output [31:0] csrUpdates_39_data,
    output csrUpdates_40_valid,
    output [11:0] csrUpdates_40_addr,
    output [31:0] csrUpdates_40_data,
    output csrUpdates_41_valid,
    output [11:0] csrUpdates_41_addr,
    output [31:0] csrUpdates_41_data,
    output csrUpdates_42_valid,
    output [11:0] csrUpdates_42_addr,
    output [31:0] csrUpdates_42_data,
    output csrUpdates_43_valid,
    output [11:0] csrUpdates_43_addr,
    output [31:0] csrUpdates_43_data,
    output csrUpdates_44_valid,
    output [11:0] csrUpdates_44_addr,
    output [31:0] csrUpdates_44_data,
    output csrUpdates_45_valid,
    output [11:0] csrUpdates_45_addr,
    output [31:0] csrUpdates_45_data,
    output csrUpdates_46_valid,
    output [11:0] csrUpdates_46_addr,
    output [31:0] csrUpdates_46_data,
    output csrUpdates_47_valid,
    output [11:0] csrUpdates_47_addr,
    output [31:0] csrUpdates_47_data,
    output csrUpdates_48_valid,
    output [11:0] csrUpdates_48_addr,
    output [31:0] csrUpdates_48_data,
    output csrUpdates_49_valid,
    output [11:0] csrUpdates_49_addr,
    output [31:0] csrUpdates_49_data,
    output csrUpdates_50_valid,
    output [11:0] csrUpdates_50_addr,
    output [31:0] csrUpdates_50_data,
    output csrUpdates_51_valid,
    output [11:0] csrUpdates_51_addr,
    output [31:0] csrUpdates_51_data,
    output csrUpdates_52_valid,
    output [11:0] csrUpdates_52_addr,
    output [31:0] csrUpdates_52_data,
    output csrUpdates_53_valid,
    output [11:0] csrUpdates_53_addr,
    output [31:0] csrUpdates_53_data,
    output csrUpdates_54_valid,
    output [11:0] csrUpdates_54_addr,
    output [31:0] csrUpdates_54_data,
    output csrUpdates_55_valid,
    output [11:0] csrUpdates_55_addr,
    output [31:0] csrUpdates_55_data,
    output csrUpdates_56_valid,
    output [11:0] csrUpdates_56_addr,
    output [31:0] csrUpdates_56_data,
    output csrUpdates_57_valid,
    output [11:0] csrUpdates_57_addr,
    output [31:0] csrUpdates_57_data,
    output csrUpdates_58_valid,
    output [11:0] csrUpdates_58_addr,
    output [31:0] csrUpdates_58_data,
    output csrUpdates_59_valid,
    output [11:0] csrUpdates_59_addr,
    output [31:0] csrUpdates_59_data,
    output csrUpdates_60_valid,
    output [11:0] csrUpdates_60_addr,
    output [31:0] csrUpdates_60_data,
    output csrUpdates_61_valid,
    output [11:0] csrUpdates_61_addr,
    output [31:0] csrUpdates_61_data,
    output csrUpdates_62_valid,
    output [11:0] csrUpdates_62_addr,
    output [31:0] csrUpdates_62_data,
    output csrUpdates_63_valid,
    output [11:0] csrUpdates_63_addr,
    output [31:0] csrUpdates_63_data,
    output csrUpdates_64_valid,
    output [11:0] csrUpdates_64_addr,
    output [31:0] csrUpdates_64_data,
    output csrUpdates_65_valid,
    output [11:0] csrUpdates_65_addr,
    output [31:0] csrUpdates_65_data,
    output csrUpdates_66_valid,
    output [11:0] csrUpdates_66_addr,
    output [31:0] csrUpdates_66_data,
    output csrUpdates_67_valid,
    output [11:0] csrUpdates_67_addr,
    output [31:0] csrUpdates_67_data,
    output csrUpdates_68_valid,
    output [11:0] csrUpdates_68_addr,
    output [31:0] csrUpdates_68_data,
    output csrUpdates_69_valid,
    output [11:0] csrUpdates_69_addr,
    output [31:0] csrUpdates_69_data,
    output csrUpdates_70_valid,
    output [11:0] csrUpdates_70_addr,
    output [31:0] csrUpdates_70_data,
    output csrUpdates_71_valid,
    output [11:0] csrUpdates_71_addr,
    output [31:0] csrUpdates_71_data,
    output csrUpdates_72_valid,
    output [11:0] csrUpdates_72_addr,
    output [31:0] csrUpdates_72_data,
    output csrUpdates_73_valid,
    output [11:0] csrUpdates_73_addr,
    output [31:0] csrUpdates_73_data,
    output csrUpdates_74_valid,
    output [11:0] csrUpdates_74_addr,
    output [31:0] csrUpdates_74_data,
    output csrUpdates_75_valid,
    output [11:0] csrUpdates_75_addr,
    output [31:0] csrUpdates_75_data,
    output csrUpdates_76_valid,
    output [11:0] csrUpdates_76_addr,
    output [31:0] csrUpdates_76_data,
    output csrUpdates_77_valid,
    output [11:0] csrUpdates_77_addr,
    output [31:0] csrUpdates_77_data,
    output csrUpdates_78_valid,
    output [11:0] csrUpdates_78_addr,
    output [31:0] csrUpdates_78_data,
    output csrUpdates_79_valid,
    output [11:0] csrUpdates_79_addr,
    output [31:0] csrUpdates_79_data,
    output csrUpdates_80_valid,
    output [11:0] csrUpdates_80_addr,
    output [31:0] csrUpdates_80_data,
    output csrUpdates_81_valid,
    output [11:0] csrUpdates_81_addr,
    output [31:0] csrUpdates_81_data,
    output csrUpdates_82_valid,
    output [11:0] csrUpdates_82_addr,
    output [31:0] csrUpdates_82_data,
    output csrUpdates_83_valid,
    output [11:0] csrUpdates_83_addr,
    output [31:0] csrUpdates_83_data,
    output csrUpdates_84_valid,
    output [11:0] csrUpdates_84_addr,
    output [31:0] csrUpdates_84_data,
    output csrUpdates_85_valid,
    output [11:0] csrUpdates_85_addr,
    output [31:0] csrUpdates_85_data,
    output csrUpdates_86_valid,
    output [11:0] csrUpdates_86_addr,
    output [31:0] csrUpdates_86_data,
    output csrUpdates_87_valid,
    output [11:0] csrUpdates_87_addr,
    output [31:0] csrUpdates_87_data,
    output csrUpdates_88_valid,
    output [11:0] csrUpdates_88_addr,
    output [31:0] csrUpdates_88_data,
    output csrUpdates_89_valid,
    output [11:0] csrUpdates_89_addr,
    output [31:0] csrUpdates_89_data,
    output csrUpdates_90_valid,
    output [11:0] csrUpdates_90_addr,
    output [31:0] csrUpdates_90_data,
    output csrUpdates_91_valid,
    output [11:0] csrUpdates_91_addr,
    output [31:0] csrUpdates_91_data,
    output csrUpdates_92_valid,
    output [11:0] csrUpdates_92_addr,
    output [31:0] csrUpdates_92_data,
    output csrUpdates_93_valid,
    output [11:0] csrUpdates_93_addr,
    output [31:0] csrUpdates_93_data,
    output csrUpdates_94_valid,
    output [11:0] csrUpdates_94_addr,
    output [31:0] csrUpdates_94_data,
    output csrUpdates_95_valid,
    output [11:0] csrUpdates_95_addr,
    output [31:0] csrUpdates_95_data,
    output csrUpdates_96_valid,
    output [11:0] csrUpdates_96_addr,
    output [31:0] csrUpdates_96_data,
    output csrUpdates_97_valid,
    output [11:0] csrUpdates_97_addr,
    output [31:0] csrUpdates_97_data,
    output csrUpdates_98_valid,
    output [11:0] csrUpdates_98_addr,
    output [31:0] csrUpdates_98_data,
    output csrUpdates_99_valid,
    output [11:0] csrUpdates_99_addr,
    output [31:0] csrUpdates_99_data,
    output csrUpdates_100_valid,
    output [11:0] csrUpdates_100_addr,
    output [31:0] csrUpdates_100_data,
    output csrUpdates_101_valid,
    output [11:0] csrUpdates_101_addr,
    output [31:0] csrUpdates_101_data);

  (* keep *)rand reg stall;
  (* keep *)rand reg [31:0] imem_data;
  (* keep *)rand reg [31:0] dmem_rdata;
  (* keep *)rand reg [31:0] irq;

`ifdef NERV_FAULT
  (* keep *)rand reg imem_fault;
  (* keep *)rand reg dmem_fault;
`else
  wire imem_fault = 0;
  wire dmem_fault = 0;
`endif

  wire [31:0] rvfi_csr_mstatus_wdata;
  wire [31:0] rvfi_csr_misa_wdata;
  wire [31:0] rvfi_csr_mie_wdata;
  wire [31:0] rvfi_csr_mtvec_wdata;
  wire [31:0] rvfi_csr_mstatush_wdata;
  wire [31:0] rvfi_csr_mscratch_wdata;
  wire [31:0] rvfi_csr_mepc_wdata;
  wire [31:0] rvfi_csr_mcause_wdata;
  wire [31:0] rvfi_csr_mtval_wdata;
  wire [31:0] rvfi_csr_mip_wdata;
  wire [31:0] rvfi_csr_mcycle_wdata;
  wire [31:0] rvfi_csr_minstret_wdata;
  wire [31:0] rvfi_csr_mhpmcounter3_wdata;
  wire [31:0] rvfi_csr_mhpmcounter4_wdata;
  wire [31:0] rvfi_csr_mhpmcounter5_wdata;
  wire [31:0] rvfi_csr_mhpmcounter6_wdata;
  wire [31:0] rvfi_csr_mhpmcounter7_wdata;
  wire [31:0] rvfi_csr_mhpmcounter8_wdata;
  wire [31:0] rvfi_csr_mhpmcounter9_wdata;
  wire [31:0] rvfi_csr_mhpmcounter10_wdata;
  wire [31:0] rvfi_csr_mhpmcounter11_wdata;
  wire [31:0] rvfi_csr_mhpmcounter12_wdata;
  wire [31:0] rvfi_csr_mhpmcounter13_wdata;
  wire [31:0] rvfi_csr_mhpmcounter14_wdata;
  wire [31:0] rvfi_csr_mhpmcounter15_wdata;
  wire [31:0] rvfi_csr_mhpmcounter16_wdata;
  wire [31:0] rvfi_csr_mhpmcounter17_wdata;
  wire [31:0] rvfi_csr_mhpmcounter18_wdata;
  wire [31:0] rvfi_csr_mhpmcounter19_wdata;
  wire [31:0] rvfi_csr_mhpmcounter20_wdata;
  wire [31:0] rvfi_csr_mhpmcounter21_wdata;
  wire [31:0] rvfi_csr_mhpmcounter22_wdata;
  wire [31:0] rvfi_csr_mhpmcounter23_wdata;
  wire [31:0] rvfi_csr_mhpmcounter24_wdata;
  wire [31:0] rvfi_csr_mhpmcounter25_wdata;
  wire [31:0] rvfi_csr_mhpmcounter26_wdata;
  wire [31:0] rvfi_csr_mhpmcounter27_wdata;
  wire [31:0] rvfi_csr_mhpmcounter28_wdata;
  wire [31:0] rvfi_csr_mhpmcounter29_wdata;
  wire [31:0] rvfi_csr_mhpmcounter30_wdata;
  wire [31:0] rvfi_csr_mhpmcounter31_wdata;
  wire [31:0] rvfi_csr_mcycleh_wdata;
  wire [31:0] rvfi_csr_minstreth_wdata;
  wire [31:0] rvfi_csr_mhpmcounter3h_wdata;
  wire [31:0] rvfi_csr_mhpmcounter4h_wdata;
  wire [31:0] rvfi_csr_mhpmcounter5h_wdata;
  wire [31:0] rvfi_csr_mhpmcounter6h_wdata;
  wire [31:0] rvfi_csr_mhpmcounter7h_wdata;
  wire [31:0] rvfi_csr_mhpmcounter8h_wdata;
  wire [31:0] rvfi_csr_mhpmcounter9h_wdata;
  wire [31:0] rvfi_csr_mhpmcounter10h_wdata;
  wire [31:0] rvfi_csr_mhpmcounter11h_wdata;
  wire [31:0] rvfi_csr_mhpmcounter12h_wdata;
  wire [31:0] rvfi_csr_mhpmcounter13h_wdata;
  wire [31:0] rvfi_csr_mhpmcounter14h_wdata;
  wire [31:0] rvfi_csr_mhpmcounter15h_wdata;
  wire [31:0] rvfi_csr_mhpmcounter16h_wdata;
  wire [31:0] rvfi_csr_mhpmcounter17h_wdata;
  wire [31:0] rvfi_csr_mhpmcounter18h_wdata;
  wire [31:0] rvfi_csr_mhpmcounter19h_wdata;
  wire [31:0] rvfi_csr_mhpmcounter20h_wdata;
  wire [31:0] rvfi_csr_mhpmcounter21h_wdata;
  wire [31:0] rvfi_csr_mhpmcounter22h_wdata;
  wire [31:0] rvfi_csr_mhpmcounter23h_wdata;
  wire [31:0] rvfi_csr_mhpmcounter24h_wdata;
  wire [31:0] rvfi_csr_mhpmcounter25h_wdata;
  wire [31:0] rvfi_csr_mhpmcounter26h_wdata;
  wire [31:0] rvfi_csr_mhpmcounter27h_wdata;
  wire [31:0] rvfi_csr_mhpmcounter28h_wdata;
  wire [31:0] rvfi_csr_mhpmcounter29h_wdata;
  wire [31:0] rvfi_csr_mhpmcounter30h_wdata;
  wire [31:0] rvfi_csr_mhpmcounter31h_wdata;
  wire [31:0] rvfi_csr_mhpmevent3_wdata;
  wire [31:0] rvfi_csr_mhpmevent3_rdata;
  wire [31:0] rvfi_csr_mhpmevent4_wdata;
  wire [31:0] rvfi_csr_mhpmevent4_rdata;
  wire [31:0] rvfi_csr_mhpmevent5_wdata;
  wire [31:0] rvfi_csr_mhpmevent5_rdata;
  wire [31:0] rvfi_csr_mhpmevent6_wdata;
  wire [31:0] rvfi_csr_mhpmevent6_rdata;
  wire [31:0] rvfi_csr_mhpmevent7_wdata;
  wire [31:0] rvfi_csr_mhpmevent7_rdata;
  wire [31:0] rvfi_csr_mhpmevent8_wdata;
  wire [31:0] rvfi_csr_mhpmevent8_rdata;
  wire [31:0] rvfi_csr_mhpmevent9_wdata;
  wire [31:0] rvfi_csr_mhpmevent9_rdata;
  wire [31:0] rvfi_csr_mhpmevent10_wdata;
  wire [31:0] rvfi_csr_mhpmevent11_wdata;
  wire [31:0] rvfi_csr_mhpmevent12_wdata;
  wire [31:0] rvfi_csr_mhpmevent13_wdata;
  wire [31:0] rvfi_csr_mhpmevent14_wdata;
  wire [31:0] rvfi_csr_mhpmevent15_wdata;
  wire [31:0] rvfi_csr_mhpmevent16_wdata;
  wire [31:0] rvfi_csr_mhpmevent17_wdata;
  wire [31:0] rvfi_csr_mhpmevent18_wdata;
  wire [31:0] rvfi_csr_mhpmevent19_wdata;
  wire [31:0] rvfi_csr_mhpmevent20_wdata;
  wire [31:0] rvfi_csr_mhpmevent21_wdata;
  wire [31:0] rvfi_csr_mhpmevent22_wdata;
  wire [31:0] rvfi_csr_mhpmevent23_wdata;
  wire [31:0] rvfi_csr_mhpmevent24_wdata;
  wire [31:0] rvfi_csr_mhpmevent25_wdata;
  wire [31:0] rvfi_csr_mhpmevent26_wdata;
  wire [31:0] rvfi_csr_mhpmevent27_wdata;
  wire [31:0] rvfi_csr_mhpmevent28_wdata;
  wire [31:0] rvfi_csr_mhpmevent29_wdata;
  wire [31:0] rvfi_csr_mhpmevent30_wdata;
  wire [31:0] rvfi_csr_mhpmevent31_wdata;
  wire [31:0] rvfi_csr_custom_wdata;
  wire [31:0] rvfi_csr_custom_rdata;
  (* keep *)wire        trap;

  (* keep *)wire [31:0] imem_addr;

  (* keep *)wire        dmem_valid;
  (* keep *)wire [31:0] dmem_addr;
  (* keep *)wire [ 3:0] dmem_wstrb;
  (* keep *)wire [31:0] dmem_wdata;

  (* keep *)wire        rvfi_valid;
  (* keep *)wire [63:0] rvfi_order;
  (* keep *)wire [31:0] rvfi_insn;
  (* keep *)wire        rvfi_trap;
  (* keep *)wire        rvfi_halt;
  (* keep *)wire        rvfi_intr;
  (* keep *)wire [ 1:0] rvfi_mode;
  (* keep *)wire [ 1:0] rvfi_ixl;

  (* keep *)wire [ 4:0] rvfi_rs1_addr;
  (* keep *)wire [ 4:0] rvfi_rs2_addr;
  (* keep *)wire [31:0] rvfi_rs1_rdata;
  (* keep *)wire [31:0] rvfi_rs2_rdata;
  (* keep *)wire [ 4:0] rvfi_rd_addr;
  (* keep *)wire [31:0] rvfi_rd_wdata;

  (* keep *)wire [31:0] rvfi_pc_rdata;
  (* keep *)wire [31:0] rvfi_pc_wdata;

  (* keep *)wire [31:0] rvfi_mem_addr;
  (* keep *)wire [ 3:0] rvfi_mem_rmask;
  (* keep *)wire [ 3:0] rvfi_mem_wmask;
  (* keep *)wire [31:0] rvfi_mem_rdata;
  (* keep *)wire [31:0] rvfi_mem_wdata;

	(* keep *)wire [31:0] rvfi_mem_read_addr;
	(* keep *)wire [ 5:0] rvfi_mem_read_width;
	(* keep *)wire [31:0] rvfi_mem_write_addr;
	(* keep *)wire [ 5:0] rvfi_mem_write_width;

  (* keep *)wire        rvfi_csr_wr;
  (* keep *)wire [11:0] rvfi_csr_addr;
  (* keep *)wire [63:0] rvfi_csr_ndata;

  (* keep *)wire [31:0] rvfi_csr_mvendorid_rdata;
  (* keep *)wire [31:0] rvfi_csr_marchid_rdata;
  (* keep *)wire [31:0] rvfi_csr_mimpid_rdata;
  (* keep *)wire [31:0] rvfi_csr_mhartid_rdata;
  (* keep *)wire [31:0] rvfi_csr_mconfigptr_rdata;

  (* keep *)wire [31:0] rvfi_csr_mstatus_rdata;
  (* keep *)wire [31:0] rvfi_csr_misa_rdata;
  (* keep *)wire [31:0] rvfi_csr_mie_rdata;
  (* keep *)wire [31:0] rvfi_csr_mtvec_rdata;
  (* keep *)wire [31:0] rvfi_csr_mstatush_rdata;

  (* keep *)wire [31:0] rvfi_csr_mscratch_rdata;
  (* keep *)wire [31:0] rvfi_csr_mepc_rdata;
  (* keep *)wire [31:0] rvfi_csr_mcause_rdata;
  (* keep *)wire [31:0] rvfi_csr_mtval_rdata;
  (* keep *)wire [31:0] rvfi_csr_mip_rdata;

  (* keep *)wire [31:0] rvfi_csr_pmpcfg0_rdata;
  (* keep *)wire [31:0] rvfi_csr_pmpcfg1_rdata;
  (* keep *)wire [31:0] rvfi_csr_pmpcfg2_rdata;
  (* keep *)wire [31:0] rvfi_csr_pmpcfg3_rdata;
  (* keep *)wire [31:0] rvfi_csr_pmpcfg4_rdata;
  (* keep *)wire [31:0] rvfi_csr_pmpcfg5_rdata;
  (* keep *)wire [31:0] rvfi_csr_pmpcfg6_rdata;
  (* keep *)wire [31:0] rvfi_csr_pmpcfg7_rdata;
  (* keep *)wire [31:0] rvfi_csr_pmpcfg8_rdata;
  (* keep *)wire [31:0] rvfi_csr_pmpcfg9_rdata;
  (* keep *)wire [31:0] rvfi_csr_pmpcfg10_rdata;
  (* keep *)wire [31:0] rvfi_csr_pmpcfg11_rdata;
  (* keep *)wire [31:0] rvfi_csr_pmpcfg12_rdata;
  (* keep *)wire [31:0] rvfi_csr_pmpcfg13_rdata;
  (* keep *)wire [31:0] rvfi_csr_pmpcfg14_rdata;
  (* keep *)wire [31:0] rvfi_csr_pmpcfg15_rdata;
  (* keep *)wire [31:0] rvfi_csr_pmpaddr0_rdata;
  (* keep *)wire [31:0] rvfi_csr_pmpaddr1_rdata;
  (* keep *)wire [31:0] rvfi_csr_pmpaddr2_rdata;
  (* keep *)wire [31:0] rvfi_csr_pmpaddr3_rdata;
  (* keep *)wire [31:0] rvfi_csr_pmpaddr4_rdata;
  (* keep *)wire [31:0] rvfi_csr_pmpaddr5_rdata;
  (* keep *)wire [31:0] rvfi_csr_pmpaddr6_rdata;
  (* keep *)wire [31:0] rvfi_csr_pmpaddr7_rdata;
  (* keep *)wire [31:0] rvfi_csr_pmpaddr8_rdata;
  (* keep *)wire [31:0] rvfi_csr_pmpaddr9_rdata;
  (* keep *)wire [31:0] rvfi_csr_pmpaddr10_rdata;
  (* keep *)wire [31:0] rvfi_csr_pmpaddr11_rdata;
  (* keep *)wire [31:0] rvfi_csr_pmpaddr12_rdata;
  (* keep *)wire [31:0] rvfi_csr_pmpaddr13_rdata;
  (* keep *)wire [31:0] rvfi_csr_pmpaddr14_rdata;
  (* keep *)wire [31:0] rvfi_csr_pmpaddr15_rdata;
  (* keep *)wire [31:0] rvfi_csr_pmpaddr16_rdata;
  (* keep *)wire [31:0] rvfi_csr_pmpaddr17_rdata;
  (* keep *)wire [31:0] rvfi_csr_pmpaddr18_rdata;
  (* keep *)wire [31:0] rvfi_csr_pmpaddr19_rdata;
  (* keep *)wire [31:0] rvfi_csr_pmpaddr20_rdata;
  (* keep *)wire [31:0] rvfi_csr_pmpaddr21_rdata;
  (* keep *)wire [31:0] rvfi_csr_pmpaddr22_rdata;
  (* keep *)wire [31:0] rvfi_csr_pmpaddr23_rdata;
  (* keep *)wire [31:0] rvfi_csr_pmpaddr24_rdata;
  (* keep *)wire [31:0] rvfi_csr_pmpaddr25_rdata;
  (* keep *)wire [31:0] rvfi_csr_pmpaddr26_rdata;
  (* keep *)wire [31:0] rvfi_csr_pmpaddr27_rdata;
  (* keep *)wire [31:0] rvfi_csr_pmpaddr28_rdata;
  (* keep *)wire [31:0] rvfi_csr_pmpaddr29_rdata;
  (* keep *)wire [31:0] rvfi_csr_pmpaddr30_rdata;
  (* keep *)wire [31:0] rvfi_csr_pmpaddr31_rdata;
  (* keep *)wire [31:0] rvfi_csr_pmpaddr32_rdata;
  (* keep *)wire [31:0] rvfi_csr_pmpaddr33_rdata;
  (* keep *)wire [31:0] rvfi_csr_pmpaddr34_rdata;
  (* keep *)wire [31:0] rvfi_csr_pmpaddr35_rdata;
  (* keep *)wire [31:0] rvfi_csr_pmpaddr36_rdata;
  (* keep *)wire [31:0] rvfi_csr_pmpaddr37_rdata;
  (* keep *)wire [31:0] rvfi_csr_pmpaddr38_rdata;
  (* keep *)wire [31:0] rvfi_csr_pmpaddr39_rdata;
  (* keep *)wire [31:0] rvfi_csr_pmpaddr40_rdata;
  (* keep *)wire [31:0] rvfi_csr_pmpaddr41_rdata;
  (* keep *)wire [31:0] rvfi_csr_pmpaddr42_rdata;
  (* keep *)wire [31:0] rvfi_csr_pmpaddr43_rdata;
  (* keep *)wire [31:0] rvfi_csr_pmpaddr44_rdata;
  (* keep *)wire [31:0] rvfi_csr_pmpaddr45_rdata;
  (* keep *)wire [31:0] rvfi_csr_pmpaddr46_rdata;
  (* keep *)wire [31:0] rvfi_csr_pmpaddr47_rdata;
  (* keep *)wire [31:0] rvfi_csr_pmpaddr48_rdata;
  (* keep *)wire [31:0] rvfi_csr_pmpaddr49_rdata;
  (* keep *)wire [31:0] rvfi_csr_pmpaddr50_rdata;
  (* keep *)wire [31:0] rvfi_csr_pmpaddr51_rdata;
  (* keep *)wire [31:0] rvfi_csr_pmpaddr52_rdata;
  (* keep *)wire [31:0] rvfi_csr_pmpaddr53_rdata;
  (* keep *)wire [31:0] rvfi_csr_pmpaddr54_rdata;
  (* keep *)wire [31:0] rvfi_csr_pmpaddr55_rdata;
  (* keep *)wire [31:0] rvfi_csr_pmpaddr56_rdata;
  (* keep *)wire [31:0] rvfi_csr_pmpaddr57_rdata;
  (* keep *)wire [31:0] rvfi_csr_pmpaddr58_rdata;
  (* keep *)wire [31:0] rvfi_csr_pmpaddr59_rdata;
  (* keep *)wire [31:0] rvfi_csr_pmpaddr60_rdata;
  (* keep *)wire [31:0] rvfi_csr_pmpaddr61_rdata;
  (* keep *)wire [31:0] rvfi_csr_pmpaddr62_rdata;
  (* keep *)wire [31:0] rvfi_csr_pmpaddr63_rdata;

  (* keep *)wire [31:0] rvfi_csr_mcycle_rdata;
  (* keep *)wire [31:0] rvfi_csr_minstret_rdata;
  (* keep *)wire [31:0] rvfi_csr_mhpmcounter3_rdata;
  (* keep *)wire [31:0] rvfi_csr_mhpmcounter4_rdata;
  (* keep *)wire [31:0] rvfi_csr_mhpmcounter5_rdata;
  (* keep *)wire [31:0] rvfi_csr_mhpmcounter6_rdata;
  (* keep *)wire [31:0] rvfi_csr_mhpmcounter7_rdata;
  (* keep *)wire [31:0] rvfi_csr_mhpmcounter8_rdata;
  (* keep *)wire [31:0] rvfi_csr_mhpmcounter9_rdata;
  (* keep *)wire [31:0] rvfi_csr_mhpmcounter10_rdata;
  (* keep *)wire [31:0] rvfi_csr_mhpmcounter11_rdata;
  (* keep *)wire [31:0] rvfi_csr_mhpmcounter12_rdata;
  (* keep *)wire [31:0] rvfi_csr_mhpmcounter13_rdata;
  (* keep *)wire [31:0] rvfi_csr_mhpmcounter14_rdata;
  (* keep *)wire [31:0] rvfi_csr_mhpmcounter15_rdata;
  (* keep *)wire [31:0] rvfi_csr_mhpmcounter16_rdata;
  (* keep *)wire [31:0] rvfi_csr_mhpmcounter17_rdata;
  (* keep *)wire [31:0] rvfi_csr_mhpmcounter18_rdata;
  (* keep *)wire [31:0] rvfi_csr_mhpmcounter19_rdata;
  (* keep *)wire [31:0] rvfi_csr_mhpmcounter20_rdata;
  (* keep *)wire [31:0] rvfi_csr_mhpmcounter21_rdata;
  (* keep *)wire [31:0] rvfi_csr_mhpmcounter22_rdata;
  (* keep *)wire [31:0] rvfi_csr_mhpmcounter23_rdata;
  (* keep *)wire [31:0] rvfi_csr_mhpmcounter24_rdata;
  (* keep *)wire [31:0] rvfi_csr_mhpmcounter25_rdata;
  (* keep *)wire [31:0] rvfi_csr_mhpmcounter26_rdata;
  (* keep *)wire [31:0] rvfi_csr_mhpmcounter27_rdata;
  (* keep *)wire [31:0] rvfi_csr_mhpmcounter28_rdata;
  (* keep *)wire [31:0] rvfi_csr_mhpmcounter29_rdata;
  (* keep *)wire [31:0] rvfi_csr_mhpmcounter30_rdata;
  (* keep *)wire [31:0] rvfi_csr_mhpmcounter31_rdata;
  (* keep *)wire [31:0] rvfi_csr_mcycleh_rdata;
  (* keep *)wire [31:0] rvfi_csr_minstreth_rdata;
  (* keep *)wire [31:0] rvfi_csr_mhpmcounter3h_rdata;
  (* keep *)wire [31:0] rvfi_csr_mhpmcounter4h_rdata;
  (* keep *)wire [31:0] rvfi_csr_mhpmcounter5h_rdata;
  (* keep *)wire [31:0] rvfi_csr_mhpmcounter6h_rdata;
  (* keep *)wire [31:0] rvfi_csr_mhpmcounter7h_rdata;
  (* keep *)wire [31:0] rvfi_csr_mhpmcounter8h_rdata;
  (* keep *)wire [31:0] rvfi_csr_mhpmcounter9h_rdata;
  (* keep *)wire [31:0] rvfi_csr_mhpmcounter10h_rdata;
  (* keep *)wire [31:0] rvfi_csr_mhpmcounter11h_rdata;
  (* keep *)wire [31:0] rvfi_csr_mhpmcounter12h_rdata;
  (* keep *)wire [31:0] rvfi_csr_mhpmcounter13h_rdata;
  (* keep *)wire [31:0] rvfi_csr_mhpmcounter14h_rdata;
  (* keep *)wire [31:0] rvfi_csr_mhpmcounter15h_rdata;
  (* keep *)wire [31:0] rvfi_csr_mhpmcounter16h_rdata;
  (* keep *)wire [31:0] rvfi_csr_mhpmcounter17h_rdata;
  (* keep *)wire [31:0] rvfi_csr_mhpmcounter18h_rdata;
  (* keep *)wire [31:0] rvfi_csr_mhpmcounter19h_rdata;
  (* keep *)wire [31:0] rvfi_csr_mhpmcounter20h_rdata;
  (* keep *)wire [31:0] rvfi_csr_mhpmcounter21h_rdata;
  (* keep *)wire [31:0] rvfi_csr_mhpmcounter22h_rdata;
  (* keep *)wire [31:0] rvfi_csr_mhpmcounter23h_rdata;
  (* keep *)wire [31:0] rvfi_csr_mhpmcounter24h_rdata;
  (* keep *)wire [31:0] rvfi_csr_mhpmcounter25h_rdata;
  (* keep *)wire [31:0] rvfi_csr_mhpmcounter26h_rdata;
  (* keep *)wire [31:0] rvfi_csr_mhpmcounter27h_rdata;
  (* keep *)wire [31:0] rvfi_csr_mhpmcounter28h_rdata;
  (* keep *)wire [31:0] rvfi_csr_mhpmcounter29h_rdata;
  (* keep *)wire [31:0] rvfi_csr_mhpmcounter30h_rdata;
  (* keep *)wire [31:0] rvfi_csr_mhpmcounter31h_rdata;

  (* keep *)wire [31:0] rvfi_csr_mhpmevent3_rdata;
  (* keep *)wire [31:0] rvfi_csr_mhpmevent4_rdata;
  (* keep *)wire [31:0] rvfi_csr_mhpmevent5_rdata;
  (* keep *)wire [31:0] rvfi_csr_mhpmevent6_rdata;
  (* keep *)wire [31:0] rvfi_csr_mhpmevent7_rdata;
  (* keep *)wire [31:0] rvfi_csr_mhpmevent8_rdata;
  (* keep *)wire [31:0] rvfi_csr_mhpmevent9_rdata;
  (* keep *)wire [31:0] rvfi_csr_mhpmevent10_rdata;
  (* keep *)wire [31:0] rvfi_csr_mhpmevent11_rdata;
  (* keep *)wire [31:0] rvfi_csr_mhpmevent12_rdata;
  (* keep *)wire [31:0] rvfi_csr_mhpmevent13_rdata;
  (* keep *)wire [31:0] rvfi_csr_mhpmevent14_rdata;
  (* keep *)wire [31:0] rvfi_csr_mhpmevent15_rdata;
  (* keep *)wire [31:0] rvfi_csr_mhpmevent16_rdata;
  (* keep *)wire [31:0] rvfi_csr_mhpmevent17_rdata;
  (* keep *)wire [31:0] rvfi_csr_mhpmevent18_rdata;
  (* keep *)wire [31:0] rvfi_csr_mhpmevent19_rdata;
  (* keep *)wire [31:0] rvfi_csr_mhpmevent20_rdata;
  (* keep *)wire [31:0] rvfi_csr_mhpmevent21_rdata;
  (* keep *)wire [31:0] rvfi_csr_mhpmevent22_rdata;
  (* keep *)wire [31:0] rvfi_csr_mhpmevent23_rdata;
  (* keep *)wire [31:0] rvfi_csr_mhpmevent24_rdata;
  (* keep *)wire [31:0] rvfi_csr_mhpmevent25_rdata;
  (* keep *)wire [31:0] rvfi_csr_mhpmevent26_rdata;
  (* keep *)wire [31:0] rvfi_csr_mhpmevent27_rdata;
  (* keep *)wire [31:0] rvfi_csr_mhpmevent28_rdata;
  (* keep *)wire [31:0] rvfi_csr_mhpmevent29_rdata;
  (* keep *)wire [31:0] rvfi_csr_mhpmevent30_rdata;
  (* keep *)wire [31:0] rvfi_csr_mhpmevent31_rdata;

  nerv #(
      .RESET_ADDR(32'h8000_0000),
      .NUMREGS(32)
  ) uut (
      .clock(clock),
      .reset(reset),
      .stall(stall),
      .trap (trap),

      .imem_addr(imem_addr),
      .imem_data(imem_data),

      .dmem_valid(dmem_valid),
      .dmem_addr (dmem_addr),
      .dmem_wstrb(dmem_wstrb),
      .dmem_wdata(dmem_wdata),
      .dmem_rdata(dmem_rdata),

`ifdef NERV_FAULT
      .imem_fault(imem_fault),
      .dmem_fault(dmem_fault),
`endif

      .irq(32'b0),

      .rvfi_valid(rvfi_valid),
      .rvfi_order(rvfi_order),
      .rvfi_insn (rvfi_insn),
      .rvfi_trap (rvfi_trap),
      .rvfi_halt (rvfi_halt),
      .rvfi_intr (rvfi_intr),
      .rvfi_mode (rvfi_mode),
      .rvfi_ixl  (rvfi_ixl),

      .rvfi_rs1_addr (rvfi_rs1_addr),
      .rvfi_rs2_addr (rvfi_rs2_addr),
      .rvfi_rs1_rdata(rvfi_rs1_rdata),
      .rvfi_rs2_rdata(rvfi_rs2_rdata),
      .rvfi_rd_addr  (rvfi_rd_addr),
      .rvfi_rd_wdata (rvfi_rd_wdata),

      .rvfi_pc_rdata(rvfi_pc_rdata),
      .rvfi_pc_wdata(rvfi_pc_wdata),

      .rvfi_mem_addr (rvfi_mem_addr),
      .rvfi_mem_rmask(rvfi_mem_rmask),
      .rvfi_mem_wmask(rvfi_mem_wmask),
      .rvfi_mem_rdata(rvfi_mem_rdata),
      .rvfi_mem_wdata(rvfi_mem_wdata),

	    .rvfi_mem_read_addr(rvfi_mem_read_addr),
	    .rvfi_mem_read_width(rvfi_mem_read_width),
	    .rvfi_mem_write_addr(rvfi_mem_write_addr),
	    .rvfi_mem_write_width(rvfi_mem_write_width),

      .rvfi_csr_mstatus_wdata(rvfi_csr_mstatus_wdata),
      .rvfi_csr_misa_wdata(rvfi_csr_misa_wdata),
      .rvfi_csr_mie_wdata(rvfi_csr_mie_wdata),
      .rvfi_csr_mtvec_wdata(rvfi_csr_mtvec_wdata),
      .rvfi_csr_mstatush_wdata(rvfi_csr_mstatush_wdata),
      .rvfi_csr_mscratch_wdata(rvfi_csr_mscratch_wdata),
      .rvfi_csr_mepc_wdata(rvfi_csr_mepc_wdata),
      .rvfi_csr_mcause_wdata(rvfi_csr_mcause_wdata),
      .rvfi_csr_mtval_wdata(rvfi_csr_mtval_wdata),
      .rvfi_csr_mip_wdata(rvfi_csr_mip_wdata),
      .rvfi_csr_mcycle_wdata(rvfi_csr_mcycle_wdata),
      .rvfi_csr_minstret_wdata(rvfi_csr_minstret_wdata),
      .rvfi_csr_mhpmcounter3_wdata(rvfi_csr_mhpmcounter3_wdata),
      .rvfi_csr_mhpmcounter4_wdata(rvfi_csr_mhpmcounter4_wdata),
      .rvfi_csr_mhpmcounter5_wdata(rvfi_csr_mhpmcounter5_wdata),
      .rvfi_csr_mhpmcounter6_wdata(rvfi_csr_mhpmcounter6_wdata),
      .rvfi_csr_mhpmcounter7_wdata(rvfi_csr_mhpmcounter7_wdata),
      .rvfi_csr_mhpmcounter8_wdata(rvfi_csr_mhpmcounter8_wdata),
      .rvfi_csr_mhpmcounter9_wdata(rvfi_csr_mhpmcounter9_wdata),
      .rvfi_csr_mhpmcounter10_wdata(rvfi_csr_mhpmcounter10_wdata),
      .rvfi_csr_mhpmcounter11_wdata(rvfi_csr_mhpmcounter11_wdata),
      .rvfi_csr_mhpmcounter12_wdata(rvfi_csr_mhpmcounter12_wdata),
      .rvfi_csr_mhpmcounter13_wdata(rvfi_csr_mhpmcounter13_wdata),
      .rvfi_csr_mhpmcounter14_wdata(rvfi_csr_mhpmcounter14_wdata),
      .rvfi_csr_mhpmcounter15_wdata(rvfi_csr_mhpmcounter15_wdata),
      .rvfi_csr_mhpmcounter16_wdata(rvfi_csr_mhpmcounter16_wdata),
      .rvfi_csr_mhpmcounter17_wdata(rvfi_csr_mhpmcounter17_wdata),
      .rvfi_csr_mhpmcounter18_wdata(rvfi_csr_mhpmcounter18_wdata),
      .rvfi_csr_mhpmcounter19_wdata(rvfi_csr_mhpmcounter19_wdata),
      .rvfi_csr_mhpmcounter20_wdata(rvfi_csr_mhpmcounter20_wdata),
      .rvfi_csr_mhpmcounter21_wdata(rvfi_csr_mhpmcounter21_wdata),
      .rvfi_csr_mhpmcounter22_wdata(rvfi_csr_mhpmcounter22_wdata),
      .rvfi_csr_mhpmcounter23_wdata(rvfi_csr_mhpmcounter23_wdata),
      .rvfi_csr_mhpmcounter24_wdata(rvfi_csr_mhpmcounter24_wdata),
      .rvfi_csr_mhpmcounter25_wdata(rvfi_csr_mhpmcounter25_wdata),
      .rvfi_csr_mhpmcounter26_wdata(rvfi_csr_mhpmcounter26_wdata),
      .rvfi_csr_mhpmcounter27_wdata(rvfi_csr_mhpmcounter27_wdata),
      .rvfi_csr_mhpmcounter28_wdata(rvfi_csr_mhpmcounter28_wdata),
      .rvfi_csr_mhpmcounter29_wdata(rvfi_csr_mhpmcounter29_wdata),
      .rvfi_csr_mhpmcounter30_wdata(rvfi_csr_mhpmcounter30_wdata),
      .rvfi_csr_mhpmcounter31_wdata(rvfi_csr_mhpmcounter31_wdata),
      .rvfi_csr_mcycleh_wdata(rvfi_csr_mcycleh_wdata),
      .rvfi_csr_minstreth_wdata(rvfi_csr_minstreth_wdata),
      .rvfi_csr_mhpmcounter3h_wdata(rvfi_csr_mhpmcounter3h_wdata),
      .rvfi_csr_mhpmcounter4h_wdata(rvfi_csr_mhpmcounter4h_wdata),
      .rvfi_csr_mhpmcounter5h_wdata(rvfi_csr_mhpmcounter5h_wdata),
      .rvfi_csr_mhpmcounter6h_wdata(rvfi_csr_mhpmcounter6h_wdata),
      .rvfi_csr_mhpmcounter7h_wdata(rvfi_csr_mhpmcounter7h_wdata),
      .rvfi_csr_mhpmcounter8h_wdata(rvfi_csr_mhpmcounter8h_wdata),
      .rvfi_csr_mhpmcounter9h_wdata(rvfi_csr_mhpmcounter9h_wdata),
      .rvfi_csr_mhpmcounter10h_wdata(rvfi_csr_mhpmcounter10h_wdata),
      .rvfi_csr_mhpmcounter11h_wdata(rvfi_csr_mhpmcounter11h_wdata),
      .rvfi_csr_mhpmcounter12h_wdata(rvfi_csr_mhpmcounter12h_wdata),
      .rvfi_csr_mhpmcounter13h_wdata(rvfi_csr_mhpmcounter13h_wdata),
      .rvfi_csr_mhpmcounter14h_wdata(rvfi_csr_mhpmcounter14h_wdata),
      .rvfi_csr_mhpmcounter15h_wdata(rvfi_csr_mhpmcounter15h_wdata),
      .rvfi_csr_mhpmcounter16h_wdata(rvfi_csr_mhpmcounter16h_wdata),
      .rvfi_csr_mhpmcounter17h_wdata(rvfi_csr_mhpmcounter17h_wdata),
      .rvfi_csr_mhpmcounter18h_wdata(rvfi_csr_mhpmcounter18h_wdata),
      .rvfi_csr_mhpmcounter19h_wdata(rvfi_csr_mhpmcounter19h_wdata),
      .rvfi_csr_mhpmcounter20h_wdata(rvfi_csr_mhpmcounter20h_wdata),
      .rvfi_csr_mhpmcounter21h_wdata(rvfi_csr_mhpmcounter21h_wdata),
      .rvfi_csr_mhpmcounter22h_wdata(rvfi_csr_mhpmcounter22h_wdata),
      .rvfi_csr_mhpmcounter23h_wdata(rvfi_csr_mhpmcounter23h_wdata),
      .rvfi_csr_mhpmcounter24h_wdata(rvfi_csr_mhpmcounter24h_wdata),
      .rvfi_csr_mhpmcounter25h_wdata(rvfi_csr_mhpmcounter25h_wdata),
      .rvfi_csr_mhpmcounter26h_wdata(rvfi_csr_mhpmcounter26h_wdata),
      .rvfi_csr_mhpmcounter27h_wdata(rvfi_csr_mhpmcounter27h_wdata),
      .rvfi_csr_mhpmcounter28h_wdata(rvfi_csr_mhpmcounter28h_wdata),
      .rvfi_csr_mhpmcounter29h_wdata(rvfi_csr_mhpmcounter29h_wdata),
      .rvfi_csr_mhpmcounter30h_wdata(rvfi_csr_mhpmcounter30h_wdata),
      .rvfi_csr_mhpmcounter31h_wdata(rvfi_csr_mhpmcounter31h_wdata),
      .rvfi_csr_mhpmevent3_wdata(rvfi_csr_mhpmevent3_wdata),
      .rvfi_csr_mhpmevent3_rdata(rvfi_csr_mhpmevent3_rdata),
      .rvfi_csr_mhpmevent4_wdata(rvfi_csr_mhpmevent4_wdata),
      .rvfi_csr_mhpmevent4_rdata(rvfi_csr_mhpmevent4_rdata),
      .rvfi_csr_mhpmevent5_wdata(rvfi_csr_mhpmevent5_wdata),
      .rvfi_csr_mhpmevent5_rdata(rvfi_csr_mhpmevent5_rdata),
      .rvfi_csr_mhpmevent6_wdata(rvfi_csr_mhpmevent6_wdata),
      .rvfi_csr_mhpmevent6_rdata(rvfi_csr_mhpmevent6_rdata),
      .rvfi_csr_mhpmevent7_wdata(rvfi_csr_mhpmevent7_wdata),
      .rvfi_csr_mhpmevent7_rdata(rvfi_csr_mhpmevent7_rdata),
      .rvfi_csr_mhpmevent8_wdata(rvfi_csr_mhpmevent8_wdata),
      .rvfi_csr_mhpmevent8_rdata(rvfi_csr_mhpmevent8_rdata),
      .rvfi_csr_mhpmevent9_wdata(rvfi_csr_mhpmevent9_wdata),
      .rvfi_csr_mhpmevent9_rdata(rvfi_csr_mhpmevent9_rdata),
      .rvfi_csr_mhpmevent10_wdata(rvfi_csr_mhpmevent10_wdata),
      .rvfi_csr_mhpmevent11_wdata(rvfi_csr_mhpmevent11_wdata),
      .rvfi_csr_mhpmevent12_wdata(rvfi_csr_mhpmevent12_wdata),
      .rvfi_csr_mhpmevent13_wdata(rvfi_csr_mhpmevent13_wdata),
      .rvfi_csr_mhpmevent14_wdata(rvfi_csr_mhpmevent14_wdata),
      .rvfi_csr_mhpmevent15_wdata(rvfi_csr_mhpmevent15_wdata),
      .rvfi_csr_mhpmevent16_wdata(rvfi_csr_mhpmevent16_wdata),
      .rvfi_csr_mhpmevent17_wdata(rvfi_csr_mhpmevent17_wdata),
      .rvfi_csr_mhpmevent18_wdata(rvfi_csr_mhpmevent18_wdata),
      .rvfi_csr_mhpmevent19_wdata(rvfi_csr_mhpmevent19_wdata),
      .rvfi_csr_mhpmevent20_wdata(rvfi_csr_mhpmevent20_wdata),
      .rvfi_csr_mhpmevent21_wdata(rvfi_csr_mhpmevent21_wdata),
      .rvfi_csr_mhpmevent22_wdata(rvfi_csr_mhpmevent22_wdata),
      .rvfi_csr_mhpmevent23_wdata(rvfi_csr_mhpmevent23_wdata),
      .rvfi_csr_mhpmevent24_wdata(rvfi_csr_mhpmevent24_wdata),
      .rvfi_csr_mhpmevent25_wdata(rvfi_csr_mhpmevent25_wdata),
      .rvfi_csr_mhpmevent26_wdata(rvfi_csr_mhpmevent26_wdata),
      .rvfi_csr_mhpmevent27_wdata(rvfi_csr_mhpmevent27_wdata),
      .rvfi_csr_mhpmevent28_wdata(rvfi_csr_mhpmevent28_wdata),
      .rvfi_csr_mhpmevent29_wdata(rvfi_csr_mhpmevent29_wdata),
      .rvfi_csr_mhpmevent30_wdata(rvfi_csr_mhpmevent30_wdata),
      .rvfi_csr_mhpmevent31_wdata(rvfi_csr_mhpmevent31_wdata),
      .rvfi_csr_custom_wdata(rvfi_csr_custom_wdata),
      .rvfi_csr_custom_rdata(rvfi_csr_custom_rdata),
      .rvfi_csr_wr(rvfi_csr_wr),
      .rvfi_csr_addr(rvfi_csr_addr),
      .rvfi_csr_ndata(rvfi_csr_ndata),

      .rvfi_csr_mvendorid_rdata(rvfi_csr_mvendorid_rdata),
      .rvfi_csr_marchid_rdata(rvfi_csr_marchid_rdata),
      .rvfi_csr_mimpid_rdata(rvfi_csr_mimpid_rdata),
      .rvfi_csr_mhartid_rdata(rvfi_csr_mhartid_rdata),
      .rvfi_csr_mconfigptr_rdata(rvfi_csr_mconfigptr_rdata),

      .rvfi_csr_mstatus_rdata(rvfi_csr_mstatus_rdata),
      .rvfi_csr_misa_rdata(rvfi_csr_misa_rdata),
      .rvfi_csr_mie_rdata(rvfi_csr_mie_rdata),
      .rvfi_csr_mtvec_rdata(rvfi_csr_mtvec_rdata),
      .rvfi_csr_mstatush_rdata(rvfi_csr_mstatush_rdata),

      .rvfi_csr_mscratch_rdata(rvfi_csr_mscratch_rdata),
      .rvfi_csr_mepc_rdata(rvfi_csr_mepc_rdata),
      .rvfi_csr_mcause_rdata(rvfi_csr_mcause_rdata),
      .rvfi_csr_mtval_rdata(rvfi_csr_mtval_rdata),
      .rvfi_csr_mip_rdata(rvfi_csr_mip_rdata),

      .rvfi_csr_pmpcfg0_rdata  (rvfi_csr_pmpcfg0_rdata),
      .rvfi_csr_pmpcfg1_rdata  (rvfi_csr_pmpcfg1_rdata),
      .rvfi_csr_pmpcfg2_rdata  (rvfi_csr_pmpcfg2_rdata),
      .rvfi_csr_pmpcfg3_rdata  (rvfi_csr_pmpcfg3_rdata),
      .rvfi_csr_pmpcfg4_rdata  (rvfi_csr_pmpcfg4_rdata),
      .rvfi_csr_pmpcfg5_rdata  (rvfi_csr_pmpcfg5_rdata),
      .rvfi_csr_pmpcfg6_rdata  (rvfi_csr_pmpcfg6_rdata),
      .rvfi_csr_pmpcfg7_rdata  (rvfi_csr_pmpcfg7_rdata),
      .rvfi_csr_pmpcfg8_rdata  (rvfi_csr_pmpcfg8_rdata),
      .rvfi_csr_pmpcfg9_rdata  (rvfi_csr_pmpcfg9_rdata),
      .rvfi_csr_pmpcfg10_rdata (rvfi_csr_pmpcfg10_rdata),
      .rvfi_csr_pmpcfg11_rdata (rvfi_csr_pmpcfg11_rdata),
      .rvfi_csr_pmpcfg12_rdata (rvfi_csr_pmpcfg12_rdata),
      .rvfi_csr_pmpcfg13_rdata (rvfi_csr_pmpcfg13_rdata),
      .rvfi_csr_pmpcfg14_rdata (rvfi_csr_pmpcfg14_rdata),
      .rvfi_csr_pmpcfg15_rdata (rvfi_csr_pmpcfg15_rdata),
      .rvfi_csr_pmpaddr0_rdata (rvfi_csr_pmpaddr0_rdata),
      .rvfi_csr_pmpaddr1_rdata (rvfi_csr_pmpaddr1_rdata),
      .rvfi_csr_pmpaddr2_rdata (rvfi_csr_pmpaddr2_rdata),
      .rvfi_csr_pmpaddr3_rdata (rvfi_csr_pmpaddr3_rdata),
      .rvfi_csr_pmpaddr4_rdata (rvfi_csr_pmpaddr4_rdata),
      .rvfi_csr_pmpaddr5_rdata (rvfi_csr_pmpaddr5_rdata),
      .rvfi_csr_pmpaddr6_rdata (rvfi_csr_pmpaddr6_rdata),
      .rvfi_csr_pmpaddr7_rdata (rvfi_csr_pmpaddr7_rdata),
      .rvfi_csr_pmpaddr8_rdata (rvfi_csr_pmpaddr8_rdata),
      .rvfi_csr_pmpaddr9_rdata (rvfi_csr_pmpaddr9_rdata),
      .rvfi_csr_pmpaddr10_rdata(rvfi_csr_pmpaddr10_rdata),
      .rvfi_csr_pmpaddr11_rdata(rvfi_csr_pmpaddr11_rdata),
      .rvfi_csr_pmpaddr12_rdata(rvfi_csr_pmpaddr12_rdata),
      .rvfi_csr_pmpaddr13_rdata(rvfi_csr_pmpaddr13_rdata),
      .rvfi_csr_pmpaddr14_rdata(rvfi_csr_pmpaddr14_rdata),
      .rvfi_csr_pmpaddr15_rdata(rvfi_csr_pmpaddr15_rdata),
      .rvfi_csr_pmpaddr16_rdata(rvfi_csr_pmpaddr16_rdata),
      .rvfi_csr_pmpaddr17_rdata(rvfi_csr_pmpaddr17_rdata),
      .rvfi_csr_pmpaddr18_rdata(rvfi_csr_pmpaddr18_rdata),
      .rvfi_csr_pmpaddr19_rdata(rvfi_csr_pmpaddr19_rdata),
      .rvfi_csr_pmpaddr20_rdata(rvfi_csr_pmpaddr20_rdata),
      .rvfi_csr_pmpaddr21_rdata(rvfi_csr_pmpaddr21_rdata),
      .rvfi_csr_pmpaddr22_rdata(rvfi_csr_pmpaddr22_rdata),
      .rvfi_csr_pmpaddr23_rdata(rvfi_csr_pmpaddr23_rdata),
      .rvfi_csr_pmpaddr24_rdata(rvfi_csr_pmpaddr24_rdata),
      .rvfi_csr_pmpaddr25_rdata(rvfi_csr_pmpaddr25_rdata),
      .rvfi_csr_pmpaddr26_rdata(rvfi_csr_pmpaddr26_rdata),
      .rvfi_csr_pmpaddr27_rdata(rvfi_csr_pmpaddr27_rdata),
      .rvfi_csr_pmpaddr28_rdata(rvfi_csr_pmpaddr28_rdata),
      .rvfi_csr_pmpaddr29_rdata(rvfi_csr_pmpaddr29_rdata),
      .rvfi_csr_pmpaddr30_rdata(rvfi_csr_pmpaddr30_rdata),
      .rvfi_csr_pmpaddr31_rdata(rvfi_csr_pmpaddr31_rdata),
      .rvfi_csr_pmpaddr32_rdata(rvfi_csr_pmpaddr32_rdata),
      .rvfi_csr_pmpaddr33_rdata(rvfi_csr_pmpaddr33_rdata),
      .rvfi_csr_pmpaddr34_rdata(rvfi_csr_pmpaddr34_rdata),
      .rvfi_csr_pmpaddr35_rdata(rvfi_csr_pmpaddr35_rdata),
      .rvfi_csr_pmpaddr36_rdata(rvfi_csr_pmpaddr36_rdata),
      .rvfi_csr_pmpaddr37_rdata(rvfi_csr_pmpaddr37_rdata),
      .rvfi_csr_pmpaddr38_rdata(rvfi_csr_pmpaddr38_rdata),
      .rvfi_csr_pmpaddr39_rdata(rvfi_csr_pmpaddr39_rdata),
      .rvfi_csr_pmpaddr40_rdata(rvfi_csr_pmpaddr40_rdata),
      .rvfi_csr_pmpaddr41_rdata(rvfi_csr_pmpaddr41_rdata),
      .rvfi_csr_pmpaddr42_rdata(rvfi_csr_pmpaddr42_rdata),
      .rvfi_csr_pmpaddr43_rdata(rvfi_csr_pmpaddr43_rdata),
      .rvfi_csr_pmpaddr44_rdata(rvfi_csr_pmpaddr44_rdata),
      .rvfi_csr_pmpaddr45_rdata(rvfi_csr_pmpaddr45_rdata),
      .rvfi_csr_pmpaddr46_rdata(rvfi_csr_pmpaddr46_rdata),
      .rvfi_csr_pmpaddr47_rdata(rvfi_csr_pmpaddr47_rdata),
      .rvfi_csr_pmpaddr48_rdata(rvfi_csr_pmpaddr48_rdata),
      .rvfi_csr_pmpaddr49_rdata(rvfi_csr_pmpaddr49_rdata),
      .rvfi_csr_pmpaddr50_rdata(rvfi_csr_pmpaddr50_rdata),
      .rvfi_csr_pmpaddr51_rdata(rvfi_csr_pmpaddr51_rdata),
      .rvfi_csr_pmpaddr52_rdata(rvfi_csr_pmpaddr52_rdata),
      .rvfi_csr_pmpaddr53_rdata(rvfi_csr_pmpaddr53_rdata),
      .rvfi_csr_pmpaddr54_rdata(rvfi_csr_pmpaddr54_rdata),
      .rvfi_csr_pmpaddr55_rdata(rvfi_csr_pmpaddr55_rdata),
      .rvfi_csr_pmpaddr56_rdata(rvfi_csr_pmpaddr56_rdata),
      .rvfi_csr_pmpaddr57_rdata(rvfi_csr_pmpaddr57_rdata),
      .rvfi_csr_pmpaddr58_rdata(rvfi_csr_pmpaddr58_rdata),
      .rvfi_csr_pmpaddr59_rdata(rvfi_csr_pmpaddr59_rdata),
      .rvfi_csr_pmpaddr60_rdata(rvfi_csr_pmpaddr60_rdata),
      .rvfi_csr_pmpaddr61_rdata(rvfi_csr_pmpaddr61_rdata),
      .rvfi_csr_pmpaddr62_rdata(rvfi_csr_pmpaddr62_rdata),
      .rvfi_csr_pmpaddr63_rdata(rvfi_csr_pmpaddr63_rdata),

      .rvfi_csr_mcycle_rdata(rvfi_csr_mcycle_rdata),
      .rvfi_csr_minstret_rdata(rvfi_csr_minstret_rdata),
      .rvfi_csr_mhpmcounter3_rdata(rvfi_csr_mhpmcounter3_rdata),
      .rvfi_csr_mhpmcounter4_rdata(rvfi_csr_mhpmcounter4_rdata),
      .rvfi_csr_mhpmcounter5_rdata(rvfi_csr_mhpmcounter5_rdata),
      .rvfi_csr_mhpmcounter6_rdata(rvfi_csr_mhpmcounter6_rdata),
      .rvfi_csr_mhpmcounter7_rdata(rvfi_csr_mhpmcounter7_rdata),
      .rvfi_csr_mhpmcounter8_rdata(rvfi_csr_mhpmcounter8_rdata),
      .rvfi_csr_mhpmcounter9_rdata(rvfi_csr_mhpmcounter9_rdata),
      .rvfi_csr_mhpmcounter10_rdata(rvfi_csr_mhpmcounter10_rdata),
      .rvfi_csr_mhpmcounter11_rdata(rvfi_csr_mhpmcounter11_rdata),
      .rvfi_csr_mhpmcounter12_rdata(rvfi_csr_mhpmcounter12_rdata),
      .rvfi_csr_mhpmcounter13_rdata(rvfi_csr_mhpmcounter13_rdata),
      .rvfi_csr_mhpmcounter14_rdata(rvfi_csr_mhpmcounter14_rdata),
      .rvfi_csr_mhpmcounter15_rdata(rvfi_csr_mhpmcounter15_rdata),
      .rvfi_csr_mhpmcounter16_rdata(rvfi_csr_mhpmcounter16_rdata),
      .rvfi_csr_mhpmcounter17_rdata(rvfi_csr_mhpmcounter17_rdata),
      .rvfi_csr_mhpmcounter18_rdata(rvfi_csr_mhpmcounter18_rdata),
      .rvfi_csr_mhpmcounter19_rdata(rvfi_csr_mhpmcounter19_rdata),
      .rvfi_csr_mhpmcounter20_rdata(rvfi_csr_mhpmcounter20_rdata),
      .rvfi_csr_mhpmcounter21_rdata(rvfi_csr_mhpmcounter21_rdata),
      .rvfi_csr_mhpmcounter22_rdata(rvfi_csr_mhpmcounter22_rdata),
      .rvfi_csr_mhpmcounter23_rdata(rvfi_csr_mhpmcounter23_rdata),
      .rvfi_csr_mhpmcounter24_rdata(rvfi_csr_mhpmcounter24_rdata),
      .rvfi_csr_mhpmcounter25_rdata(rvfi_csr_mhpmcounter25_rdata),
      .rvfi_csr_mhpmcounter26_rdata(rvfi_csr_mhpmcounter26_rdata),
      .rvfi_csr_mhpmcounter27_rdata(rvfi_csr_mhpmcounter27_rdata),
      .rvfi_csr_mhpmcounter28_rdata(rvfi_csr_mhpmcounter28_rdata),
      .rvfi_csr_mhpmcounter29_rdata(rvfi_csr_mhpmcounter29_rdata),
      .rvfi_csr_mhpmcounter30_rdata(rvfi_csr_mhpmcounter30_rdata),
      .rvfi_csr_mhpmcounter31_rdata(rvfi_csr_mhpmcounter31_rdata),
      .rvfi_csr_mcycleh_rdata(rvfi_csr_mcycleh_rdata),
      .rvfi_csr_minstreth_rdata(rvfi_csr_minstreth_rdata),
      .rvfi_csr_mhpmcounter3h_rdata(rvfi_csr_mhpmcounter3h_rdata),
      .rvfi_csr_mhpmcounter4h_rdata(rvfi_csr_mhpmcounter4h_rdata),
      .rvfi_csr_mhpmcounter5h_rdata(rvfi_csr_mhpmcounter5h_rdata),
      .rvfi_csr_mhpmcounter6h_rdata(rvfi_csr_mhpmcounter6h_rdata),
      .rvfi_csr_mhpmcounter7h_rdata(rvfi_csr_mhpmcounter7h_rdata),
      .rvfi_csr_mhpmcounter8h_rdata(rvfi_csr_mhpmcounter8h_rdata),
      .rvfi_csr_mhpmcounter9h_rdata(rvfi_csr_mhpmcounter9h_rdata),
      .rvfi_csr_mhpmcounter10h_rdata(rvfi_csr_mhpmcounter10h_rdata),
      .rvfi_csr_mhpmcounter11h_rdata(rvfi_csr_mhpmcounter11h_rdata),
      .rvfi_csr_mhpmcounter12h_rdata(rvfi_csr_mhpmcounter12h_rdata),
      .rvfi_csr_mhpmcounter13h_rdata(rvfi_csr_mhpmcounter13h_rdata),
      .rvfi_csr_mhpmcounter14h_rdata(rvfi_csr_mhpmcounter14h_rdata),
      .rvfi_csr_mhpmcounter15h_rdata(rvfi_csr_mhpmcounter15h_rdata),
      .rvfi_csr_mhpmcounter16h_rdata(rvfi_csr_mhpmcounter16h_rdata),
      .rvfi_csr_mhpmcounter17h_rdata(rvfi_csr_mhpmcounter17h_rdata),
      .rvfi_csr_mhpmcounter18h_rdata(rvfi_csr_mhpmcounter18h_rdata),
      .rvfi_csr_mhpmcounter19h_rdata(rvfi_csr_mhpmcounter19h_rdata),
      .rvfi_csr_mhpmcounter20h_rdata(rvfi_csr_mhpmcounter20h_rdata),
      .rvfi_csr_mhpmcounter21h_rdata(rvfi_csr_mhpmcounter21h_rdata),
      .rvfi_csr_mhpmcounter22h_rdata(rvfi_csr_mhpmcounter22h_rdata),
      .rvfi_csr_mhpmcounter23h_rdata(rvfi_csr_mhpmcounter23h_rdata),
      .rvfi_csr_mhpmcounter24h_rdata(rvfi_csr_mhpmcounter24h_rdata),
      .rvfi_csr_mhpmcounter25h_rdata(rvfi_csr_mhpmcounter25h_rdata),
      .rvfi_csr_mhpmcounter26h_rdata(rvfi_csr_mhpmcounter26h_rdata),
      .rvfi_csr_mhpmcounter27h_rdata(rvfi_csr_mhpmcounter27h_rdata),
      .rvfi_csr_mhpmcounter28h_rdata(rvfi_csr_mhpmcounter28h_rdata),
      .rvfi_csr_mhpmcounter29h_rdata(rvfi_csr_mhpmcounter29h_rdata),
      .rvfi_csr_mhpmcounter30h_rdata(rvfi_csr_mhpmcounter30h_rdata),
      .rvfi_csr_mhpmcounter31h_rdata(rvfi_csr_mhpmcounter31h_rdata),

      .rvfi_csr_mhpmevent3_rdata (rvfi_csr_mhpmevent3_rdata),
      .rvfi_csr_mhpmevent4_rdata (rvfi_csr_mhpmevent4_rdata),
      .rvfi_csr_mhpmevent5_rdata (rvfi_csr_mhpmevent5_rdata),
      .rvfi_csr_mhpmevent6_rdata (rvfi_csr_mhpmevent6_rdata),
      .rvfi_csr_mhpmevent7_rdata (rvfi_csr_mhpmevent7_rdata),
      .rvfi_csr_mhpmevent8_rdata (rvfi_csr_mhpmevent8_rdata),
      .rvfi_csr_mhpmevent9_rdata (rvfi_csr_mhpmevent9_rdata),
      .rvfi_csr_mhpmevent10_rdata(rvfi_csr_mhpmevent10_rdata),
      .rvfi_csr_mhpmevent11_rdata(rvfi_csr_mhpmevent11_rdata),
      .rvfi_csr_mhpmevent12_rdata(rvfi_csr_mhpmevent12_rdata),
      .rvfi_csr_mhpmevent13_rdata(rvfi_csr_mhpmevent13_rdata),
      .rvfi_csr_mhpmevent14_rdata(rvfi_csr_mhpmevent14_rdata),
      .rvfi_csr_mhpmevent15_rdata(rvfi_csr_mhpmevent15_rdata),
      .rvfi_csr_mhpmevent16_rdata(rvfi_csr_mhpmevent16_rdata),
      .rvfi_csr_mhpmevent17_rdata(rvfi_csr_mhpmevent17_rdata),
      .rvfi_csr_mhpmevent18_rdata(rvfi_csr_mhpmevent18_rdata),
      .rvfi_csr_mhpmevent19_rdata(rvfi_csr_mhpmevent19_rdata),
      .rvfi_csr_mhpmevent20_rdata(rvfi_csr_mhpmevent20_rdata),
      .rvfi_csr_mhpmevent21_rdata(rvfi_csr_mhpmevent21_rdata),
      .rvfi_csr_mhpmevent22_rdata(rvfi_csr_mhpmevent22_rdata),
      .rvfi_csr_mhpmevent23_rdata(rvfi_csr_mhpmevent23_rdata),
      .rvfi_csr_mhpmevent24_rdata(rvfi_csr_mhpmevent24_rdata),
      .rvfi_csr_mhpmevent25_rdata(rvfi_csr_mhpmevent25_rdata),
      .rvfi_csr_mhpmevent26_rdata(rvfi_csr_mhpmevent26_rdata),
      .rvfi_csr_mhpmevent27_rdata(rvfi_csr_mhpmevent27_rdata),
      .rvfi_csr_mhpmevent28_rdata(rvfi_csr_mhpmevent28_rdata),
      .rvfi_csr_mhpmevent29_rdata(rvfi_csr_mhpmevent29_rdata),
      .rvfi_csr_mhpmevent30_rdata(rvfi_csr_mhpmevent30_rdata),
      .rvfi_csr_mhpmevent31_rdata(rvfi_csr_mhpmevent31_rdata),
  );

  assign commit_valid = rvfi_valid;
  assign commit_excp = rvfi_trap;
  assign commit_inst = rvfi_insn;
  assign commit_pc = rvfi_pc_rdata;
  assign commit_npc = rvfi_pc_wdata;

  assign writeback_rs1Addr = rvfi_rs1_addr;
  assign writeback_rs2Addr = rvfi_rs2_addr;
  assign writeback_rs1Data = rvfi_rs1_rdata;
  assign writeback_rs2Data = rvfi_rs2_rdata;
  assign writeback_rdAddr = rvfi_rd_addr;
  assign writeback_rdData = rvfi_rd_wdata;
  assign writeback_csrWr = rvfi_csr_wr;
  assign writeback_csrAddr = rvfi_csr_addr;
  assign writeback_csrNdata = rvfi_csr_ndata;

  assign mem_read_valid = (rvfi_valid && |rvfi_mem_rmask);
  assign mem_read_memWidth = rvfi_mem_read_width;
  assign mem_read_addr = rvfi_mem_read_addr;
  assign mem_read_data = rvfi_mem_rdata;

  assign mem_write_valid = (rvfi_valid && |rvfi_mem_wmask);
  assign mem_write_memWidth = rvfi_mem_write_width;
  assign mem_write_addr = rvfi_mem_write_addr;
  assign mem_write_data = rvfi_mem_wdata >> (rvfi_mem_write_addr[1:0] * 8);

  assign mode = rvfi_mode;
  assign csr_mvendorid = rvfi_csr_mvendorid_rdata;
  assign csr_marchid = rvfi_csr_marchid_rdata;
  assign csr_mimpid = rvfi_csr_mimpid_rdata;
  assign csr_mhartid = rvfi_csr_mhartid_rdata;
  assign csr_mconfigptr = rvfi_csr_mconfigptr_rdata;
  assign csr_mstatus = rvfi_csr_mstatus_rdata;
  assign csr_misa = rvfi_csr_misa_rdata;
  assign csr_mie = rvfi_csr_mie_rdata;
  assign csr_mtvec = rvfi_csr_mtvec_rdata;
  assign csr_mstatush = rvfi_csr_mstatush_rdata;
  assign csr_mscratch = rvfi_csr_mscratch_rdata;
  assign csr_mepc = rvfi_csr_mepc_rdata;
  assign csr_mcause = rvfi_csr_mcause_rdata;
  assign csr_mip = rvfi_csr_mip_rdata;
  assign csr_mtval = rvfi_csr_mtval_rdata;
  assign csr_mseccfg = 32'b0;
  assign csr_mseccfgh = 32'b0;
  assign csr_pmpcfg0 = rvfi_csr_pmpcfg0_rdata;
  assign csr_pmpcfg1 = rvfi_csr_pmpcfg1_rdata;
  assign csr_pmpcfg2 = rvfi_csr_pmpcfg2_rdata;
  assign csr_pmpcfg3 = rvfi_csr_pmpcfg3_rdata;
  assign csr_pmpcfg4 = rvfi_csr_pmpcfg4_rdata;
  assign csr_pmpcfg5 = rvfi_csr_pmpcfg5_rdata;
  assign csr_pmpcfg6 = rvfi_csr_pmpcfg6_rdata;
  assign csr_pmpcfg7 = rvfi_csr_pmpcfg7_rdata;
  assign csr_pmpcfg8 = rvfi_csr_pmpcfg8_rdata;
  assign csr_pmpcfg9 = rvfi_csr_pmpcfg9_rdata;
  assign csr_pmpcfg10 = rvfi_csr_pmpcfg10_rdata;
  assign csr_pmpcfg11 = rvfi_csr_pmpcfg11_rdata;
  assign csr_pmpcfg12 = rvfi_csr_pmpcfg12_rdata;
  assign csr_pmpcfg13 = rvfi_csr_pmpcfg13_rdata;
  assign csr_pmpcfg14 = rvfi_csr_pmpcfg14_rdata;
  assign csr_pmpcfg15 = rvfi_csr_pmpcfg15_rdata;
  assign csr_pmpaddr0 = rvfi_csr_pmpaddr0_rdata;
  assign csr_pmpaddr1 = rvfi_csr_pmpaddr1_rdata;
  assign csr_pmpaddr2 = rvfi_csr_pmpaddr2_rdata;
  assign csr_pmpaddr3 = rvfi_csr_pmpaddr3_rdata;
  assign csr_pmpaddr4 = rvfi_csr_pmpaddr4_rdata;
  assign csr_pmpaddr5 = rvfi_csr_pmpaddr5_rdata;
  assign csr_pmpaddr6 = rvfi_csr_pmpaddr6_rdata;
  assign csr_pmpaddr7 = rvfi_csr_pmpaddr7_rdata;
  assign csr_pmpaddr8 = rvfi_csr_pmpaddr8_rdata;
  assign csr_pmpaddr9 = rvfi_csr_pmpaddr9_rdata;
  assign csr_pmpaddr10 = rvfi_csr_pmpaddr10_rdata;
  assign csr_pmpaddr11 = rvfi_csr_pmpaddr11_rdata;
  assign csr_pmpaddr12 = rvfi_csr_pmpaddr12_rdata;
  assign csr_pmpaddr13 = rvfi_csr_pmpaddr13_rdata;
  assign csr_pmpaddr14 = rvfi_csr_pmpaddr14_rdata;
  assign csr_pmpaddr15 = rvfi_csr_pmpaddr15_rdata;
  assign csr_pmpaddr16 = rvfi_csr_pmpaddr16_rdata;
  assign csr_pmpaddr17 = rvfi_csr_pmpaddr17_rdata;
  assign csr_pmpaddr18 = rvfi_csr_pmpaddr18_rdata;
  assign csr_pmpaddr19 = rvfi_csr_pmpaddr19_rdata;
  assign csr_pmpaddr20 = rvfi_csr_pmpaddr20_rdata;
  assign csr_pmpaddr21 = rvfi_csr_pmpaddr21_rdata;
  assign csr_pmpaddr22 = rvfi_csr_pmpaddr22_rdata;
  assign csr_pmpaddr23 = rvfi_csr_pmpaddr23_rdata;
  assign csr_pmpaddr24 = rvfi_csr_pmpaddr24_rdata;
  assign csr_pmpaddr25 = rvfi_csr_pmpaddr25_rdata;
  assign csr_pmpaddr26 = rvfi_csr_pmpaddr26_rdata;
  assign csr_pmpaddr27 = rvfi_csr_pmpaddr27_rdata;
  assign csr_pmpaddr28 = rvfi_csr_pmpaddr28_rdata;
  assign csr_pmpaddr29 = rvfi_csr_pmpaddr29_rdata;
  assign csr_pmpaddr30 = rvfi_csr_pmpaddr30_rdata;
  assign csr_pmpaddr31 = rvfi_csr_pmpaddr31_rdata;
  assign csr_pmpaddr32 = rvfi_csr_pmpaddr32_rdata;
  assign csr_pmpaddr33 = rvfi_csr_pmpaddr33_rdata;
  assign csr_pmpaddr34 = rvfi_csr_pmpaddr34_rdata;
  assign csr_pmpaddr35 = rvfi_csr_pmpaddr35_rdata;
  assign csr_pmpaddr36 = rvfi_csr_pmpaddr36_rdata;
  assign csr_pmpaddr37 = rvfi_csr_pmpaddr37_rdata;
  assign csr_pmpaddr38 = rvfi_csr_pmpaddr38_rdata;
  assign csr_pmpaddr39 = rvfi_csr_pmpaddr39_rdata;
  assign csr_pmpaddr40 = rvfi_csr_pmpaddr40_rdata;
  assign csr_pmpaddr41 = rvfi_csr_pmpaddr41_rdata;
  assign csr_pmpaddr42 = rvfi_csr_pmpaddr42_rdata;
  assign csr_pmpaddr43 = rvfi_csr_pmpaddr43_rdata;
  assign csr_pmpaddr44 = rvfi_csr_pmpaddr44_rdata;
  assign csr_pmpaddr45 = rvfi_csr_pmpaddr45_rdata;
  assign csr_pmpaddr46 = rvfi_csr_pmpaddr46_rdata;
  assign csr_pmpaddr47 = rvfi_csr_pmpaddr47_rdata;
  assign csr_pmpaddr48 = rvfi_csr_pmpaddr48_rdata;
  assign csr_pmpaddr49 = rvfi_csr_pmpaddr49_rdata;
  assign csr_pmpaddr50 = rvfi_csr_pmpaddr50_rdata;
  assign csr_pmpaddr51 = rvfi_csr_pmpaddr51_rdata;
  assign csr_pmpaddr52 = rvfi_csr_pmpaddr52_rdata;
  assign csr_pmpaddr53 = rvfi_csr_pmpaddr53_rdata;
  assign csr_pmpaddr54 = rvfi_csr_pmpaddr54_rdata;
  assign csr_pmpaddr55 = rvfi_csr_pmpaddr55_rdata;
  assign csr_pmpaddr56 = rvfi_csr_pmpaddr56_rdata;
  assign csr_pmpaddr57 = rvfi_csr_pmpaddr57_rdata;
  assign csr_pmpaddr58 = rvfi_csr_pmpaddr58_rdata;
  assign csr_pmpaddr59 = rvfi_csr_pmpaddr59_rdata;
  assign csr_pmpaddr60 = rvfi_csr_pmpaddr60_rdata;
  assign csr_pmpaddr61 = rvfi_csr_pmpaddr61_rdata;
  assign csr_pmpaddr62 = rvfi_csr_pmpaddr62_rdata;
  assign csr_pmpaddr63 = rvfi_csr_pmpaddr63_rdata;
  assign csr_mcycle = rvfi_csr_mcycle_rdata;
  assign csr_minstret = rvfi_csr_minstret_rdata;
  assign csr_mhpmcounter3 = rvfi_csr_mhpmcounter3_rdata;
  assign csr_mhpmcounter4 = rvfi_csr_mhpmcounter4_rdata;
  assign csr_mhpmcounter5 = rvfi_csr_mhpmcounter5_rdata;
  assign csr_mhpmcounter6 = rvfi_csr_mhpmcounter6_rdata;
  assign csr_mhpmcounter7 = rvfi_csr_mhpmcounter7_rdata;
  assign csr_mhpmcounter8 = rvfi_csr_mhpmcounter8_rdata;
  assign csr_mhpmcounter9 = rvfi_csr_mhpmcounter9_rdata;
  assign csr_mhpmcounter10 = rvfi_csr_mhpmcounter10_rdata;
  assign csr_mhpmcounter11 = rvfi_csr_mhpmcounter11_rdata;
  assign csr_mhpmcounter12 = rvfi_csr_mhpmcounter12_rdata;
  assign csr_mhpmcounter13 = rvfi_csr_mhpmcounter13_rdata;
  assign csr_mhpmcounter14 = rvfi_csr_mhpmcounter14_rdata;
  assign csr_mhpmcounter15 = rvfi_csr_mhpmcounter15_rdata;
  assign csr_mhpmcounter16 = rvfi_csr_mhpmcounter16_rdata;
  assign csr_mhpmcounter17 = rvfi_csr_mhpmcounter17_rdata;
  assign csr_mhpmcounter18 = rvfi_csr_mhpmcounter18_rdata;
  assign csr_mhpmcounter19 = rvfi_csr_mhpmcounter19_rdata;
  assign csr_mhpmcounter20 = rvfi_csr_mhpmcounter20_rdata;
  assign csr_mhpmcounter21 = rvfi_csr_mhpmcounter21_rdata;
  assign csr_mhpmcounter22 = rvfi_csr_mhpmcounter22_rdata;
  assign csr_mhpmcounter23 = rvfi_csr_mhpmcounter23_rdata;
  assign csr_mhpmcounter24 = rvfi_csr_mhpmcounter24_rdata;
  assign csr_mhpmcounter25 = rvfi_csr_mhpmcounter25_rdata;
  assign csr_mhpmcounter26 = rvfi_csr_mhpmcounter26_rdata;
  assign csr_mhpmcounter27 = rvfi_csr_mhpmcounter27_rdata;
  assign csr_mhpmcounter28 = rvfi_csr_mhpmcounter28_rdata;
  assign csr_mhpmcounter29 = rvfi_csr_mhpmcounter29_rdata;
  assign csr_mhpmcounter30 = rvfi_csr_mhpmcounter30_rdata;
  assign csr_mhpmcounter31 = rvfi_csr_mhpmcounter31_rdata;
  assign csr_mcycleh = rvfi_csr_mcycleh_rdata;
  assign csr_minstreth = rvfi_csr_minstreth_rdata;
  assign csr_mhpmcounter3h = rvfi_csr_mhpmcounter3h_rdata;
  assign csr_mhpmcounter4h = rvfi_csr_mhpmcounter4h_rdata;
  assign csr_mhpmcounter5h = rvfi_csr_mhpmcounter5h_rdata;
  assign csr_mhpmcounter6h = rvfi_csr_mhpmcounter6h_rdata;
  assign csr_mhpmcounter7h = rvfi_csr_mhpmcounter7h_rdata;
  assign csr_mhpmcounter8h = rvfi_csr_mhpmcounter8h_rdata;
  assign csr_mhpmcounter9h = rvfi_csr_mhpmcounter9h_rdata;
  assign csr_mhpmcounter10h = rvfi_csr_mhpmcounter10h_rdata;
  assign csr_mhpmcounter11h = rvfi_csr_mhpmcounter11h_rdata;
  assign csr_mhpmcounter12h = rvfi_csr_mhpmcounter12h_rdata;
  assign csr_mhpmcounter13h = rvfi_csr_mhpmcounter13h_rdata;
  assign csr_mhpmcounter14h = rvfi_csr_mhpmcounter14h_rdata;
  assign csr_mhpmcounter15h = rvfi_csr_mhpmcounter15h_rdata;
  assign csr_mhpmcounter16h = rvfi_csr_mhpmcounter16h_rdata;
  assign csr_mhpmcounter17h = rvfi_csr_mhpmcounter17h_rdata;
  assign csr_mhpmcounter18h = rvfi_csr_mhpmcounter18h_rdata;
  assign csr_mhpmcounter19h = rvfi_csr_mhpmcounter19h_rdata;
  assign csr_mhpmcounter20h = rvfi_csr_mhpmcounter20h_rdata;
  assign csr_mhpmcounter21h = rvfi_csr_mhpmcounter21h_rdata;
  assign csr_mhpmcounter22h = rvfi_csr_mhpmcounter22h_rdata;
  assign csr_mhpmcounter23h = rvfi_csr_mhpmcounter23h_rdata;
  assign csr_mhpmcounter24h = rvfi_csr_mhpmcounter24h_rdata;
  assign csr_mhpmcounter25h = rvfi_csr_mhpmcounter25h_rdata;
  assign csr_mhpmcounter26h = rvfi_csr_mhpmcounter26h_rdata;
  assign csr_mhpmcounter27h = rvfi_csr_mhpmcounter27h_rdata;
  assign csr_mhpmcounter28h = rvfi_csr_mhpmcounter28h_rdata;
  assign csr_mhpmcounter29h = rvfi_csr_mhpmcounter29h_rdata;
  assign csr_mhpmcounter30h = rvfi_csr_mhpmcounter30h_rdata;
  assign csr_mhpmcounter31h = rvfi_csr_mhpmcounter31h_rdata;
  assign csr_mcountinhibit = 'b0;
  assign csr_mhpmevent3 = rvfi_csr_mhpmevent3_rdata;
  assign csr_mhpmevent4 = rvfi_csr_mhpmevent4_rdata;
  assign csr_mhpmevent5 = rvfi_csr_mhpmevent5_rdata;
  assign csr_mhpmevent6 = rvfi_csr_mhpmevent6_rdata;
  assign csr_mhpmevent7 = rvfi_csr_mhpmevent7_rdata;
  assign csr_mhpmevent8 = rvfi_csr_mhpmevent8_rdata;
  assign csr_mhpmevent9 = rvfi_csr_mhpmevent9_rdata;
  assign csr_mhpmevent10 = rvfi_csr_mhpmevent10_rdata;
  assign csr_mhpmevent11 = rvfi_csr_mhpmevent11_rdata;
  assign csr_mhpmevent12 = rvfi_csr_mhpmevent12_rdata;
  assign csr_mhpmevent13 = rvfi_csr_mhpmevent13_rdata;
  assign csr_mhpmevent14 = rvfi_csr_mhpmevent14_rdata;
  assign csr_mhpmevent15 = rvfi_csr_mhpmevent15_rdata;
  assign csr_mhpmevent16 = rvfi_csr_mhpmevent16_rdata;
  assign csr_mhpmevent17 = rvfi_csr_mhpmevent17_rdata;
  assign csr_mhpmevent18 = rvfi_csr_mhpmevent18_rdata;
  assign csr_mhpmevent19 = rvfi_csr_mhpmevent19_rdata;
  assign csr_mhpmevent20 = rvfi_csr_mhpmevent20_rdata;
  assign csr_mhpmevent21 = rvfi_csr_mhpmevent21_rdata;
  assign csr_mhpmevent22 = rvfi_csr_mhpmevent22_rdata;
  assign csr_mhpmevent23 = rvfi_csr_mhpmevent23_rdata;
  assign csr_mhpmevent24 = rvfi_csr_mhpmevent24_rdata;
  assign csr_mhpmevent25 = rvfi_csr_mhpmevent25_rdata;
  assign csr_mhpmevent26 = rvfi_csr_mhpmevent26_rdata;
  assign csr_mhpmevent27 = rvfi_csr_mhpmevent27_rdata;
  assign csr_mhpmevent28 = rvfi_csr_mhpmevent28_rdata;
  assign csr_mhpmevent29 = rvfi_csr_mhpmevent29_rdata;
  assign csr_mhpmevent30 = rvfi_csr_mhpmevent30_rdata;
  assign csr_mhpmevent31 = rvfi_csr_mhpmevent31_rdata;
  assign csr_mhpmevent3h = 32'b0;
  assign csr_mhpmevent4h = 32'b0;
  assign csr_mhpmevent5h = 32'b0;
  assign csr_mhpmevent6h = 32'b0;
  assign csr_mhpmevent7h = 32'b0;
  assign csr_mhpmevent8h = 32'b0;
  assign csr_mhpmevent9h = 32'b0;
  assign csr_mhpmevent10h = 32'b0;
  assign csr_mhpmevent11h = 32'b0;
  assign csr_mhpmevent12h = 32'b0;
  assign csr_mhpmevent13h = 32'b0;
  assign csr_mhpmevent14h = 32'b0;
  assign csr_mhpmevent15h = 32'b0;
  assign csr_mhpmevent16h = 32'b0;
  assign csr_mhpmevent17h = 32'b0;
  assign csr_mhpmevent18h = 32'b0;
  assign csr_mhpmevent19h = 32'b0;
  assign csr_mhpmevent20h = 32'b0;
  assign csr_mhpmevent21h = 32'b0;
  assign csr_mhpmevent22h = 32'b0;
  assign csr_mhpmevent23h = 32'b0;
  assign csr_mhpmevent24h = 32'b0;
  assign csr_mhpmevent25h = 32'b0;
  assign csr_mhpmevent26h = 32'b0;
  assign csr_mhpmevent27h = 32'b0;
  assign csr_mhpmevent28h = 32'b0;
  assign csr_mhpmevent29h = 32'b0;
  assign csr_mhpmevent30h = 32'b0;
  assign csr_mhpmevent31h = 32'b0;

  /* CSR impl assume */
  always @(*) begin
    if (commit_valid && writeback_csrWr) begin
      case (writeback_csrAddr)
        12'h F11, 12'h F12, 12'h F13, 12'h F14, 12'h F15,
        12'h 300, 12'h 301, 12'h 304, 12'h 305, 12'h 310,
        12'h 340, 12'h 341, 12'h 342, 12'h 343, 12'h 344,
        12'h 3A0, 12'h 3A1, 12'h 3A2, 12'h 3A3, 12'h 3A4,
        12'h 3A5, 12'h 3A6, 12'h 3A7, 12'h 3A8, 12'h 3A9,
        12'h 3AA, 12'h 3AB, 12'h 3AC, 12'h 3AD, 12'h 3AE,
        12'h 3AF, 12'h 3B0, 12'h 3B1, 12'h 3B2, 12'h 3B3,
        12'h 3B4, 12'h 3B5, 12'h 3B6, 12'h 3B7, 12'h 3B8,
        12'h 3B9, 12'h 3BA, 12'h 3BB, 12'h 3BC, 12'h 3BD,
        12'h 3BE, 12'h 3BF, 12'h 3C0, 12'h 3C1, 12'h 3C2,
        12'h 3C3, 12'h 3C4, 12'h 3C5, 12'h 3C6, 12'h 3C7,
        12'h 3C8, 12'h 3C9, 12'h 3CA, 12'h 3CB, 12'h 3CC,
        12'h 3CD, 12'h 3CE, 12'h 3CF, 12'h 3D0, 12'h 3D1,
        12'h 3D2, 12'h 3D3, 12'h 3D4, 12'h 3D5, 12'h 3D6,
        12'h 3D7, 12'h 3D8, 12'h 3D9, 12'h 3DA, 12'h 3DB,
        12'h 3DC, 12'h 3DD, 12'h 3DE, 12'h 3DF, 12'h 3E0,
        12'h 3E1, 12'h 3E2, 12'h 3E3, 12'h 3E4, 12'h 3E5,
        12'h 3E6, 12'h 3E7, 12'h 3E8, 12'h 3E9, 12'h 3EA,
        12'h 3EB, 12'h 3EC, 12'h 3ED, 12'h 3EE, 12'h 3EF:  /* valid addr */;
        default: assume(1'b0);
      endcase
    end
  end

`ifdef NERV_FAIRNESS
  reg [2:0] stalled = 0;
  always @(posedge clock) begin
    stalled <= {stalled, stall};
    assume (~stalled);
  end
`endif

// Every mutable architectural CSR: report its actual final value whenever changed.
  assign csrUpdates_0_valid = commit_valid && (rvfi_csr_mstatus_wdata != rvfi_csr_mstatus_rdata);
  assign csrUpdates_0_addr = 12'h300;
  assign csrUpdates_0_data = rvfi_csr_mstatus_wdata;
  assign csrUpdates_1_valid = commit_valid && (rvfi_csr_misa_wdata != rvfi_csr_misa_rdata);
  assign csrUpdates_1_addr = 12'h301;
  assign csrUpdates_1_data = rvfi_csr_misa_wdata;
  assign csrUpdates_2_valid = commit_valid && (rvfi_csr_mie_wdata != rvfi_csr_mie_rdata);
  assign csrUpdates_2_addr = 12'h304;
  assign csrUpdates_2_data = rvfi_csr_mie_wdata;
  assign csrUpdates_3_valid = commit_valid && (rvfi_csr_mtvec_wdata != rvfi_csr_mtvec_rdata);
  assign csrUpdates_3_addr = 12'h305;
  assign csrUpdates_3_data = rvfi_csr_mtvec_wdata;
  assign csrUpdates_4_valid = commit_valid && (rvfi_csr_mstatush_wdata != rvfi_csr_mstatush_rdata);
  assign csrUpdates_4_addr = 12'h310;
  assign csrUpdates_4_data = rvfi_csr_mstatush_wdata;
  assign csrUpdates_5_valid = commit_valid && (rvfi_csr_mscratch_wdata != rvfi_csr_mscratch_rdata);
  assign csrUpdates_5_addr = 12'h340;
  assign csrUpdates_5_data = rvfi_csr_mscratch_wdata;
  assign csrUpdates_6_valid = commit_valid && (rvfi_csr_mepc_wdata != rvfi_csr_mepc_rdata);
  assign csrUpdates_6_addr = 12'h341;
  assign csrUpdates_6_data = rvfi_csr_mepc_wdata;
  assign csrUpdates_7_valid = commit_valid && (rvfi_csr_mcause_wdata != rvfi_csr_mcause_rdata);
  assign csrUpdates_7_addr = 12'h342;
  assign csrUpdates_7_data = rvfi_csr_mcause_wdata;
  assign csrUpdates_8_valid = commit_valid && (rvfi_csr_mtval_wdata != rvfi_csr_mtval_rdata);
  assign csrUpdates_8_addr = 12'h343;
  assign csrUpdates_8_data = rvfi_csr_mtval_wdata;
  assign csrUpdates_9_valid = commit_valid && (rvfi_csr_mip_wdata != rvfi_csr_mip_rdata);
  assign csrUpdates_9_addr = 12'h344;
  assign csrUpdates_9_data = rvfi_csr_mip_wdata;
  assign csrUpdates_10_valid = commit_valid && (rvfi_csr_mcycle_wdata != rvfi_csr_mcycle_rdata);
  assign csrUpdates_10_addr = 12'hB00;
  assign csrUpdates_10_data = rvfi_csr_mcycle_wdata;
  assign csrUpdates_11_valid = commit_valid && (rvfi_csr_minstret_wdata != rvfi_csr_minstret_rdata);
  assign csrUpdates_11_addr = 12'hB02;
  assign csrUpdates_11_data = rvfi_csr_minstret_wdata;
  assign csrUpdates_12_valid = commit_valid && (rvfi_csr_mhpmcounter3_wdata != rvfi_csr_mhpmcounter3_rdata);
  assign csrUpdates_12_addr = 12'hB03;
  assign csrUpdates_12_data = rvfi_csr_mhpmcounter3_wdata;
  assign csrUpdates_13_valid = commit_valid && (rvfi_csr_mhpmcounter4_wdata != rvfi_csr_mhpmcounter4_rdata);
  assign csrUpdates_13_addr = 12'hB04;
  assign csrUpdates_13_data = rvfi_csr_mhpmcounter4_wdata;
  assign csrUpdates_14_valid = commit_valid && (rvfi_csr_mhpmcounter5_wdata != rvfi_csr_mhpmcounter5_rdata);
  assign csrUpdates_14_addr = 12'hB05;
  assign csrUpdates_14_data = rvfi_csr_mhpmcounter5_wdata;
  assign csrUpdates_15_valid = commit_valid && (rvfi_csr_mhpmcounter6_wdata != rvfi_csr_mhpmcounter6_rdata);
  assign csrUpdates_15_addr = 12'hB06;
  assign csrUpdates_15_data = rvfi_csr_mhpmcounter6_wdata;
  assign csrUpdates_16_valid = commit_valid && (rvfi_csr_mhpmcounter7_wdata != rvfi_csr_mhpmcounter7_rdata);
  assign csrUpdates_16_addr = 12'hB07;
  assign csrUpdates_16_data = rvfi_csr_mhpmcounter7_wdata;
  assign csrUpdates_17_valid = commit_valid && (rvfi_csr_mhpmcounter8_wdata != rvfi_csr_mhpmcounter8_rdata);
  assign csrUpdates_17_addr = 12'hB08;
  assign csrUpdates_17_data = rvfi_csr_mhpmcounter8_wdata;
  assign csrUpdates_18_valid = commit_valid && (rvfi_csr_mhpmcounter9_wdata != rvfi_csr_mhpmcounter9_rdata);
  assign csrUpdates_18_addr = 12'hB09;
  assign csrUpdates_18_data = rvfi_csr_mhpmcounter9_wdata;
  assign csrUpdates_19_valid = commit_valid && (rvfi_csr_mhpmcounter10_wdata != rvfi_csr_mhpmcounter10_rdata);
  assign csrUpdates_19_addr = 12'hB0A;
  assign csrUpdates_19_data = rvfi_csr_mhpmcounter10_wdata;
  assign csrUpdates_20_valid = commit_valid && (rvfi_csr_mhpmcounter11_wdata != rvfi_csr_mhpmcounter11_rdata);
  assign csrUpdates_20_addr = 12'hB0B;
  assign csrUpdates_20_data = rvfi_csr_mhpmcounter11_wdata;
  assign csrUpdates_21_valid = commit_valid && (rvfi_csr_mhpmcounter12_wdata != rvfi_csr_mhpmcounter12_rdata);
  assign csrUpdates_21_addr = 12'hB0C;
  assign csrUpdates_21_data = rvfi_csr_mhpmcounter12_wdata;
  assign csrUpdates_22_valid = commit_valid && (rvfi_csr_mhpmcounter13_wdata != rvfi_csr_mhpmcounter13_rdata);
  assign csrUpdates_22_addr = 12'hB0D;
  assign csrUpdates_22_data = rvfi_csr_mhpmcounter13_wdata;
  assign csrUpdates_23_valid = commit_valid && (rvfi_csr_mhpmcounter14_wdata != rvfi_csr_mhpmcounter14_rdata);
  assign csrUpdates_23_addr = 12'hB0E;
  assign csrUpdates_23_data = rvfi_csr_mhpmcounter14_wdata;
  assign csrUpdates_24_valid = commit_valid && (rvfi_csr_mhpmcounter15_wdata != rvfi_csr_mhpmcounter15_rdata);
  assign csrUpdates_24_addr = 12'hB0F;
  assign csrUpdates_24_data = rvfi_csr_mhpmcounter15_wdata;
  assign csrUpdates_25_valid = commit_valid && (rvfi_csr_mhpmcounter16_wdata != rvfi_csr_mhpmcounter16_rdata);
  assign csrUpdates_25_addr = 12'hB10;
  assign csrUpdates_25_data = rvfi_csr_mhpmcounter16_wdata;
  assign csrUpdates_26_valid = commit_valid && (rvfi_csr_mhpmcounter17_wdata != rvfi_csr_mhpmcounter17_rdata);
  assign csrUpdates_26_addr = 12'hB11;
  assign csrUpdates_26_data = rvfi_csr_mhpmcounter17_wdata;
  assign csrUpdates_27_valid = commit_valid && (rvfi_csr_mhpmcounter18_wdata != rvfi_csr_mhpmcounter18_rdata);
  assign csrUpdates_27_addr = 12'hB12;
  assign csrUpdates_27_data = rvfi_csr_mhpmcounter18_wdata;
  assign csrUpdates_28_valid = commit_valid && (rvfi_csr_mhpmcounter19_wdata != rvfi_csr_mhpmcounter19_rdata);
  assign csrUpdates_28_addr = 12'hB13;
  assign csrUpdates_28_data = rvfi_csr_mhpmcounter19_wdata;
  assign csrUpdates_29_valid = commit_valid && (rvfi_csr_mhpmcounter20_wdata != rvfi_csr_mhpmcounter20_rdata);
  assign csrUpdates_29_addr = 12'hB14;
  assign csrUpdates_29_data = rvfi_csr_mhpmcounter20_wdata;
  assign csrUpdates_30_valid = commit_valid && (rvfi_csr_mhpmcounter21_wdata != rvfi_csr_mhpmcounter21_rdata);
  assign csrUpdates_30_addr = 12'hB15;
  assign csrUpdates_30_data = rvfi_csr_mhpmcounter21_wdata;
  assign csrUpdates_31_valid = commit_valid && (rvfi_csr_mhpmcounter22_wdata != rvfi_csr_mhpmcounter22_rdata);
  assign csrUpdates_31_addr = 12'hB16;
  assign csrUpdates_31_data = rvfi_csr_mhpmcounter22_wdata;
  assign csrUpdates_32_valid = commit_valid && (rvfi_csr_mhpmcounter23_wdata != rvfi_csr_mhpmcounter23_rdata);
  assign csrUpdates_32_addr = 12'hB17;
  assign csrUpdates_32_data = rvfi_csr_mhpmcounter23_wdata;
  assign csrUpdates_33_valid = commit_valid && (rvfi_csr_mhpmcounter24_wdata != rvfi_csr_mhpmcounter24_rdata);
  assign csrUpdates_33_addr = 12'hB18;
  assign csrUpdates_33_data = rvfi_csr_mhpmcounter24_wdata;
  assign csrUpdates_34_valid = commit_valid && (rvfi_csr_mhpmcounter25_wdata != rvfi_csr_mhpmcounter25_rdata);
  assign csrUpdates_34_addr = 12'hB19;
  assign csrUpdates_34_data = rvfi_csr_mhpmcounter25_wdata;
  assign csrUpdates_35_valid = commit_valid && (rvfi_csr_mhpmcounter26_wdata != rvfi_csr_mhpmcounter26_rdata);
  assign csrUpdates_35_addr = 12'hB1A;
  assign csrUpdates_35_data = rvfi_csr_mhpmcounter26_wdata;
  assign csrUpdates_36_valid = commit_valid && (rvfi_csr_mhpmcounter27_wdata != rvfi_csr_mhpmcounter27_rdata);
  assign csrUpdates_36_addr = 12'hB1B;
  assign csrUpdates_36_data = rvfi_csr_mhpmcounter27_wdata;
  assign csrUpdates_37_valid = commit_valid && (rvfi_csr_mhpmcounter28_wdata != rvfi_csr_mhpmcounter28_rdata);
  assign csrUpdates_37_addr = 12'hB1C;
  assign csrUpdates_37_data = rvfi_csr_mhpmcounter28_wdata;
  assign csrUpdates_38_valid = commit_valid && (rvfi_csr_mhpmcounter29_wdata != rvfi_csr_mhpmcounter29_rdata);
  assign csrUpdates_38_addr = 12'hB1D;
  assign csrUpdates_38_data = rvfi_csr_mhpmcounter29_wdata;
  assign csrUpdates_39_valid = commit_valid && (rvfi_csr_mhpmcounter30_wdata != rvfi_csr_mhpmcounter30_rdata);
  assign csrUpdates_39_addr = 12'hB1E;
  assign csrUpdates_39_data = rvfi_csr_mhpmcounter30_wdata;
  assign csrUpdates_40_valid = commit_valid && (rvfi_csr_mhpmcounter31_wdata != rvfi_csr_mhpmcounter31_rdata);
  assign csrUpdates_40_addr = 12'hB1F;
  assign csrUpdates_40_data = rvfi_csr_mhpmcounter31_wdata;
  assign csrUpdates_41_valid = commit_valid && (rvfi_csr_mcycleh_wdata != rvfi_csr_mcycleh_rdata);
  assign csrUpdates_41_addr = 12'hB80;
  assign csrUpdates_41_data = rvfi_csr_mcycleh_wdata;
  assign csrUpdates_42_valid = commit_valid && (rvfi_csr_minstreth_wdata != rvfi_csr_minstreth_rdata);
  assign csrUpdates_42_addr = 12'hB82;
  assign csrUpdates_42_data = rvfi_csr_minstreth_wdata;
  assign csrUpdates_43_valid = commit_valid && (rvfi_csr_mhpmcounter3h_wdata != rvfi_csr_mhpmcounter3h_rdata);
  assign csrUpdates_43_addr = 12'hB83;
  assign csrUpdates_43_data = rvfi_csr_mhpmcounter3h_wdata;
  assign csrUpdates_44_valid = commit_valid && (rvfi_csr_mhpmcounter4h_wdata != rvfi_csr_mhpmcounter4h_rdata);
  assign csrUpdates_44_addr = 12'hB84;
  assign csrUpdates_44_data = rvfi_csr_mhpmcounter4h_wdata;
  assign csrUpdates_45_valid = commit_valid && (rvfi_csr_mhpmcounter5h_wdata != rvfi_csr_mhpmcounter5h_rdata);
  assign csrUpdates_45_addr = 12'hB85;
  assign csrUpdates_45_data = rvfi_csr_mhpmcounter5h_wdata;
  assign csrUpdates_46_valid = commit_valid && (rvfi_csr_mhpmcounter6h_wdata != rvfi_csr_mhpmcounter6h_rdata);
  assign csrUpdates_46_addr = 12'hB86;
  assign csrUpdates_46_data = rvfi_csr_mhpmcounter6h_wdata;
  assign csrUpdates_47_valid = commit_valid && (rvfi_csr_mhpmcounter7h_wdata != rvfi_csr_mhpmcounter7h_rdata);
  assign csrUpdates_47_addr = 12'hB87;
  assign csrUpdates_47_data = rvfi_csr_mhpmcounter7h_wdata;
  assign csrUpdates_48_valid = commit_valid && (rvfi_csr_mhpmcounter8h_wdata != rvfi_csr_mhpmcounter8h_rdata);
  assign csrUpdates_48_addr = 12'hB88;
  assign csrUpdates_48_data = rvfi_csr_mhpmcounter8h_wdata;
  assign csrUpdates_49_valid = commit_valid && (rvfi_csr_mhpmcounter9h_wdata != rvfi_csr_mhpmcounter9h_rdata);
  assign csrUpdates_49_addr = 12'hB89;
  assign csrUpdates_49_data = rvfi_csr_mhpmcounter9h_wdata;
  assign csrUpdates_50_valid = commit_valid && (rvfi_csr_mhpmcounter10h_wdata != rvfi_csr_mhpmcounter10h_rdata);
  assign csrUpdates_50_addr = 12'hB8A;
  assign csrUpdates_50_data = rvfi_csr_mhpmcounter10h_wdata;
  assign csrUpdates_51_valid = commit_valid && (rvfi_csr_mhpmcounter11h_wdata != rvfi_csr_mhpmcounter11h_rdata);
  assign csrUpdates_51_addr = 12'hB8B;
  assign csrUpdates_51_data = rvfi_csr_mhpmcounter11h_wdata;
  assign csrUpdates_52_valid = commit_valid && (rvfi_csr_mhpmcounter12h_wdata != rvfi_csr_mhpmcounter12h_rdata);
  assign csrUpdates_52_addr = 12'hB8C;
  assign csrUpdates_52_data = rvfi_csr_mhpmcounter12h_wdata;
  assign csrUpdates_53_valid = commit_valid && (rvfi_csr_mhpmcounter13h_wdata != rvfi_csr_mhpmcounter13h_rdata);
  assign csrUpdates_53_addr = 12'hB8D;
  assign csrUpdates_53_data = rvfi_csr_mhpmcounter13h_wdata;
  assign csrUpdates_54_valid = commit_valid && (rvfi_csr_mhpmcounter14h_wdata != rvfi_csr_mhpmcounter14h_rdata);
  assign csrUpdates_54_addr = 12'hB8E;
  assign csrUpdates_54_data = rvfi_csr_mhpmcounter14h_wdata;
  assign csrUpdates_55_valid = commit_valid && (rvfi_csr_mhpmcounter15h_wdata != rvfi_csr_mhpmcounter15h_rdata);
  assign csrUpdates_55_addr = 12'hB8F;
  assign csrUpdates_55_data = rvfi_csr_mhpmcounter15h_wdata;
  assign csrUpdates_56_valid = commit_valid && (rvfi_csr_mhpmcounter16h_wdata != rvfi_csr_mhpmcounter16h_rdata);
  assign csrUpdates_56_addr = 12'hB90;
  assign csrUpdates_56_data = rvfi_csr_mhpmcounter16h_wdata;
  assign csrUpdates_57_valid = commit_valid && (rvfi_csr_mhpmcounter17h_wdata != rvfi_csr_mhpmcounter17h_rdata);
  assign csrUpdates_57_addr = 12'hB91;
  assign csrUpdates_57_data = rvfi_csr_mhpmcounter17h_wdata;
  assign csrUpdates_58_valid = commit_valid && (rvfi_csr_mhpmcounter18h_wdata != rvfi_csr_mhpmcounter18h_rdata);
  assign csrUpdates_58_addr = 12'hB92;
  assign csrUpdates_58_data = rvfi_csr_mhpmcounter18h_wdata;
  assign csrUpdates_59_valid = commit_valid && (rvfi_csr_mhpmcounter19h_wdata != rvfi_csr_mhpmcounter19h_rdata);
  assign csrUpdates_59_addr = 12'hB93;
  assign csrUpdates_59_data = rvfi_csr_mhpmcounter19h_wdata;
  assign csrUpdates_60_valid = commit_valid && (rvfi_csr_mhpmcounter20h_wdata != rvfi_csr_mhpmcounter20h_rdata);
  assign csrUpdates_60_addr = 12'hB94;
  assign csrUpdates_60_data = rvfi_csr_mhpmcounter20h_wdata;
  assign csrUpdates_61_valid = commit_valid && (rvfi_csr_mhpmcounter21h_wdata != rvfi_csr_mhpmcounter21h_rdata);
  assign csrUpdates_61_addr = 12'hB95;
  assign csrUpdates_61_data = rvfi_csr_mhpmcounter21h_wdata;
  assign csrUpdates_62_valid = commit_valid && (rvfi_csr_mhpmcounter22h_wdata != rvfi_csr_mhpmcounter22h_rdata);
  assign csrUpdates_62_addr = 12'hB96;
  assign csrUpdates_62_data = rvfi_csr_mhpmcounter22h_wdata;
  assign csrUpdates_63_valid = commit_valid && (rvfi_csr_mhpmcounter23h_wdata != rvfi_csr_mhpmcounter23h_rdata);
  assign csrUpdates_63_addr = 12'hB97;
  assign csrUpdates_63_data = rvfi_csr_mhpmcounter23h_wdata;
  assign csrUpdates_64_valid = commit_valid && (rvfi_csr_mhpmcounter24h_wdata != rvfi_csr_mhpmcounter24h_rdata);
  assign csrUpdates_64_addr = 12'hB98;
  assign csrUpdates_64_data = rvfi_csr_mhpmcounter24h_wdata;
  assign csrUpdates_65_valid = commit_valid && (rvfi_csr_mhpmcounter25h_wdata != rvfi_csr_mhpmcounter25h_rdata);
  assign csrUpdates_65_addr = 12'hB99;
  assign csrUpdates_65_data = rvfi_csr_mhpmcounter25h_wdata;
  assign csrUpdates_66_valid = commit_valid && (rvfi_csr_mhpmcounter26h_wdata != rvfi_csr_mhpmcounter26h_rdata);
  assign csrUpdates_66_addr = 12'hB9A;
  assign csrUpdates_66_data = rvfi_csr_mhpmcounter26h_wdata;
  assign csrUpdates_67_valid = commit_valid && (rvfi_csr_mhpmcounter27h_wdata != rvfi_csr_mhpmcounter27h_rdata);
  assign csrUpdates_67_addr = 12'hB9B;
  assign csrUpdates_67_data = rvfi_csr_mhpmcounter27h_wdata;
  assign csrUpdates_68_valid = commit_valid && (rvfi_csr_mhpmcounter28h_wdata != rvfi_csr_mhpmcounter28h_rdata);
  assign csrUpdates_68_addr = 12'hB9C;
  assign csrUpdates_68_data = rvfi_csr_mhpmcounter28h_wdata;
  assign csrUpdates_69_valid = commit_valid && (rvfi_csr_mhpmcounter29h_wdata != rvfi_csr_mhpmcounter29h_rdata);
  assign csrUpdates_69_addr = 12'hB9D;
  assign csrUpdates_69_data = rvfi_csr_mhpmcounter29h_wdata;
  assign csrUpdates_70_valid = commit_valid && (rvfi_csr_mhpmcounter30h_wdata != rvfi_csr_mhpmcounter30h_rdata);
  assign csrUpdates_70_addr = 12'hB9E;
  assign csrUpdates_70_data = rvfi_csr_mhpmcounter30h_wdata;
  assign csrUpdates_71_valid = commit_valid && (rvfi_csr_mhpmcounter31h_wdata != rvfi_csr_mhpmcounter31h_rdata);
  assign csrUpdates_71_addr = 12'hB9F;
  assign csrUpdates_71_data = rvfi_csr_mhpmcounter31h_wdata;
  assign csrUpdates_72_valid = commit_valid && (rvfi_csr_mhpmevent3_wdata != rvfi_csr_mhpmevent3_rdata);
  assign csrUpdates_72_addr = 12'h323;
  assign csrUpdates_72_data = rvfi_csr_mhpmevent3_wdata;
  assign csrUpdates_73_valid = commit_valid && (rvfi_csr_mhpmevent4_wdata != rvfi_csr_mhpmevent4_rdata);
  assign csrUpdates_73_addr = 12'h324;
  assign csrUpdates_73_data = rvfi_csr_mhpmevent4_wdata;
  assign csrUpdates_74_valid = commit_valid && (rvfi_csr_mhpmevent5_wdata != rvfi_csr_mhpmevent5_rdata);
  assign csrUpdates_74_addr = 12'h325;
  assign csrUpdates_74_data = rvfi_csr_mhpmevent5_wdata;
  assign csrUpdates_75_valid = commit_valid && (rvfi_csr_mhpmevent6_wdata != rvfi_csr_mhpmevent6_rdata);
  assign csrUpdates_75_addr = 12'h326;
  assign csrUpdates_75_data = rvfi_csr_mhpmevent6_wdata;
  assign csrUpdates_76_valid = commit_valid && (rvfi_csr_mhpmevent7_wdata != rvfi_csr_mhpmevent7_rdata);
  assign csrUpdates_76_addr = 12'h327;
  assign csrUpdates_76_data = rvfi_csr_mhpmevent7_wdata;
  assign csrUpdates_77_valid = commit_valid && (rvfi_csr_mhpmevent8_wdata != rvfi_csr_mhpmevent8_rdata);
  assign csrUpdates_77_addr = 12'h328;
  assign csrUpdates_77_data = rvfi_csr_mhpmevent8_wdata;
  assign csrUpdates_78_valid = commit_valid && (rvfi_csr_mhpmevent9_wdata != rvfi_csr_mhpmevent9_rdata);
  assign csrUpdates_78_addr = 12'h329;
  assign csrUpdates_78_data = rvfi_csr_mhpmevent9_wdata;
  assign csrUpdates_79_valid = commit_valid && (rvfi_csr_mhpmevent10_wdata != rvfi_csr_mhpmevent10_rdata);
  assign csrUpdates_79_addr = 12'h32A;
  assign csrUpdates_79_data = rvfi_csr_mhpmevent10_wdata;
  assign csrUpdates_80_valid = commit_valid && (rvfi_csr_mhpmevent11_wdata != rvfi_csr_mhpmevent11_rdata);
  assign csrUpdates_80_addr = 12'h32B;
  assign csrUpdates_80_data = rvfi_csr_mhpmevent11_wdata;
  assign csrUpdates_81_valid = commit_valid && (rvfi_csr_mhpmevent12_wdata != rvfi_csr_mhpmevent12_rdata);
  assign csrUpdates_81_addr = 12'h32C;
  assign csrUpdates_81_data = rvfi_csr_mhpmevent12_wdata;
  assign csrUpdates_82_valid = commit_valid && (rvfi_csr_mhpmevent13_wdata != rvfi_csr_mhpmevent13_rdata);
  assign csrUpdates_82_addr = 12'h32D;
  assign csrUpdates_82_data = rvfi_csr_mhpmevent13_wdata;
  assign csrUpdates_83_valid = commit_valid && (rvfi_csr_mhpmevent14_wdata != rvfi_csr_mhpmevent14_rdata);
  assign csrUpdates_83_addr = 12'h32E;
  assign csrUpdates_83_data = rvfi_csr_mhpmevent14_wdata;
  assign csrUpdates_84_valid = commit_valid && (rvfi_csr_mhpmevent15_wdata != rvfi_csr_mhpmevent15_rdata);
  assign csrUpdates_84_addr = 12'h32F;
  assign csrUpdates_84_data = rvfi_csr_mhpmevent15_wdata;
  assign csrUpdates_85_valid = commit_valid && (rvfi_csr_mhpmevent16_wdata != rvfi_csr_mhpmevent16_rdata);
  assign csrUpdates_85_addr = 12'h330;
  assign csrUpdates_85_data = rvfi_csr_mhpmevent16_wdata;
  assign csrUpdates_86_valid = commit_valid && (rvfi_csr_mhpmevent17_wdata != rvfi_csr_mhpmevent17_rdata);
  assign csrUpdates_86_addr = 12'h331;
  assign csrUpdates_86_data = rvfi_csr_mhpmevent17_wdata;
  assign csrUpdates_87_valid = commit_valid && (rvfi_csr_mhpmevent18_wdata != rvfi_csr_mhpmevent18_rdata);
  assign csrUpdates_87_addr = 12'h332;
  assign csrUpdates_87_data = rvfi_csr_mhpmevent18_wdata;
  assign csrUpdates_88_valid = commit_valid && (rvfi_csr_mhpmevent19_wdata != rvfi_csr_mhpmevent19_rdata);
  assign csrUpdates_88_addr = 12'h333;
  assign csrUpdates_88_data = rvfi_csr_mhpmevent19_wdata;
  assign csrUpdates_89_valid = commit_valid && (rvfi_csr_mhpmevent20_wdata != rvfi_csr_mhpmevent20_rdata);
  assign csrUpdates_89_addr = 12'h334;
  assign csrUpdates_89_data = rvfi_csr_mhpmevent20_wdata;
  assign csrUpdates_90_valid = commit_valid && (rvfi_csr_mhpmevent21_wdata != rvfi_csr_mhpmevent21_rdata);
  assign csrUpdates_90_addr = 12'h335;
  assign csrUpdates_90_data = rvfi_csr_mhpmevent21_wdata;
  assign csrUpdates_91_valid = commit_valid && (rvfi_csr_mhpmevent22_wdata != rvfi_csr_mhpmevent22_rdata);
  assign csrUpdates_91_addr = 12'h336;
  assign csrUpdates_91_data = rvfi_csr_mhpmevent22_wdata;
  assign csrUpdates_92_valid = commit_valid && (rvfi_csr_mhpmevent23_wdata != rvfi_csr_mhpmevent23_rdata);
  assign csrUpdates_92_addr = 12'h337;
  assign csrUpdates_92_data = rvfi_csr_mhpmevent23_wdata;
  assign csrUpdates_93_valid = commit_valid && (rvfi_csr_mhpmevent24_wdata != rvfi_csr_mhpmevent24_rdata);
  assign csrUpdates_93_addr = 12'h338;
  assign csrUpdates_93_data = rvfi_csr_mhpmevent24_wdata;
  assign csrUpdates_94_valid = commit_valid && (rvfi_csr_mhpmevent25_wdata != rvfi_csr_mhpmevent25_rdata);
  assign csrUpdates_94_addr = 12'h339;
  assign csrUpdates_94_data = rvfi_csr_mhpmevent25_wdata;
  assign csrUpdates_95_valid = commit_valid && (rvfi_csr_mhpmevent26_wdata != rvfi_csr_mhpmevent26_rdata);
  assign csrUpdates_95_addr = 12'h33A;
  assign csrUpdates_95_data = rvfi_csr_mhpmevent26_wdata;
  assign csrUpdates_96_valid = commit_valid && (rvfi_csr_mhpmevent27_wdata != rvfi_csr_mhpmevent27_rdata);
  assign csrUpdates_96_addr = 12'h33B;
  assign csrUpdates_96_data = rvfi_csr_mhpmevent27_wdata;
  assign csrUpdates_97_valid = commit_valid && (rvfi_csr_mhpmevent28_wdata != rvfi_csr_mhpmevent28_rdata);
  assign csrUpdates_97_addr = 12'h33C;
  assign csrUpdates_97_data = rvfi_csr_mhpmevent28_wdata;
  assign csrUpdates_98_valid = commit_valid && (rvfi_csr_mhpmevent29_wdata != rvfi_csr_mhpmevent29_rdata);
  assign csrUpdates_98_addr = 12'h33D;
  assign csrUpdates_98_data = rvfi_csr_mhpmevent29_wdata;
  assign csrUpdates_99_valid = commit_valid && (rvfi_csr_mhpmevent30_wdata != rvfi_csr_mhpmevent30_rdata);
  assign csrUpdates_99_addr = 12'h33E;
  assign csrUpdates_99_data = rvfi_csr_mhpmevent30_wdata;
  assign csrUpdates_100_valid = commit_valid && (rvfi_csr_mhpmevent31_wdata != rvfi_csr_mhpmevent31_rdata);
  assign csrUpdates_100_addr = 12'h33F;
  assign csrUpdates_100_data = rvfi_csr_mhpmevent31_wdata;
  assign csrUpdates_101_valid = commit_valid && (rvfi_csr_custom_wdata != rvfi_csr_custom_rdata);
  assign csrUpdates_101_addr = 12'hBC0;
  assign csrUpdates_101_data = rvfi_csr_custom_wdata;
endmodule
