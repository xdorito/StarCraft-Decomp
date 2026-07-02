// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompContractInfo extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompContractInfo;

  static function __constructor__(_: domkit.CompContractInfo) {
    // closure : <none>@20795
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.elt.ContractInfo@13024(args.array(0), args.array(1), args.array(2), args.array(3), parent);
    } == null) {
    } else {
      // closure : <none>@20796
    }
    // __constructor__@3837
    __constructor__(this, "contract-info", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.elt.ContractInfo@13024(args.array(0), args.array(1), args.array(2), args.array(3), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.elt.$ContractInfo;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

