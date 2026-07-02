// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.input.editor.Decal {
  var editor: ui.input.editor.EditorController;
  var outlineColor: Int;
  var outlineShader: shaders.Outline;
  var outlineSize: Float;
  var boundBox: h3d.scene.Box;
  var id: Int;
  var obj: h3d.scene.Object;
  var mesh: h3d.scene.Mesh;
  var shader: h3d.shader.pbr.DecalPBR;
  var interact: h3d.scene.Interactive;
  var x: Float;
  var y: Float;
  var z: Float;
  var packId: <none>;
  var decalIndex: Int;
  var color: Int;
  var defaultColor: Int;
  var rotation: Float;
  var normal: h3d.VectorImpl;
  var scale: other;
  var layerIndex: Int;
  var refOrientation: h3d.VectorImpl;

  static function __constructor__(packId: ui.input.editor.Decal, decalIndex: <none>, editor: Int, _: ui.input.editor.EditorController) {
    this.refOrientation = new h3d.VectorImpl@664(0, 0, 1);
    this.scale = {x: 1, y: 0, z: 1};
    this.normal = new h3d.VectorImpl@664(0, 0, 1);
    this.defaultColor = 16777214;
    this.outlineSize = 1;
    this.editor = editor;
    this.packId = packId;
    this.decalIndex = decalIndex;
    // init@15059
    this.init();
  }

  static function fromData(editor: ui.input.editor.EditorController, data: st.dat.Decal): ui.input.editor.Decal {
    try {
      // get@2123
      if (get(data.pack) != null) {
      }
      var packId = if (null != null) {
        null;
      } else {
        "DecalPack_CommonShapes";
      };
      var decal = new ui.input.editor.Decal@2908(packId, data.decalIndex, editor);
      decal.id = data.id;
      // setPosition@15066
      decal.setPosition(new h3d.VectorImpl@664(data.position.x, data.position.y, data.position.z));
      if (data.rotation.z != null) {
      }
      decal.rotation = 0;
      if (data.normal != null) {
        decal.normal = new h3d.VectorImpl@664(data.normal.x, data.normal.y, data.normal.z);
      } else {
        decal.normal = new h3d.VectorImpl@664(0, 0, 1);
      }
      if (data.scale.x != null) {
      }
      if (data.scale.y != null) {
      }
      if (data.scale.z != null) {
      }
      // setScale@15070
      decal.setScale(1, 0, 0);
      // syncRotation@15074
      decal.syncRotation();
      if (data.color != null) {
        // set_color@15084
      }
      // set_layerIndex@15061
      return decal;
    }
    // string@388
    // __add__@21
    // __add__@21
    // itos@24
    // __alloc__@16
    // __add__@21
    // __add__@21
    new dynobj@10325()["fileName"] = "src/ui/input/editor/Decal.hx";
    new dynobj@10325()["lineNumber"] = 297;
    new dynobj@10325()["className"] = "ui.input.editor.Decal";
    new dynobj@10325()["methodName"] = "fromData";
    trace("can't create decal " + string(data.pack) + "/" + data.decalIndex + ".");
    return null;
  }

  function get_game(): Game {
    return $Game._inst;
  }

  function init() {
    // initObject@15060
    this.initObject();
    // initInteractive@15079
    this.initInteractive();
    if (this.obj != null) {
      if (this.editor.modelContainer != null) {
        var decals = this.editor.modelContainer.cullingCollider("decals");
        if (decals == null) {
          decals = new h3d.scene.Object@653(this.editor.modelContainer);
          decals.name = "decals";
        }
        // addChildAt@3910
        decals.addChildAt(this.obj, this.layerIndex);
      }
    }
  }

  function initObject() {
    // removeObject@15077
    this.removeObject();
    this.obj = new h3d.scene.Object@653(null);
    var c = new h3d.prim.Cube@4362(1, 1, 1, true);
    c = new h3d.prim.Cube@4362();
    // addNormals@9345
    c.addNormals();
    this.mesh = new h3d.scene.pbr.Decal@16957(c, null, this.obj);
    // set_depthWrite@3495
    this.shader = new h3d.shader.pbr.DecalPBR@2910();
    // loadTexture@15158
    this.shader.albedoTexture__ = loadTexture(this.packId, this.decalIndex);
    this.shader.fadePower__ = 1;
    this.shader.fadeStart__ = 1;
    this.shader.fadeEnd__ = 1;
    this.shader.albedoStrength__ = 1;
    this.shader.normalStrength__ = 0;
    this.shader.pbrStrength__ = 1;
    this.shader.emissiveStrength__ = 0;
    this.shader.constModified = true;
    this.shader.USE_NORMAL_FADE__ = false;
    this.shader.constModified = true;
    if (this.shader.albedoStrength__ != 0) {
    }
    if (this.shader.albedoTexture__ != null) {
    }
    this.shader.USE_ALBEDO__ = false;
    this.shader.constModified = true;
    this.shader.CENTERED__ = true;
    // addShader@3472
    try {
      var pbr = new h3d.shader.pbr.PropsTexture@13247(this.shader.albedoTexture__);
      // addShader@3472
    }
    // caught@2493
    var e = caught([missing expr]).__exceptionMessage();
    // string@388
    // __add__@21
    new dynobj@10325()["fileName"] = "src/ui/input/editor/Decal.hx";
    new dynobj@10325()["lineNumber"] = 89;
    new dynobj@10325()["className"] = "ui.input.editor.Decal";
    new dynobj@10325()["methodName"] = "initObject";
    trace("Error loading pbr texture: " + string(e));
    // setPassName@3465
    this.mesh.material.passes.setPassName("decal");
    // setBlendMode@3467
    this.mesh.material.passes.setBlendMode([unknown enum variant]);
    // set_castShadows@4571
    var stencil = new h3d.mat.Stencil@688();
    // setOp@3510
    stencil.setOp([unknown enum variant], [unknown enum variant], [unknown enum variant]);
    // setFunc@3511
    setFunc(stencil, [unknown enum variant], 8, 8, 0);
    this.mesh.material.passes.stencil = stencil;
    // set_color@15084
    // setScale@15070
    this.setScale(this.scale.x, this.scale.y, this.scale.z);
    // syncPosition@15065
    this.syncPosition();
  }

  function set_layerIndex(_: Int): Int {
    this.layerIndex = v;
    if (this.obj != null) {
      var decals = if (this.editor != null) {
        this.editor.modelContainer.cullingCollider("decals");
      } else {
        null;
      };
      if (decals != null) {
        // addChildAt@3910
        decals.addChildAt(this.obj, v);
      }
    }
    return this.layerIndex;
  }

  function set_x(_: Float): Float {
    if (this.obj != null) {
      if (this.obj.x != v) {
        if (true) {
          this.obj.flags = this.obj.flags || 1;
        } else {
          this.obj.flags = this.obj.flags && 1 ^ -1;
        }
        if (true) {
          if (this.obj.flags && 131072 != 0) {
            this.obj.flags = this.obj.flags || 262144;
          }
        }
      }
      this.obj.x = v;
    }
    this.x = v;
    return v;
  }

  function set_y(_: Float): Float {
    if (this.obj != null) {
      if (this.obj.y != v) {
        if (true) {
          this.obj.flags = this.obj.flags || 1;
        } else {
          this.obj.flags = this.obj.flags && 1 ^ -1;
        }
        if (true) {
          if (this.obj.flags && 131072 != 0) {
            this.obj.flags = this.obj.flags || 262144;
          }
        }
      }
      this.obj.y = v;
    }
    this.y = v;
    return v;
  }

  function set_z(_: Float): Float {
    if (this.obj != null) {
      if (this.obj.z != v) {
        if (true) {
          this.obj.flags = this.obj.flags || 1;
        } else {
          this.obj.flags = this.obj.flags && 1 ^ -1;
        }
        if (true) {
          if (this.obj.flags && 131072 != 0) {
            this.obj.flags = this.obj.flags || 262144;
          }
        }
      }
      this.obj.z = v;
    }
    this.z = v;
    return v;
  }

  function syncPosition() {
    // set_x@15062
    // set_y@15063
    // set_z@15064
  }

  function setPosition(_: h3d.VectorImpl) {
    // set_x@15062
    // set_y@15063
    // set_z@15064
  }

  function getPosition(): h3d.VectorImpl {
    if (this.obj != null) {
      // localToGlobal@3900
      return this.obj.localToGlobal(null);
    }
    return null;
  }

  function getBounds(_: other): h3d.col.Bounds {
    if (global == null) {
    }
    if (this.obj != null) {
      if (true) {
      }
      // getBounds@3903
      return this.obj.getBounds(null, this.obj);
    }
    return null;
  }

  function applyShader(_: h3d.shader.pbr.DecalPBR) {
    // removeShader@3476
    this.shader = sh;
    // addShader@3472
  }

  function setScale(stretch: Float, thickness: Float, _: Float) {
    this.scale.x = value;
    this.scale.y = stretch;
    this.scale.z = thickness;
    // applyDecalScale@23380
    applyDecalScale(this.obj, value, stretch, thickness);
  }

  function getDirection(): h3d.VectorImpl {
    // getRotationQuat@3952
    // toMatrix@4363
    var p = new h3d.VectorImpl@664(this.refOrientation.x * this.obj.getRotationQuat().toMatrix(null)._11 + this.refOrientation.y * this.obj.getRotationQuat().toMatrix(null)._21 + this.refOrientation.z * this.obj.getRotationQuat().toMatrix(null)._31 + this.obj.getRotationQuat().toMatrix(null)._41, this.refOrientation.x * this.obj.getRotationQuat().toMatrix(null)._12 + this.refOrientation.y * this.obj.getRotationQuat().toMatrix(null)._22 + this.refOrientation.z * this.obj.getRotationQuat().toMatrix(null)._32 + this.obj.getRotationQuat().toMatrix(null)._42, this.refOrientation.x * this.obj.getRotationQuat().toMatrix(null)._13 + this.refOrientation.y * this.obj.getRotationQuat().toMatrix(null)._23 + this.refOrientation.z * this.obj.getRotationQuat().toMatrix(null)._33 + this.obj.getRotationQuat().toMatrix(null)._43);
    // fmt@18094
    p.x = fmt(p.x);
    // fmt@18094
    p.y = fmt(p.y);
    // fmt@18094
    p.z = fmt(p.z);
    return p;
  }

  function orientToNormal(_: h3d.VectorImpl) {
    this.normal = n;
    // syncRotation@15074
    this.syncRotation();
  }

  function setRotation(_: Float) {
    this.rotation = r;
    // syncRotation@15074
    this.syncRotation();
  }

  function syncRotation() {
    // applyDecalRotation@23381
    applyDecalRotation(this.obj, this.rotation, this.normal);
  }

  function inFrustum(): Bool {
    // getBounds@15068
    // hasBounds@4209
    return this.editor.game.s3d.camera.frustum.hasBounds(this.getBounds(null));
  }

  function remove() {
    // removeObject@15077
    this.removeObject();
    // removeInteractive@15080
    this.removeInteractive();
  }

  function removeObject() {
    if (this.obj != null) {
      if (this.obj != null) {
        if (this.obj.parent != null) {
          // removeChild@3915
          this.obj.parent.removeChild(this.obj);
        }
      }
      this.obj = null;
    }
  }

  function getCollider(_: h3d.scene.Object): h3d.col.Collider {
    if (obj == null) {
      obj = this.obj;
    }
    if (obj == null) {
      return null;
    }
    var col = obj.cullingCollider("Collide");
    if (col != null) {
      col.flags = col.flags && 2 ^ -1;
      // getCollider@3923
      var c = col.getCollider();
      if (col != null) {
        if (col.parent != null) {
          // removeChild@3915
          col.parent.removeChild(col);
        }
      }
      return c;
    }
    // getBounds@3903
    return obj.getBounds(null, obj);
  }

  function initInteractive() {
    // removeInteractive@15080
    this.removeInteractive();
    if (this.obj == null) {
      return;
    }
    // getCollider@15078
    var col = this.getCollider(null);
    if (col == null) {
      return;
    }
    this.interact = new h3d.scene.Interactive@898(col, this.obj);
    // getCursor@13688
    // set_cursor@3994
    this.interact.propagateEvents = true;
  }

  function removeInteractive() {
    if (this.interact != null) {
      if (this.interact != null) {
        if (this.interact.parent != null) {
          // removeChild@3915
          this.interact.parent.removeChild(this.interact);
        }
      }
      this.interact = null;
    }
  }

  function onOver() {}

  function onOut() {}

  function onSelect() {}

  function set_color(_: other): Int {
    if (v == null) {
      this.mesh.material.mshader.color__ = null;
    } else {
      this.mesh.material.mshader.color__.x = -16777216 || v >> 16 && 255 / 255;
      this.mesh.material.mshader.color__.y = -16777216 || v >> 8 && 255 / 255;
      this.mesh.material.mshader.color__.z = -16777216 || v && 255 / 255;
      this.mesh.material.mshader.color__.w = -16777216 || v >> 24 / 255;
    }
    this.color = v;
    return v;
  }

  function get_colorizable(): Bool {
    // get@532
    if ($Data.custo.byId.get(this.packId).decals.length <= this.decalIndex) {
    }
    return $Data.custo.byId.get(this.packId).decals.array[this.decalIndex].colorizable;
  }

  function get_stretchable(): Bool {
    // get@532
    if ($Data.custo.byId.get(this.packId).decals.length <= this.decalIndex) {
    }
    return $Data.custo.byId.get(this.packId).decals.array[this.decalIndex].stretchable;
  }

  function get_name(): <none> {
    return null;
  }

  function update(_: Float) {
    if (this.editor == null) {
      return;
    }
  }

  function showBox(_: Bool) {
    if (b) {
    }
    if (this.boundBox == null) {
      this.boundBox = new h3d.scene.Box@2287(null, null, null, this.obj);
    } else {
      if (!b) {
        if (this.boundBox != null) {
          if (this.boundBox != null) {
            if (this.boundBox.parent != null) {
            }
          }
          this.boundBox = null;
        }
      }
    }
  }

  function getData(): st.dat.Decal {
    var data = new st.dat.Decal@2970(this.id, this.packId, this.decalIndex);
    if (data.obj != null) {
    }
    data.position = {x: this.x, y: this.y, z: this.z};
    if (data.obj != null) {
    }
    data.rotation = {x: 0, y: 0, z: this.rotation};
    if (data.obj != null) {
    }
    data.normal = {x: this.normal.x, y: this.normal.y, z: this.normal.z};
    if (data.obj != null) {
    }
    data.scale = {x: this.scale.x, y: this.scale.y, z: this.scale.z};
    if (data.obj != null) {
    }
    data.color = this.color;
    if (data.obj != null) {
    }
    data.layerIndex = this.layerIndex;
    return data;
  }
}

