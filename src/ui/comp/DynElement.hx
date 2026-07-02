// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.comp.DynElement extends ui.comp.Element {

  static function __constructor__(parent: ui.comp.DynElement, _: h2d.Object) {
    // __constructor__@8666
    __constructor__(this, parent);
    this.init();
  }

  function init() {}

  function registerCheckRebuild(_: Function): Dynamic {
    // __registerCheckRebuild@8361
    return this.__registerCheckRebuild(f, [missing expr]);
  }

  function rebuild() {
    // alloc_array@333
    // <none>@334
    this.bindList = <none>(alloc_array([missing expr], 0));
    // removeChildren@8328
    this.removeChildren();
    this.dom.contentRoot = this;
    this.init();
  }
}

class ui.comp.$DynElement extends hl.Class {

  dynamic function __constructor__(_: h2d.Object) {
    // __constructor__@8666
    __constructor__(this, parent);
    this.init();
  }
}

