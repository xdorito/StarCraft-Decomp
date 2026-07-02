// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.anim.$Transition extends hl.Class {

  dynamic function __constructor__(anim1: <none>, anim2: h3d.anim.Animation, _: h3d.anim.Animation) {
    var r1 = 1;
    var r2 = 1;
    while (true) {
      var d = anim1.frameCount * r1 - anim2.frameCount * r2;
      if (d == 0) {
        break;
      }
      if (0 > d) {
        r1++;
      }
      r2++;
    }
    // __add__@21
    // __add__@21
    // __add__@21
    // __add__@21
    // __add__@21
    // __constructor__@4897
    __constructor__(this, transitionName + "(" + anim1.name + "," + anim2.name + ")", anim1.frameCount * r1, anim1.sampling);
    this.anim1 = anim1;
    this.anim2 = anim2;
  }
}

class h3d.anim.Transition extends h3d.anim.Animation {
  var anim1: h3d.anim.Animation;
  var anim2: h3d.anim.Animation;

  static function __constructor__(transitionName: h3d.anim.Transition, anim1: <none>, anim2: h3d.anim.Animation, _: h3d.anim.Animation) {
    var r1 = 1;
    var r2 = 1;
    while (true) {
      var d = anim1.frameCount * r1 - anim2.frameCount * r2;
      if (d == 0) {
        break;
      }
      if (0 > d) {
        r1++;
      }
      r2++;
    }
    // __add__@21
    // __add__@21
    // __add__@21
    // __add__@21
    // __add__@21
    // __constructor__@4897
    __constructor__(this, transitionName + "(" + anim1.name + "," + anim2.name + ")", anim1.frameCount * r1, anim1.sampling);
    this.anim1 = anim1;
    this.anim2 = anim2;
  }

  function unbind(_: <none>) {
    // unbind@4371
    this.unbind(objectName);
    this.anim1.name(objectName);
    this.anim2.name(objectName);
  }

  function setFrame(_: Float) {
    // setFrame@4379
    this.setFrame(f);
    this.anim1.frameCount(this.frame % this.anim1.frameCount);
    this.anim2.frameCount(this.frame % this.anim2.frameCount);
  }

  function clone(_: h3d.anim.Animation): h3d.anim.Animation {
    a = a;
    if (a == null) {
      if ([missing expr].length <= 0) {
      }
      a = new h3d.anim.Transition@22302([missing expr].array[0], this.anim1, this.anim2);
    }
    // clone@4380
    a.anim1 = this.anim1.sampling(null);
    a.anim2 = this.anim2.sampling(null);
    return a;
  }

  function sync(_: other) {
    decompose = if (decompose == null) {
      false;
    } else {
      decompose;
    };
    if (decompose) {
      // thrown@23
      throw thrown("Decompose not supported on transition")
    }
    this.anim2.isSync = false;
    this.anim1.isSync = false;
    this.anim1.pause(null);
    this.anim2.pause(null);
  }

  function bind(_: h3d.scene.Object) {
    this.anim1.onAnimEnd(base);
    this.anim2.onAnimEnd(base);
  }

  function update(_: Float): Float {
    // update@4389
    var rt = this.update(dt);
    var st = dt - rt;
    var tmp = st;
    while ([no condition]) {
      tmp = this.anim1.sourceEvents(tmp);
    }
    tmp = tmp;
    while ([no condition]) {
      tmp = this.anim2.sourceEvents(tmp);
    }
    return rt;
  }

  function initAndBind(_: h3d.scene.Object) {
    // initAndBind@4390
    this.initAndBind(obj);
    this.anim1.events(obj);
    this.anim2.events(obj);
  }
}

