// This file is meant for Zvw extension instructions //
// Most instructions will fit the bit layout defined in RVV but this will
// make this implementation neat and easy to edit later on

let Predicates = [HasVInstructions] in {
    let hasSideEffects = 0, mayLoad = 0, mayStore = 0 in {
        def VCUNPACKR_V : VALUVs2<0b010001, 0b00000, OPMVV, "vcunpackr.v">;
        def VCUNPACKI_V : VALUVs2<0b010001, 0b00001, OPMVV, "vcunpacki.v">;

        // has encoding conflict with VQDOTU_VV when recompiling llvm
        //def VCPACK_VV : VALUVV<0b101000, OPMVV, "vcpack.vv">;

        // vdsmul
        def VDSMUL_VV : VALUVV<0b111001, OPMVV, "vdsmul.vv">;
        // the scalar is in the vector register vs1[0] for vdsmul.vs
        def VDSMUL_VS : VALUVV<0b111001, OPMVX, "vdsmul.vs">; 
    }
}