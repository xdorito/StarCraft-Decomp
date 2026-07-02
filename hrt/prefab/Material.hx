// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

// <failed to decompile class hrt.prefab.Material>

static function <none>(c: hrt.prefab.Prefab): Bool {
  // isOfType@387
  if (isOfType(c, hrt.prefab.$Material)) {
  }
  if (c.enabled) {
  }
  return false;
}

static function <none>(_: Function, _: Dynamic): Bool {
  return reg0(reg1);
}

static function <none>(c: hrt.prefab.Prefab): Bool {
  // isOfType@387
  if (isOfType(c, hrt.prefab.$Material)) {
  }
  if (c.enabled) {
  }
  return false;
}

static function <none>(o: other, _: h3d.scene.Object) {
  if (o.1.length <= 0) {
  }
  // concat@60
  if (o.1.length <= 0) {
    // __expand@84
    o.1.__expand(0);
  }
  o.1.array[0] = null.array[0].concat(reg1.children(null, false));
  while (reg1.children.length > 0) {
    if (reg1.children.length <= 0) {
      var c = null;
    }
    c = reg1.children.array[0];
    0++;
    if (!o.0(c)) {
      continue;
    }
    if (o.2.length <= 0) {
    }
    o.2.array[0](c);
  }
}

static function <none>(m: hrt.prefab.Material, _: h3d.mat.Material): Bool {
  if (reg1.name != m.name) {
    if (reg1.name != null) {
    }
  }
  if (reg1.name != m.materialName) {
  }
  return true;
}

static function <none>(_: Function, _: Dynamic): Bool {
  return reg0(reg1);
}

static function <none>(path: hrt.prefab.ContextShared, _: <none>): h3d.mat.Texture {
  return path.root2d(reg1, false);
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.1.refMatLib = temp.0.get_value();
}

static function <none>(_: hrt.prefab.Material): <none> {
  return reg0.refMatLib;
}

static function <none>(temp: other, _: Bool) {
  temp.3(reg1);
  // addOverrideProperty2@24670
  temp.1.addOverrideProperty2(temp.2.id, true);
  if (!reg1) {
    // rebuildInspector@13383
    temp.0.rebuildInspector();
  }
}

static function <none>(_: other) {
  while (reg0.2.get_length() > 0) {
    // get_length@552
    var o = reg0.2.array(0);
    0++;
    // remove@570
  }
  // rebuildInspector@13383
  reg0.0.rebuildInspector();
}

static function <none>(elements: other, _: hl.types.ArrayObj) {
  while (reg1.length > 0) {
    if (reg1.length <= 0) {
      var element = null;
    }
    element = reg1.array[0];
    0++;
    // check@14
    if (hide.kit.$Widget.check(element)) {
      var widget = element;
    }
    widget = null;
    if (widget != null) {
      var old = widget.onFieldChange;
      // closure capture
      <construct0>().0 = elements.0;
      // closure capture
      <construct0>().1 = elements.1;
      // closure capture
      <construct0>().2 = widget;
      // closure capture
      <construct0>().3 = old;
      // closure : <none>@24772
      widget.onFieldChange = (temp: other, _: Bool) -> {
        temp.3(reg1);
        // addOverrideProperty2@24670
        temp.1.addOverrideProperty2(temp.2.id, true);
        if (!reg1) {
          // rebuildInspector@13383
          temp.0.rebuildInspector();
        }
      };
      // alloc_array@333
      // <none>@334
      // alloc@626
      var over = alloc(<none>(alloc_array([missing expr], 0)), true);
      while (elements.1.overrides.get_length() > 0) {
        // get_length@552
        0++;
        if (elements.1.overrides.array(0).pname.split("/").pop() == widget.id) {
          // push@559
        }
      }
      // get_length@552
      if (over.get_length() > 0) {
        // getOrMakeLine@13444
        var line = widget.getOrMakeLine();
        var clearBtn = new hide.kit.Button@16460(null, "reset-", "");
        clearBtn.image = "icons/override.png";
        clearBtn.quiet = true;
        // closure capture
        <construct0>().0 = elements.0;
        // closure capture
        <construct0>().1 = elements.1;
        // closure capture
        <construct0>().2 = over;
        // closure : <none>@24784
        clearBtn.onClick = (_: other) -> {
          while (reg0.2.get_length() > 0) {
            // get_length@552
            var o = reg0.2.array(0);
            0++;
            // remove@570
          }
          // rebuildInspector@13383
          reg0.0.rebuildInspector();
        };
        clearBtn.tooltip = "This material property is currently overridden";
        // addDecorationLeft@24775
        line.addDecorationLeft(clearBtn);
      }
    }
    if (elements.2.length <= 0) {
    }
    elements.2.array[0](element.children);
  }
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.colorMask = temp.1.get_value();
}

