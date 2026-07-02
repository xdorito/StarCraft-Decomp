// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ent.$Chest extends hl.Class {
  var __clid: Int;

  dynamic function doUnserialize(__this: ent.Chest) {
    // set_storage@27345
  }

  dynamic function __constructor__(parent: <none>, _: ent.Building) {
    // __constructor__@10548
    __constructor__(this, kind, parent);
    // getClass@15771
    if (getClass(this) == ent.$Chest) {
      // afterNew@5092
      this.afterNew();
    }
  }

  dynamic function doSerialize(__this: ent.Chest) {
    if (__this.storage == null) {
    } else {
      if (__this.storage. == null) {
        __this.storage. = __this.storage;
      }
    }
    __ctx.input(__this.storage);
  }
}

// <failed to decompile class ent.Chest>

static function <none>(_: ent.Chest) {
  // unlock@9704
  reg0.unlock();
}

static function <none>(_: ent.Chest) {
  var win = new ui.win.StateExchange@19415(reg0, 0, true);
  win.closeWhenEmpty = true;
  // closure : <none>@28052
  win.onClose = reg0.<none>;
}

