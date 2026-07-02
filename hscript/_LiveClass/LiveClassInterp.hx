// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hscript._LiveClass.LiveClassInterp extends hscript.Interp {
  var version: Int;
  var newVarCount: Int;
  var functions: hl.types.ArrayDyn;

  static function __constructor__(_: hscript._LiveClass.LiveClassInterp) {
    // alloc_array@333
    // <none>@334
    // alloc@626
    this.functions = alloc(<none>(alloc_array([missing expr], 0)), true);
    this.newVarCount = 0;
    this.version = -1;
    // __constructor__@10000
    __constructor__(this);
  }
}

