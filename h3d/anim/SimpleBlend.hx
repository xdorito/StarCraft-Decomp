// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.anim.$SimpleBlend extends hl.Class {

  dynamic function __constructor__(anim2: h3d.anim.Animation, objects: h3d.anim.Animation, _: haxe.ds.StringMap) {
    // __constructor__@29679
    __constructor__(this, "blend", anim1, anim2);
    this.objectsMap = objects;
    if (anim1.isInstance) {
      if (anim2.isInstance) {
        // setupInstance@29688
        this.setupInstance();
      }
    }
  }
}

class h3d.anim.SimpleBlend extends h3d.anim.Transition {
  var objectsMap: haxe.ds.StringMap;

  static function __constructor__(anim1: h3d.anim.SimpleBlend, anim2: h3d.anim.Animation, objects: h3d.anim.Animation, _: haxe.ds.StringMap) {
    // __constructor__@29679
    __constructor__(this, "blend", anim1, anim2);
    this.objectsMap = objects;
    if (anim1.isInstance) {
      if (anim2.isInstance) {
        // setupInstance@29688
        this.setupInstance();
      }
    }
  }

  function setupInstance() {
    // copy@78
    while (this.anim1.objects.copy().length > 0) {
      if (this.anim1.objects.copy().length <= 0) {
        var o = null;
      }
      o = this.anim1.objects.copy().array[0];
      0++;
      // get@532
      if (this.objectsMap.get(o.objectName)) {
        this.anim1.name(o.objectName);
      }
    }
    // copy@78
    while (this.anim2.objects.copy().length > 0) {
      if (this.anim2.objects.copy().length <= 0) {
        o = null;
      }
      o = this.anim2.objects.copy().array[0];
      0++;
      // get@532
      if (!this.objectsMap.get(o.objectName)) {
        this.anim2.name(o.objectName);
      }
    }
    // alloc_array@333
    // <none>@334
    this.objects = <none>(alloc_array([missing expr], 0));
    // getObjects@4378
    // concat@60
    this.objects = this.objects.concat(this.anim1.getObjects());
    // getObjects@4378
    // concat@60
    this.objects = this.objects.concat(this.anim2.getObjects());
    this.isInstance = true;
  }

  function sync(_: other) {
    decompose = if (decompose == null) {
      false;
    } else {
      decompose;
    };
    if (!decompose) {
      // sync@29683
      this.sync(false);
    } else {
      this.anim2.isSync = false;
      this.anim1.isSync = false;
      this.anim1.pause(true);
      this.anim2.pause(true);
    }
  }

  function clone(_: h3d.anim.Animation): h3d.anim.Animation {
    a = a;
    if (a == null) {
      a = new h3d.anim.SimpleBlend@22310(this.anim1, this.anim2, this.objectsMap);
    }
    // clone@29682
    a.objectsMap = this.objectsMap;
    return a;
  }

  function createInstance(_: h3d.scene.Object): h3d.anim.Animation {
    return new h3d.anim.SimpleBlend@22310(this.anim1.speed(base), this.anim2.speed(base), this.objectsMap);
  }
}

