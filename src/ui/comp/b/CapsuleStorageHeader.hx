// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.comp.b.$CapsuleStorageHeader extends hl.Class {
  var ref: domkit.CompCapsuleStorageHeader;

  dynamic function __constructor__(parent: ent.b.Capsule, _: h2d.Object) {
    this.capsule = capsule;
    if (capsule.storage == null) {
    } else {
      if (capsule.storage. == null) {
        capsule.storage. = capsule.storage;
      }
    }
    // __constructor__@19980
    __constructor__(this, capsule.storage, parent);
  }
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.comp.b.CapsuleStorageHeader {
  return new ui.comp.b.CapsuleStorageHeader@12471(args.array(0), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

