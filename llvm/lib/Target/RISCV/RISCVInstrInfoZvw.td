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

// having fixed the has side effects value as these instrs will never have an output reg 
// they will write to an internal register

class ZvwInitV<bits<6> funct6, string mnemonic>
    :RVInstV<funct6, 0, OPIVV, (outs), (ins VR:$vs2, VMaskOp:$vm), mnemonic, "$vs2$vm">{
        let vd             = 0;
        let hasSideEffects = 1;
        let mayLoad        = 0;
        let mayStore       = 0;
    }

class ZvwInitS<bits<6> funct6, string mnemonic>
    :RVInstVX<funct6, OPIVX, (outs), (ins GPR:$rs1, VMaskOp:$vm), mnemonic, "$rs1$vm">{
        let vd             = 0;
        let vs2            = 0;
        let hasSideEffects = 1;
        let mayLoad        = 0;
        let mayStore       = 0;
    }

class ZvwInitI<bits<6> funct6, string mnemonic>
    :RVInstIVI<funct6, (outs), (ins uimm5:$imm, VMaskOp:$vm), mnemonic, "$imm$vm">{
        let vd             = 0;
        let vs2            = 0;
        let hasSideEffects = 1;
        let mayLoad        = 0;
        let mayStore       = 0;
    }

let Predicates = [HasVInstructions] in {
  def VDSMACINI_V : ZvwInitV<0b010101, "vdsmacini.v">;
  def VDSMACINI_S : ZvwInitS<0b010101, "vdsmacini.s">;
  def VDSMACINI_I : ZvwInitI<0b010101, "vdsmacini.i">;
}
