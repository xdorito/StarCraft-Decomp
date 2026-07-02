// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.input.persona.$InHandElement extends hl.Class {

  dynamic function canDropElement(): Bool {
    // check@14
    if (ent.e.$Torchlight.check(el)) {
    }
    if (null != null) {
      // canDrop@27435
    }
    if (null != null) {
      return null;
    }
    return true;
  }

  dynamic function __constructor__(_: ent.Element) {
    this.el = el;
    // __constructor__@13505
    __constructor__(this);
    this.allowControl = true;
    // objectToDynamic@5353
    this.inHandBody = $Game._inst.physics.objectToDynamic($Game._inst.me.persona.inHandObj, null);
  }
}

class ui.input.persona.InHandElement extends ui.input.Input {
  var el: ent.Element;
  var inHandBody: other;

  static function canDropElement(el: ent.Element): Bool {
    // check@14
    if (ent.e.$Torchlight.check(el)) {
    }
    if (null != null) {
      // canDrop@27435
    }
    if (null != null) {
      return null;
    }
    return true;
  }

  static function __constructor__(el: ui.input.persona.InHandElement, _: ent.Element) {
    this.el = el;
    // __constructor__@13505
    __constructor__(this);
    this.allowControl = true;
    // objectToDynamic@5353
    this.inHandBody = $Game._inst.physics.objectToDynamic($Game._inst.me.persona.inHandObj, null);
  }

  function activate(): Bool {
    // alloc_array@333
    // <none>@334
    // alloc@626
    // call@9789
    return false;
  }

  function tryCancel(): Bool {
    return false;
  }

  function update(_: Float) {
    // update@13504
    this.update(dt);
    if ($Game._inst.me.persona.inHandItem == null) {
      // cancel@13499
      this.cancel();
    }
  }

  function actionDefault() {
    // dropAtCursor@42594
  }

  function doRemove() {
    var persona = $Game._inst.me.persona;
    if (persona.inHandItem == null) {
      return;
    }
    if (persona.inHandItem.constructorIndex == 1) {
      var pel = persona.inHandItem.0;
      if (pel == this.el) {
        new dynobj@10325()["fileName"] = "src/ui/input/persona/InHandElement.hx";
        new dynobj@10325()["lineNumber"] = 43;
        new dynobj@10325()["className"] = "ui.input.persona.InHandElement";
        new dynobj@10325()["methodName"] = "doRemove";
        trace("Forcing drop element");
        // dropElement@10195
        persona.dropElement(new h3d.VectorImpl@664(persona.x, persona.y, persona.z));
      }
    }
    // doRemove@13501
    this.doRemove();
  }

  function dropAtCursor(): Bool {
    var persona = $Game._inst.me.persona;
    if (persona.inHandItem == null) {
      return false;
    }
    if (persona.inHandItem.constructorIndex == 1) {
      var pel = persona.inHandItem.0;
      // canDropElement@42587
      if (!canDropElement(pel)) {
        return false;
      }
      // getCursorRay@13742
      var ray = $Game._inst.ui.getCursorRay(null, null, true);
      var maxHeight = 10;
      // getMaxInteractionDistance@13169
      var max = $Game._inst.persoCtrl.getMaxInteractionDistance(pel, $Game._inst.persoCtrl.defaultInput) * 0.9;
      // toMatrix@4363
      var m = $Game._inst.me.persona.prevPos().toMatrix(null);
      m._41 = $Game._inst.me.persona.x;
      m._42 = $Game._inst.me.persona.y;
      m._43 = $Game._inst.me.persona.z;
      var up.x = m._31;
      var up.y = m._32;
      var up.z = m._33;
    } else {
      // math_sqrt@15808
    }
    up.x = up.x * 1 / math_sqrt(0);
    up.y = up.y * 1 / math_sqrt(0);
    up.z = up.z * 1 / math_sqrt(0);
    m._41 = ray.px;
    m._42 = ray.py;
    m._43 = ray.pz;
    // alloc_bytes@14396
    alloc_bytes(8)[0 << 3] = max;
    0++;
    // allocF64@57
    var bestFraction = allocF64(alloc_bytes(8), 1);
    // from@19646
    // closure : <none>@42595
    // dynamicCast@5344
    dynamicCast($Game._inst.physics, this.inHandBody, m, new h3d.VectorImpl@664(ray.lx, ray.ly, ray.lz), max, from([unknown enum variant]), bestFraction.<none>);
    if (bestFraction.length <= 0) {
    }
    if (bestFraction.length <= 0) {
    }
    m._41 = m._41 + ray.lx * bestFraction.bytes[0 << 3] - logic.$CollisionManager.EPSILON;
    m._42 = m._42 + ray.ly * bestFraction.bytes[0 << 3] - logic.$CollisionManager.EPSILON;
    m._43 = m._43 + ray.lz * bestFraction.bytes[0 << 3] - logic.$CollisionManager.EPSILON;
    // alloc_bytes@14396
    alloc_bytes(8)[0 << 3] = maxHeight;
    0++;
    // allocF64@57
    bestFraction = allocF64(alloc_bytes(8), 1);
    // from@19646
    // closure : <none>@42596
    // dynamicCast@5344
    dynamicCast($Game._inst.physics, this.inHandBody, m, new h3d.VectorImpl@664(up.x * -1, up.y * -1, up.z * -1), maxHeight, from([unknown enum variant]), bestFraction.<none>);
    if (bestFraction.length <= 0) {
    }
    if (bestFraction.bytes[0 << 3] != reg48) {
      if (bestFraction.length <= 0) {
      }
      var candidatePos = new h3d.VectorImpl@664(m._41 + up.x * -bestFraction.bytes[0 << 3], m._42 + up.y * -bestFraction.bytes[0 << 3], m._43 + up.z * -bestFraction.bytes[0 << 3]);
      // dropElement@10195
      persona.dropElement(candidatePos);
      return true;
    }
    return false;
  }
}

static function <none>(contact: hl.types.ArrayBytes_Float, _: other): Bool {
  if (contact.length <= 0) {
  }
  if (contact.length <= 0) {
    // __expand@196
    contact.__expand(0);
  }
  contact.bytes[0 << 3] = reg1.fraction;
  return true;
}

static function <none>(contact: hl.types.ArrayBytes_Float, _: other): Bool {
  if (contact.length <= 0) {
  }
  if (contact.length <= 0) {
    // __expand@196
    contact.__expand(0);
  }
  contact.bytes[0 << 3] = reg1.fraction;
  return true;
}

