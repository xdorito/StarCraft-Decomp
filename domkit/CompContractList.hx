// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompContractList extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompContractList;

  static function __constructor__(_: domkit.CompContractList) {
    // closure : <none>@20815
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompContractList cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@20816
    }
    // __constructor__@3837
    __constructor__(this, "contract-list", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompContractList cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.elt.$ContractList;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

