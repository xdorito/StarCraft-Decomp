// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompCapsuleStorageHeader extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompCapsuleStorageHeader;

  static function __constructor__(_: domkit.CompCapsuleStorageHeader) {
    // closure : <none>@19993
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.b.CapsuleStorageHeader@12471(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@19994
    }
    // __constructor__@3837
    __constructor__(this, "capsule-storage-header", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.b.CapsuleStorageHeader@12471(args.array(0), parent);
    }.<none>, domkit.$CompStorageCapacities.inst);
    this.classValue = ui.comp.b.$CapsuleStorageHeader;
    this.parser = domkit.$CompStorageCapacities.inst.parser;
  }
}