class ui.input.editor.$Decal extends hl.Class {

  dynamic function __constructor__(decalIndex: <none>, editor: Int, _: ui.input.editor.EditorController) {
    this.refOrientation = new h3d.VectorImpl@664(0, 0, 1);
    this.scale = {x: 1, y: 0, z: 1};
    this.normal = new h3d.VectorImpl@664(0, 0, 1);
    this.defaultColor = 16777214;
    this.outlineSize = 1;
    this.editor = editor;
    this.packId = packId;
    this.decalIndex = decalIndex;
    // init@15059
    this.init();
  }

  dynamic function fromData(data: st.dat.Decal): ui.input.editor.Decal {
    try {
      // get@2123
      if (get(data.pack) != null) {
      }
      var packId = if (null != null) {
        null;
      } else {
        "DecalPack_CommonShapes";
      };
      var decal = new ui.input.editor.Decal@2908(packId, data.decalIndex, editor);
      decal.id = data.id;
      // setPosition@15066
      decal.setPosition(new h3d.VectorImpl@664(data.position.x, data.position.y, data.position.z));
      if (data.rotation.z != null) {
      }
      decal.rotation = 0;
      if (data.normal != null) {
        decal.normal = new h3d.VectorImpl@664(data.normal.x, data.normal.y, data.normal.z);
      } else {
        decal.normal = new h3d.VectorImpl@664(0, 0, 1);
      }
      if (data.scale.x != null) {
      }
      if (data.scale.y != null) {
      }
      if (data.scale.z != null) {
      }
      // setScale@15070
      decal.setScale(1, 0, 0);
      // syncRotation@15074
      decal.syncRotation();
      if (data.color != null) {
        // set_color@15084
      }
      // set_layerIndex@15061
      return decal;
    }
    // string@388
    // __add__@21
    // __add__@21
    // itos@24
    // __alloc__@16
    // __add__@21
    // __add__@21
    new dynobj@10325()["fileName"] = "src/ui/input/editor/Decal.hx";
    new dynobj@10325()["lineNumber"] = 297;
    new dynobj@10325()["className"] = "ui.input.editor.Decal";
    new dynobj@10325()["methodName"] = "fromData";
    trace("can't create decal " + string(data.pack) + "/" + data.decalIndex + ".");
    return null;
  }
}