static function <none>(_: other): Int {
  return reg0.colorMask;
}

static function <none>(_: Function): Dynamic {
  return reg0();
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.colorMask = temp.1.get_value();
}

static function <none>(_: other): Int {
  return reg0.colorMask;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.colorMask = temp.1.get_value();
}

static function <none>(_: other): Int {
  return reg0.colorMask;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.colorMask = temp.1.get_value();
}

static function <none>(_: other): Int {
  return reg0.colorMask;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.enableStencil = temp.1.get_value();
}

static function <none>(_: other): other {
  return reg0.enableStencil;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.stencilCompare = temp.1.get_value();
}

static function <none>(_: other): <none> {
  return reg0.stencilCompare;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.stencilFailOp = temp.1.get_value();
}

static function <none>(_: other): <none> {
  return reg0.stencilFailOp;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.depthFailOp = temp.1.get_value();
}

static function <none>(_: other): <none> {
  return reg0.depthFailOp;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.stencilPassOp = temp.1.get_value();
}

static function <none>(_: other): <none> {
  return reg0.stencilPassOp;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.stencilReadMask = temp.1.get_value();
}

static function <none>(_: other): Int {
  return reg0.stencilReadMask;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.stencilReadMask = temp.1.get_value();
}

static function <none>(_: other): Int {
  return reg0.stencilReadMask;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.stencilReadMask = temp.1.get_value();
}

static function <none>(_: other): Int {
  return reg0.stencilReadMask;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.stencilReadMask = temp.1.get_value();
}

static function <none>(_: other): Int {
  return reg0.stencilReadMask;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.stencilReadMask = temp.1.get_value();
}

static function <none>(_: other): Int {
  return reg0.stencilReadMask;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.stencilReadMask = temp.1.get_value();
}

static function <none>(_: other): Int {
  return reg0.stencilReadMask;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.stencilReadMask = temp.1.get_value();
}

static function <none>(_: other): Int {
  return reg0.stencilReadMask;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.stencilReadMask = temp.1.get_value();
}

static function <none>(_: other): Int {
  return reg0.stencilReadMask;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.stencilWriteMask = temp.1.get_value();
}

static function <none>(_: other): Int {
  return reg0.stencilWriteMask;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.stencilWriteMask = temp.1.get_value();
}

static function <none>(_: other): Int {
  return reg0.stencilWriteMask;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.stencilWriteMask = temp.1.get_value();
}

static function <none>(_: other): Int {
  return reg0.stencilWriteMask;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.stencilWriteMask = temp.1.get_value();
}

static function <none>(_: other): Int {
  return reg0.stencilWriteMask;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.stencilWriteMask = temp.1.get_value();
}

static function <none>(_: other): Int {
  return reg0.stencilWriteMask;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.stencilWriteMask = temp.1.get_value();
}

static function <none>(_: other): Int {
  return reg0.stencilWriteMask;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.stencilWriteMask = temp.1.get_value();
}

static function <none>(_: other): Int {
  return reg0.stencilWriteMask;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.stencilWriteMask = temp.1.get_value();
}

static function <none>(_: other): Int {
  return reg0.stencilWriteMask;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.stencilValue = temp.1.get_value();
}

static function <none>(_: other): Int {
  return reg0.stencilValue;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.stencilValue = temp.1.get_value();
}

static function <none>(_: other): Int {
  return reg0.stencilValue;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.stencilValue = temp.1.get_value();
}

static function <none>(_: other): Int {
  return reg0.stencilValue;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.stencilValue = temp.1.get_value();
}

