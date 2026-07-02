// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hide.kit.$List extends hl.Class {

  dynamic function __constructor__(id: hide.kit.Element, makeLine: <none>, createItem: Function, _: Function) {
    if (this.makeLine == null) {
      // closure : makeLine@31100
      this.makeLine = this.makeLine;
    }
    if (this.createItem == null) {
      // closure : createItem@31101
      this.createItem = this.createItem;
    }
    this.currentDragIndex = -1;
    this.noCollapse = false;
    // __constructor__@24738
    __constructor__(this, parent, id);
    this.makeLine = makeLine;
    this.createItem = createItem;
  }
}

class hide.kit.$KitListHeader extends hl.Class {

  dynamic function __constructor__(id: hide.kit.Element, _: <none>) {
    // __constructor__@24776
    __constructor__(this, parent, id);
  }
}

class hide.kit.List extends hide.kit.Widget {
  var noCollapse: Bool;
  var openState: Bool;
  var currentDragIndex: Int;

  dynamic function makeLine(content: hide.kit.Element, item: hide.kit.Element, index: Dynamic, _: Int) {}

  dynamic function createItem(): Dynamic {
    return new dynobj@10325();
  }

  static function __constructor__(parent: hide.kit.List, id: hide.kit.Element, makeLine: <none>, createItem: Function, _: Function) {
    if (this.makeLine == null) {
      // closure : makeLine@31100
      this.makeLine = this.makeLine;
    }
    if (this.createItem == null) {
      // closure : createItem@31101
      this.createItem = this.createItem;
    }
    this.currentDragIndex = -1;
    this.noCollapse = false;
    // __constructor__@24738
    __constructor__(this, parent, id);
    this.makeLine = makeLine;
    this.createItem = createItem;
  }

  function makeSelf() {
    // isIndeterminate@24725
    if (this.isIndeterminate()) {
      // makeIndeterminateWidget@24717
      this.makeIndeterminateWidget();
      return;
    }
  }

  function resetDragStyle() {}

  function makeChildren() {}

  function regenerateItems() {}

  function getDragKey(): <none> {
    // getIdPath@13422
    // __add__@21
    // toLowerCase@1
    return this.getIdPath() + "list-drag-index".toLowerCase();
  }

  function change(_: other) {
    if (this.parent != null) {
      // closure capture
      <construct0>().0 = params;
      // closure capture
      <construct0>().1 = this;
      // closure : <none>@31114
      if (params.recordUndo) {
      }
      if (!this.noUndo) {
      }
      this.parent.<field14>({callback: (_: other) -> {
        reg0.0.callback();
        // changeBehaviorInternal@24724
        reg0.1.changeBehaviorInternal(reg0.0.isTemporaryEdit);
      }, isTemporaryEdit: params.isTemporaryEdit, recordUndo: false});
    }
  }

  function syncValueUI() {
    // regenerateItems@31105
    this.regenerateItems();
  }

  function makeInput(): h2d.Object {
    new dynobj@10325()["fileName"] = "hide/kit/List.hx";
    new dynobj@10325()["lineNumber"] = 295;
    new dynobj@10325()["className"] = "hide.kit.List";
    new dynobj@10325()["methodName"] = "makeInput";
    throw new haxe.exceptions.NotImplementedException@10324(null, null, new dynobj@10325())
  }

  function stringToValue(_: <none>): Dynamic {
    new dynobj@10325()["fileName"] = "hide/kit/List.hx";
    new dynobj@10325()["lineNumber"] = 299;
    new dynobj@10325()["className"] = "hide.kit.List";
    new dynobj@10325()["methodName"] = "stringToValue";
    throw new haxe.exceptions.NotImplementedException@10324(null, null, new dynobj@10325())
  }

  function getDefaultFallback(): Dynamic {
    // alloc_array@333
    // <none>@334
    // alloc@626
    return alloc(<none>(alloc_array([missing expr], 0)), true);
  }

  function refresh() {
    if (!this.openState) {
    }
    if (!this.noCollapse) {
    }
    // toggleClass@31059
    toggleClass(this.native, "open", true);
  }

  function valueEqual(_tmp_b: Dynamic, _: Dynamic): Bool {
    var a = _tmp_a;
    var b = _tmp_b;
    // diffArray@31115
    if (diffArray(a, b) == [unknown enum variant]) {
    }
    return false;
  }
}

class hide.kit.KitListHeader extends hide.kit.Line {
  var target: h2d.Object;

  static function __constructor__(parent: hide.kit.KitListHeader, id: hide.kit.Element, _: <none>) {
    // __constructor__@24776
    __constructor__(this, parent, id);
  }

  function get_nativeContent(): h2d.Object {
    return this.target;
  }

  function makeSelf() {}
}

static function <none>(_: other) {
  reg0.0.callback();
  // changeBehaviorInternal@24724
  reg0.1.changeBehaviorInternal(reg0.0.isTemporaryEdit);
}

