// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompStorageCapacities extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompStorageCapacities;

  static function __constructor__(_: domkit.CompStorageCapacities) {
    // closure : <none>@19991
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.StorageCapacities@12468(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@19992
    }
    // __constructor__@3837
    __constructor__(this, "storage-capacities", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.StorageCapacities@12468(args.array(0), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.comp.$StorageCapacities;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