static function <none>(_: other): Int {
  return reg0.stencilValue;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.stencilValue = temp.1.get_value();
}

static function <none>(_: other): Int {
  return reg0.stencilValue;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.stencilValue = temp.1.get_value();
}

static function <none>(_: other): Int {
  return reg0.stencilValue;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.stencilValue = temp.1.get_value();
}

static function <none>(_: other): Int {
  return reg0.stencilValue;
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.stencilValue = temp.1.get_value();
}

static function <none>(_: other): Int {
  return reg0.stencilValue;
}

static function <none>(_: Function, _: hrt.prefab.Prefab): Bool {
  return reg0(reg1);
}

static function <none>(_: other, _: Bool) {
  if (null == null) {
  } else {
    // closure : <none>@24862
  }
  // findParent@4791
  var fx = findParent(_.1, hrt.prefab.fx.$FX, null.<none>, null, null);
  if (fx != null) {
    // rebuildPrefab@13384
    _.0.rebuildPrefab(fx);
  }
}

static function <none>(_: other, _: Bool) {
  if (null == null) {
  } else {
    // closure : <none>@24862
  }
  // findParent@4791
  var fx = findParent(_.1, hrt.prefab.fx.$FX, null.<none>, null, null);
  if (fx != null) {
    // rebuildPrefab@13384
    _.0.rebuildPrefab(fx);
  }
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.diffuseMap = temp.1.get_value();
}

static function <none>(_: hrt.prefab.Material): <none> {
  return reg0.diffuseMap;
}

static function <none>(_: other, _: Bool) {
  if (null == null) {
  } else {
    // closure : <none>@24862
  }
  // findParent@4791
  var fx = findParent(_.1, hrt.prefab.fx.$FX, null.<none>, null, null);
  if (fx != null) {
    // rebuildPrefab@13384
    _.0.rebuildPrefab(fx);
  }
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.normalMap = temp.1.get_value();
}

static function <none>(_: hrt.prefab.Material): <none> {
  return reg0.normalMap;
}

static function <none>(_: other, _: Bool) {
  if (null == null) {
  } else {
    // closure : <none>@24862
  }
  // findParent@4791
  var fx = findParent(_.1, hrt.prefab.fx.$FX, null.<none>, null, null);
  if (fx != null) {
    // rebuildPrefab@13384
    _.0.rebuildPrefab(fx);
  }
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.specularMap = temp.1.get_value();
}

static function <none>(_: hrt.prefab.Material): <none> {
  return reg0.specularMap;
}

static function <none>(_: other, _: Bool) {
  if (null == null) {
  } else {
    // closure : <none>@24862
  }
  // findParent@4791
  var fx = findParent(_.1, hrt.prefab.fx.$FX, null.<none>, null, null);
  if (fx != null) {
    // rebuildPrefab@13384
    _.0.rebuildPrefab(fx);
  }
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.wrapRepeat = temp.1.get_value();
}

static function <none>(_: hrt.prefab.Material): Bool {
  return reg0.wrapRepeat;
}

static function <none>(_: Function): Dynamic {
  return reg0();
}

static function <none>(_: other, _: Bool) {
  if (null == null) {
  } else {
    // closure : <none>@24862
  }
  // findParent@4791
  var fx = findParent(_.1, hrt.prefab.fx.$FX, null.<none>, null, null);
  if (fx != null) {
    // rebuildPrefab@13384
    _.0.rebuildPrefab(fx);
  }
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.color = temp.1.get_value();
}

static function <none>(_: hrt.prefab.Material): hl.types.ArrayBytes_Float {
  return reg0.color;
}

static function <none>(_: other, _: Bool) {
  if (null == null) {
  } else {
    // closure : <none>@24862
  }
  // findParent@4791
  var fx = findParent(_.1, hrt.prefab.fx.$FX, null.<none>, null, null);
  if (fx != null) {
    // rebuildPrefab@13384
    _.0.rebuildPrefab(fx);
  }
}

static function <none>(temp: other, _: Bool) {
  // get_value@24713
  temp.0.mainPassName = temp.1.get_value();
}

static function <none>(_: hrt.prefab.Material): <none> {
  return reg0.mainPassName;
}

