// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hide.kit.$Category extends hl.Class {

  dynamic function __constructor__(id: hide.kit.Element, name: <none>, _: <none>) {
    this.closed = false;
    this.name = name;
    if (id != null) {
    }
    // __constructor__@24738
    __constructor__(this, parent, name);
  }
}

class hide.kit.Category extends hide.kit.Widget {
  var closed: Bool;
  var name: <none>;
  var openState: Bool;

  static function __constructor__(parent: hide.kit.Category, id: hide.kit.Element, name: <none>, _: <none>) {
    this.closed = false;
    this.name = name;
    if (id != null) {
    }
    // __constructor__@24738
    __constructor__(this, parent, name);
  }

  function makeSelf() {}

  function getEditMenuContent(): hl.types.ArrayObj {
    // getEditMenuContent@13431
    var content = this.getEditMenuContent();
    new dynobj@10325()["isSeparator"] = true;
    // unshift@71
    content.unshift(new dynobj@10325());
    new dynobj@10325()["label"] = "Collapse";
    // closure : collapse@24742
    new dynobj@10325()["click"] = this.collapse;
    // unshift@71
    content.unshift(new dynobj@10325());
    new dynobj@10325()["label"] = "Collapse All";
    // closure : <none>@31089
    new dynobj@10325()["click"] = this.root.<none>;
    // unshift@71
    content.unshift(new dynobj@10325());
    return content;
  }

  function getChildDisabled(): Bool {
    // isDisabled@13419
    if (!this.isDisabled()) {
      // get_value@24713
      if (this.get_value() != null) {
      }
    }
    if (this.get_value() != false) {
    }
    return true;
  }

  function collapse() {
    // toggleOpenState@24744
    this.toggleOpenState(false);
    // collapse@13438
    this.collapse();
  }

  function attachChildNative(_: hide.kit.Element) {
    if (child.native != null) {
      // get_nativeContent@13417
      // addChild@31062
      addChild(this.get_nativeContent(), child.native);
    }
  }

  function toggleOpenState(_: other) {
    if (force != null) {
    }
    this.openState = !this.openState;
    if (this.closed) {
      if (this.openState) {
      }
      // saveSetting@13454
      this.saveSetting([unknown enum variant], "openState", null);
    } else {
      if (this.openState) {
      }
      if (null) {
      }
      // saveSetting@13454
      this.saveSetting([unknown enum variant], "openState", false);
    }
    // refresh@24749
    this.refresh();
  }

  function syncValueUI() {}

  function makeInput(): h2d.Object {
    return null;
  }

  function stringToValue(_: <none>): Dynamic {
    // toLowerCase@1
    if (obj.toLowerCase() == "true") {
      return true;
    }
    // toLowerCase@1
    if (obj.toLowerCase() == "false") {
      return false;
    }
    return null;
  }

  function getDefaultFallback(): Dynamic {
    return null;
  }

  function refresh() {
    // toggleClass@31059
    toggleClass(this.native, "open", this.openState);
  }
}

static function <none>(_: hide.kit.KitRoot) {
  // collapse@13438
  reg0.collapse();
}

