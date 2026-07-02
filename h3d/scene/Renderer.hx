// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.scene.$PassObjects extends hl.Class {

  dynamic function __constructor__() {
    this.passes = new h3d.pass.PassList@908(null);
  }
}

class h3d.scene.$Renderer extends hl.Class {

  dynamic function __constructor__() {
    this.shadows = true;
    this.renderMode = [unknown enum variant];
    // alloc_array@333
    // <none>@334
    this.effects = <none>(alloc_array([missing expr], 0));
    this.debugging = false;
    this.hasSetTarget = false;
    this.emptyPasses = new h3d.pass.PassList@908(null);
    // alloc_array@333
    // <none>@334
    this.allPasses = <none>(alloc_array([missing expr], 0));
    this.passObjects = new haxe.ds.StringMap@137();
    // set_props@4298
    // closure capture
    <construct0>().0 = true;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@26449
    this.frontToBack = (passes: other, _: h3d.pass.PassList) -> {
      // depthSort@4311
      passes.1.depthSort(passes.0, reg1);
    };
    // closure capture
    <construct0>().0 = false;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@26450
    this.backToFront = (passes: other, _: h3d.pass.PassList) -> {
      // depthSort@4311
      passes.1.depthSort(passes.0, reg1);
    };
  }
}

// <failed to decompile class h3d.scene.Renderer>

static function <none>(passes: other, _: h3d.pass.PassList) {
  // depthSort@4311
  passes.1.depthSort(passes.0, reg1);
}

static function <none>(passes: other, _: h3d.pass.PassList) {
  // depthSort@4311
  passes.1.depthSort(passes.0, reg1);
}

