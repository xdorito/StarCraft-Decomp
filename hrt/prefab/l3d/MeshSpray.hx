// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.l3d.$MeshSprayObject extends hl.Class {

  dynamic function __constructor__(parent: hrt.prefab.l3d.Spray, _: h3d.scene.Object) {
    this.batchesMap = new haxe.ds.IntMap@344();
    // alloc_array@333
    // <none>@334
    this.batches = <none>(alloc_array([missing expr], 0));
    // __constructor__@33406
    __constructor__(this, spray, parent);
  }
}

class hrt.prefab.l3d.MeshSpray extends hrt.prefab.l3d.Spray {
  var split: Int;
  var binaryStorage: Bool;
  var editChildren: Bool;
  var binaryMeshes: hl.types.ArrayObj;
  var clearBinaryMeshes: Bool;
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.l3d.$MeshSpray.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 21)[0] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "split", type: [unknown enum variant]};
      alloc_array([missing expr], 21)[1] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "binaryStorage", type: [unknown enum variant]};
      alloc_array([missing expr], 21)[2] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editChildren", type: [unknown enum variant]};
      alloc_array([missing expr], 21)[3] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "sources", type: PArray([unknown enum variant])};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 21)[4] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "x", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 21)[5] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "y", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 21)[6] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "z", type: [unknown enum variant]};
      alloc_array([missing expr], 21)[7] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleX", type: [unknown enum variant]};
      alloc_array([missing expr], 21)[8] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleY", type: [unknown enum variant]};
      alloc_array([missing expr], 21)[9] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleZ", type: [unknown enum variant]};
      alloc_array([missing expr], 21)[10] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationX", type: [unknown enum variant]};
      alloc_array([missing expr], 21)[11] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationY", type: [unknown enum variant]};
      alloc_array([missing expr], 21)[12] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationZ", type: [unknown enum variant]};
      alloc_array([missing expr], 21)[13] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "visible", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 21)[14] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 21)[15] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 21)[16] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 21)[17] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 21)[18] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 21)[19] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 21)[20] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.prefab.l3d.$MeshSpray.serializablePropsFields = <none>(alloc_array([missing expr], 21));
    }
    return hrt.prefab.l3d.$MeshSpray.serializablePropsFields;
  }

  static function __constructor__(parent: hrt.prefab.l3d.MeshSpray, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.clearBinaryMeshes = true;
    this.editChildren = false;
    this.binaryStorage = false;
    // __constructor__@33415
    __constructor__(this, parent, contextShared);
  }

  function load(_: Dynamic) {
    // load@4809
    this.load(obj);
    // hasField@15988
    if (hasField(obj, "meshes")) {
      // field@15987
      var oldSources = field(obj, "meshes");
      while (oldSources.length > 0) {
        if (oldSources.length <= 0) {
          var source = null;
        }
        source = oldSources.array[0];
        0++;
        // push@64
      }
    }
  }

  function copy(_: hrt.prefab.Prefab) {
    // copy@4810
    this.copy(other);
  }

  function loadBinary() {
    // alloc_array@333
    // <none>@334
    this.binaryMeshes = <none>(alloc_array([missing expr], 0));
    var bytes = new haxe.io.BytesInput@10629([missing expr].entry.name(), null, null);
    try {
      while (true) {
        // readByte@16665
        if (this.sources.length <= bytes.readByte() - 1) {
        }
        // readFloat@14343
        // readFloat@14343
        // readFloat@14343
        // readFloat@14343
        // readFloat@14343
        // readFloat@14343
        // readFloat@14343
        // push@64
        // readByte@16665
        if (bytes.readByte() != 10) {
          // thrown@23
          throw thrown("assert")
        }
      }
    }
    // caught@2493
    // isOfType@387
    if (!isOfType(caught(thrown("assert")).__exceptionMessage(), haxe.io.$Eof)) {
      throw thrown("assert")
    }
  }

  function convertDataFromBinary() {}

  function getSplitID(y: Float, _: Float): Int {
    // math_floor@619
    // math_floor@619
    return math_floor(x / this.split) * 39119 + math_floor(y / this.split) % 2147483647;
  }

  function makeObject(_: h3d.scene.Object): h3d.scene.Object {
    var mspray = new hrt.prefab.l3d.MeshSprayObject@27555(reg2, parent3d);
    var curID = 0;
    // get@2580
    var curMap = mspray.batchesMap.get(0);
    if (curMap == null) {
      curMap = new haxe.ds.StringMap@137();
      // set@2579
      mspray.batchesMap.set(0, curMap);
    }
    var tmp = new h3d.MatrixImpl@649();
    if (this._children != null) {
    }
    while (hrt.prefab.$Prefab.NULL_CHILDREN.length > 0) {
      if (hrt.prefab.$Prefab.NULL_CHILDREN.length <= 0) {
        var c = null;
      }
      c = hrt.prefab.$Prefab.NULL_CHILDREN.array[0];
      0++;
      if (c.enabled) {
      }
      if (c._children() != "model") {
        continue;
      }
      if (this.split > 0) {
        // to@4787
        var obj = c.to(hrt.prefab.$Object3D);
        // math_floor@619
        // math_floor@619
        if (math_floor(obj.x / this.split) * 39119 + math_floor(obj.y / this.split) % 2147483647 != curID) {
          curID = math_floor(obj.x / this.split) * 39119 + math_floor(obj.y / this.split) % 2147483647;
          // get@2580
          curMap = mspray.batchesMap.get(curID);
          if (curMap == null) {
            curMap = new haxe.ds.StringMap@137();
            // set@2579
            mspray.batchesMap.set(curID, curMap);
          }
        }
      }
      // get@532
      if (curMap.get(c.source) != null) {
        curMap.get(c.source).emitCountTip++;
        curMap.get(c.source).emitCountTip = curMap.get(c.source).emitCountTip;
      }
      // loadModel@4828
      // check@14
      if (h3d.scene.$Mesh.check(this.shared.loadModel(c.source, null))) {
      }
      if (null != null) {
        // toMesh@3922
        // __add__@21
        // __add__@21
        // __add__@21
        // __add__@21
        // itos@24
        // __alloc__@16
        // __add__@21
        new h3d.scene.MeshBatch@2302(this.shared.loadModel(c.source, null).toMesh().primitive, this.shared.loadModel(c.source, null).toMesh().material, mspray).name = "" + this.name + "_" + this.shared.loadModel(c.source, null).toMesh().name + "_" + curID;
        // set_cullingCollider@3855
        // check@14
        if (h3d.scene.$MultiMaterial.check(this.shared.loadModel(c.source, null).toMesh())) {
        }
        if (null != null) {
          new h3d.scene.MeshBatch@2302(this.shared.loadModel(c.source, null).toMesh().primitive, this.shared.loadModel(c.source, null).toMesh().material, mspray).materials = null.materials;
        }
        // isIdentity@4148
        if (this.shared.loadModel(c.source, null).toMesh().defaultTransform.isIdentity()) {
        }
        // set@533
        curMap.set(c.source, {batch: new h3d.scene.MeshBatch@2302(this.shared.loadModel(c.source, null).toMesh().primitive, this.shared.loadModel(c.source, null).toMesh().material, mspray), emitCountTip: 1, init: false, pivot: this.shared.loadModel(c.source, null).toMesh().defaultTransform});
        // push@64
      }
      // closure : <none>@33434
      // find@3897
      // isIdentity@4148
      if (!this.shared.loadModel(c.source, null).defaultTransform.isIdentity()) {
        // multiply@4170
        tmp.multiply(this.shared.loadModel(c.source, null).defaultTransform, this.shared.loadModel(c.source, null).find((o: h3d.scene.Object) -> {
          // check@14
          if (h3d.scene.$Mesh.check(o)) {
          }
          if (null != null) {
            return o;
          }
          return null;
        }).defaultTransform);
        this.shared.loadModel(c.source, null).find((o: h3d.scene.Object) -> {
          // check@14
          if (h3d.scene.$Mesh.check(o)) {
          }
          if (null != null) {
            return o;
          }
          return null;
        }).defaultTransform = tmp;
        if (true) {
          this.shared.loadModel(c.source, null).find((o: h3d.scene.Object) -> {
            // check@14
            if (h3d.scene.$Mesh.check(o)) {
            }
            if (null != null) {
              return o;
            }
            return null;
          }).flags = this.shared.loadModel(c.source, null).find((o: h3d.scene.Object) -> {
            // check@14
            if (h3d.scene.$Mesh.check(o)) {
            }
            if (null != null) {
              return o;
            }
            return null;
          }).flags || 1;
        }
        this.shared.loadModel(c.source, null).find((o: h3d.scene.Object) -> {
          // check@14
          if (h3d.scene.$Mesh.check(o)) {
          }
          if (null != null) {
            return o;
          }
          return null;
        }).flags = this.shared.loadModel(c.source, null).find((o: h3d.scene.Object) -> {
          // check@14
          if (h3d.scene.$Mesh.check(o)) {
          }
          if (null != null) {
            return o;
          }
          return null;
        }).flags && 1 ^ -1;
        if (true) {
          if (this.shared.loadModel(c.source, null).find((o: h3d.scene.Object) -> {
            // check@14
            if (h3d.scene.$Mesh.check(o)) {
            }
            if (null != null) {
              return o;
            }
            return null;
          }).flags && 131072 != 0) {
            this.shared.loadModel(c.source, null).find((o: h3d.scene.Object) -> {
              // check@14
              if (h3d.scene.$Mesh.check(o)) {
              }
              if (null != null) {
                return o;
              }
              return null;
            }).flags = this.shared.loadModel(c.source, null).find((o: h3d.scene.Object) -> {
              // check@14
              if (h3d.scene.$Mesh.check(o)) {
              }
              if (null != null) {
                return o;
              }
              return null;
            }).flags || 262144;
          }
        }
      }
      if (this.shared.loadModel(c.source, null).find((o: h3d.scene.Object) -> {
        // check@14
        if (h3d.scene.$Mesh.check(o)) {
        }
        if (null != null) {
          return o;
        }
        return null;
      }) != null) {
        // toMesh@3922
        // __add__@21
        // __add__@21
        // __add__@21
        // __add__@21
        // itos@24
        // __alloc__@16
        // __add__@21
        new h3d.scene.MeshBatch@2302(this.shared.loadModel(c.source, null).find((o: h3d.scene.Object) -> {
          // check@14
          if (h3d.scene.$Mesh.check(o)) {
          }
          if (null != null) {
            return o;
          }
          return null;
        }).toMesh().primitive, this.shared.loadModel(c.source, null).find((o: h3d.scene.Object) -> {
          // check@14
          if (h3d.scene.$Mesh.check(o)) {
          }
          if (null != null) {
            return o;
          }
          return null;
        }).toMesh().material, mspray).name = "" + this.name + "_" + this.shared.loadModel(c.source, null).find((o: h3d.scene.Object) -> {
          // check@14
          if (h3d.scene.$Mesh.check(o)) {
          }
          if (null != null) {
            return o;
          }
          return null;
        }).toMesh().name + "_" + reg16;
        // set_cullingCollider@3855
        // check@14
        if (h3d.scene.$MultiMaterial.check(this.shared.loadModel(c.source, null).find((o: h3d.scene.Object) -> {
          // check@14
          if (h3d.scene.$Mesh.check(o)) {
          }
          if (null != null) {
            return o;
          }
          return null;
        }).toMesh())) {
        }
        if (null != null) {
          new h3d.scene.MeshBatch@2302(this.shared.loadModel(c.source, null).find((o: h3d.scene.Object) -> {
            // check@14
            if (h3d.scene.$Mesh.check(o)) {
            }
            if (null != null) {
              return o;
            }
            return null;
          }).toMesh().primitive, this.shared.loadModel(c.source, null).find((o: h3d.scene.Object) -> {
            // check@14
            if (h3d.scene.$Mesh.check(o)) {
            }
            if (null != null) {
              return o;
            }
            return null;
          }).toMesh().material, mspray).materials = null.materials;
        }
        // isIdentity@4148
        if (this.shared.loadModel(c.source, null).find((o: h3d.scene.Object) -> {
          // check@14
          if (h3d.scene.$Mesh.check(o)) {
          }
          if (null != null) {
            return o;
          }
          return null;
        }).toMesh().defaultTransform.isIdentity()) {
        }
        // set@533
        curMap.set(c.source, {batch: new h3d.scene.MeshBatch@2302(this.shared.loadModel(c.source, null).find((o: h3d.scene.Object) -> {
          // check@14
          if (h3d.scene.$Mesh.check(o)) {
          }
          if (null != null) {
            return o;
          }
          return null;
        }).toMesh().primitive, this.shared.loadModel(c.source, null).find((o: h3d.scene.Object) -> {
          // check@14
          if (h3d.scene.$Mesh.check(o)) {
          }
          if (null != null) {
            return o;
          }
          return null;
        }).toMesh().material, mspray), emitCountTip: 1, init: false, pivot: this.shared.loadModel(c.source, null).find((o: h3d.scene.Object) -> {
          // check@14
          if (h3d.scene.$Mesh.check(o)) {
          }
          if (null != null) {
            return o;
          }
          return null;
        }).toMesh().defaultTransform});
        // push@64
      }
    }
    if (this.binaryMeshes != null) {
      while (this.binaryMeshes.length > 0) {
        if (this.binaryMeshes.length <= 0) {
          c = null;
        }
        c = this.binaryMeshes.array[0];
        0++;
        if (this.split > 0) {
          // math_floor@619
          // math_floor@619
          if (math_floor(c.x / this.split) * 39119 + math_floor(c.y / this.split) % 2147483647 != reg16) {
            curID = math_floor(c.x / this.split) * 39119 + math_floor(c.y / this.split) % 2147483647;
            // get@2580
            curMap = mspray.batchesMap.get(curID);
            if (curMap == null) {
              curMap = new haxe.ds.StringMap@137();
              // set@2579
              mspray.batchesMap.set(curID, curMap);
            }
          }
        }
        // get@532
        if (curMap.get(c.path) != null) {
          curMap.get(c.path).emitCountTip++;
          curMap.get(c.path).emitCountTip = curMap.get(c.path).emitCountTip;
        }
        // loadModel@4828
        // check@14
        if (h3d.scene.$Mesh.check(this.shared.loadModel(c.path, null))) {
        }
        if (null != null) {
          // toMesh@3922
          // __add__@21
          // __add__@21
          // __add__@21
          // __add__@21
          // itos@24
          // __alloc__@16
          // __add__@21
          new h3d.scene.MeshBatch@2302(this.shared.loadModel(c.path, null).toMesh().primitive, this.shared.loadModel(c.path, null).toMesh().material, mspray).name = "" + this.name + "_" + this.shared.loadModel(c.path, null).toMesh().name + "_" + curID;
          // set_cullingCollider@3855
          // check@14
          if (h3d.scene.$MultiMaterial.check(this.shared.loadModel(c.path, null).toMesh())) {
          }
          if (null != null) {
            new h3d.scene.MeshBatch@2302(this.shared.loadModel(c.path, null).toMesh().primitive, this.shared.loadModel(c.path, null).toMesh().material, mspray).materials = null.materials;
          }
          // isIdentity@4148
          if (this.shared.loadModel(c.path, null).toMesh().defaultTransform.isIdentity()) {
          }
          // set@533
          curMap.set(c.path, {batch: new h3d.scene.MeshBatch@2302(this.shared.loadModel(c.path, null).toMesh().primitive, this.shared.loadModel(c.path, null).toMesh().material, mspray), emitCountTip: 1, init: false, pivot: this.shared.loadModel(c.path, null).toMesh().defaultTransform});
          // push@64
        }
        // closure : <none>@33435
        // find@3897
        // isIdentity@4148
        if (!this.shared.loadModel(c.path, null).defaultTransform.isIdentity()) {
          // multiply@4170
          tmp.multiply(this.shared.loadModel(c.path, null).defaultTransform, this.shared.loadModel(c.path, null).find((o: h3d.scene.Object) -> {
            // check@14
            if (h3d.scene.$Mesh.check(o)) {
            }
            if (null != null) {
              return o;
            }
            return null;
          }).defaultTransform);
          this.shared.loadModel(c.path, null).find((o: h3d.scene.Object) -> {
            // check@14
            if (h3d.scene.$Mesh.check(o)) {
            }
            if (null != null) {
              return o;
            }
            return null;
          }).defaultTransform = tmp;
          if (true) {
            this.shared.loadModel(c.path, null).find((o: h3d.scene.Object) -> {
              // check@14
              if (h3d.scene.$Mesh.check(o)) {
              }
              if (null != null) {
                return o;
              }
              return null;
            }).flags = this.shared.loadModel(c.path, null).find((o: h3d.scene.Object) -> {
              // check@14
              if (h3d.scene.$Mesh.check(o)) {
              }
              if (null != null) {
                return o;
              }
              return null;
            }).flags || 1;
          }
          this.shared.loadModel(c.path, null).find((o: h3d.scene.Object) -> {
            // check@14
            if (h3d.scene.$Mesh.check(o)) {
            }
            if (null != null) {
              return o;
            }
            return null;
          }).flags = this.shared.loadModel(c.path, null).find((o: h3d.scene.Object) -> {
            // check@14
            if (h3d.scene.$Mesh.check(o)) {
            }
            if (null != null) {
              return o;
            }
            return null;
          }).flags && 1 ^ -1;
          if (true) {
            if (this.shared.loadModel(c.path, null).find((o: h3d.scene.Object) -> {
              // check@14
              if (h3d.scene.$Mesh.check(o)) {
              }
              if (null != null) {
                return o;
              }
              return null;
            }).flags && 131072 != 0) {
              this.shared.loadModel(c.path, null).find((o: h3d.scene.Object) -> {
                // check@14
                if (h3d.scene.$Mesh.check(o)) {
                }
                if (null != null) {
                  return o;
                }
                return null;
              }).flags = this.shared.loadModel(c.path, null).find((o: h3d.scene.Object) -> {
                // check@14
                if (h3d.scene.$Mesh.check(o)) {
                }
                if (null != null) {
                  return o;
                }
                return null;
              }).flags || 262144;
            }
          }
        }
        if (this.shared.loadModel(c.path, null).find((o: h3d.scene.Object) -> {
          // check@14
          if (h3d.scene.$Mesh.check(o)) {
          }
          if (null != null) {
            return o;
          }
          return null;
        }) != null) {
          // toMesh@3922
          // __add__@21
          // __add__@21
          // __add__@21
          // __add__@21
          // itos@24
          // __alloc__@16
          // __add__@21
          new h3d.scene.MeshBatch@2302(this.shared.loadModel(c.path, null).find((o: h3d.scene.Object) -> {
            // check@14
            if (h3d.scene.$Mesh.check(o)) {
            }
            if (null != null) {
              return o;
            }
            return null;
          }).toMesh().primitive, this.shared.loadModel(c.path, null).find((o: h3d.scene.Object) -> {
            // check@14
            if (h3d.scene.$Mesh.check(o)) {
            }
            if (null != null) {
              return o;
            }
            return null;
          }).toMesh().material, mspray).name = "" + this.name + "_" + this.shared.loadModel(c.path, null).find((o: h3d.scene.Object) -> {
            // check@14
            if (h3d.scene.$Mesh.check(o)) {
            }
            if (null != null) {
              return o;
            }
            return null;
          }).toMesh().name + "_" + reg16;
          // set_cullingCollider@3855
          // check@14
          if (h3d.scene.$MultiMaterial.check(this.shared.loadModel(c.path, null).find((o: h3d.scene.Object) -> {
            // check@14
            if (h3d.scene.$Mesh.check(o)) {
            }
            if (null != null) {
              return o;
            }
            return null;
          }).toMesh())) {
          }
          if (null != null) {
            new h3d.scene.MeshBatch@2302(this.shared.loadModel(c.path, null).find((o: h3d.scene.Object) -> {
              // check@14
              if (h3d.scene.$Mesh.check(o)) {
              }
              if (null != null) {
                return o;
              }
              return null;
            }).toMesh().primitive, this.shared.loadModel(c.path, null).find((o: h3d.scene.Object) -> {
              // check@14
              if (h3d.scene.$Mesh.check(o)) {
              }
              if (null != null) {
                return o;
              }
              return null;
            }).toMesh().material, mspray).materials = null.materials;
          }
          // isIdentity@4148
          if (this.shared.loadModel(c.path, null).find((o: h3d.scene.Object) -> {
            // check@14
            if (h3d.scene.$Mesh.check(o)) {
            }
            if (null != null) {
              return o;
            }
            return null;
          }).toMesh().defaultTransform.isIdentity()) {
          }
          // set@533
          curMap.set(c.path, {batch: new h3d.scene.MeshBatch@2302(this.shared.loadModel(c.path, null).find((o: h3d.scene.Object) -> {
            // check@14
            if (h3d.scene.$Mesh.check(o)) {
            }
            if (null != null) {
              return o;
            }
            return null;
          }).toMesh().primitive, this.shared.loadModel(c.path, null).find((o: h3d.scene.Object) -> {
            // check@14
            if (h3d.scene.$Mesh.check(o)) {
            }
            if (null != null) {
              return o;
            }
            return null;
          }).toMesh().material, mspray), emitCountTip: 1, init: false, pivot: this.shared.loadModel(c.path, null).find((o: h3d.scene.Object) -> {
            // check@14
            if (h3d.scene.$Mesh.check(o)) {
            }
            if (null != null) {
              return o;
            }
            return null;
          }).toMesh().defaultTransform});
          // push@64
        }
      }
    }
    return mspray;
  }

  function __makeInternal(_: hrt.prefab.ContextShared): hrt.prefab.Prefab {
    if (this.binaryStorage) {
      // loadBinary@33423
      this.loadBinary();
    }
    // __makeInternal@4861
    // check@14
    var mspray = if (hrt.prefab.l3d.$MeshSprayObject.check(this.local3d)) {
      this.local3d;
    } else {
      null;
    };
    // getAbsPos@3919
    var pos = mspray.getAbsPos();
    var tmp = new h3d.MatrixImpl@649();
    var curID = 0;
    // get@2580
    var curMap = mspray.batchesMap.get(0);
    // closure : <none>@33436
    var emitInstance = tmp.<none>;
    if (this._children != null) {
    }
    while (hrt.prefab.$Prefab.NULL_CHILDREN.length > 0) {
      if (hrt.prefab.$Prefab.NULL_CHILDREN.length <= 0) {
        var c = null;
      }
      c = hrt.prefab.$Prefab.NULL_CHILDREN.array[0];
      0++;
      if (c.enabled) {
      }
      if (c._children() != "model") {
        continue;
      }
      if (this.split > 0) {
        // to@4787
        var obj = c.to(hrt.prefab.$Object3D);
        // math_floor@619
        // math_floor@619
        var sid = math_floor(obj.x / this.split) * 39119 + math_floor(obj.y / this.split) % 2147483647;
        if (sid != curID) {
          // get@2580
          curMap = mspray.batchesMap.get(sid);
          curID = sid;
        }
      }
      // get@532
      var inf = curMap.get(c.source);
      // to@4787
      // getTransform@4867
      // multiply3x4@4168
      tmp.multiply3x4(c.to(hrt.prefab.$Object3D).getTransform(null), pos);
      if (inf.pivot != null) {
        // multiply3x4@4168
        tmp.multiply3x4(inf.pivot, tmp);
      }
      emitInstance(inf);
    }
    if (this.binaryMeshes != null) {
      var degToRad = $Math.PI / 180;
      while (this.binaryMeshes.length > 0) {
        if (this.binaryMeshes.length <= 0) {
          c = null;
        }
        c = this.binaryMeshes.array[0];
        0++;
        if (this.split > 0) {
          // math_floor@619
          // math_floor@619
          sid = math_floor(c.x / this.split) * 39119 + math_floor(c.y / this.split) % 2147483647;
          if (sid != curID) {
            // get@2580
            curMap = mspray.batchesMap.get(sid);
            curID = sid;
          }
        }
        // get@532
        inf = curMap.get(c.path);
        // initRotation@4156
        tmp.initRotation(c.rotX * degToRad, c.rotY * degToRad, c.rotZ * degToRad);
        // prependScale@4167
        tmp.prependScale(c.scale, c.scale, c.scale);
        tmp._41 = c.x;
        tmp._42 = c.y;
        tmp._43 = c.z;
        // multiply3x4@4168
        tmp.multiply3x4(tmp, pos);
        if (inf.pivot != null) {
          // multiply3x4@4168
          tmp.multiply3x4(inf.pivot, tmp);
        }
        emitInstance(inf);
      }
    }
    while (mspray.batches.length > 0) {
      if (mspray.batches.length <= 0) {
        var b = null;
      }
      b = mspray.batches.array[0];
      0++;
      b.worldPosition = null;
    }
    if (this.clearBinaryMeshes) {
      this.binaryMeshes = null;
    }
    return this;
  }

  function makeChild(_: hrt.prefab.Prefab) {
    if (p._children() == "model") {
      return;
    }
    // makeChild@4770
    this.makeChild(p);
  }

  function make(_: hrt.prefab.ContextShared): hrt.prefab.Prefab {
    if (this.shared == sh) {
      sh = null;
    }
    if (sh == null) {
    }
    if (!this.shared.isInstance) {
      // makeClone@4768
      return this.makeClone(sh);
    }
    // shouldBeInstanciated@4808
    if (!this.shouldBeInstanciated()) {
      return this;
    }
    if (this.shared.root3d == null) {
      this.shared.current3d = new h3d.scene.Object@653(null);
      this.shared.root3d = new h3d.scene.Object@653(null);
    }
    // __makeInternal@33427
    return this.__makeInternal(null);
  }

  function copyFromDynamic(_: Dynamic) {
    // copyFromDynamic@33410
    this.copyFromDynamic(obj);
    if (obj["split"] != null) {
    }
    this.split = 0;
    if (obj["binaryStorage"] != null) {
    }
    if (obj["binaryStorage"]) {
    }
    this.binaryStorage = false;
    if (obj["editChildren"] != null) {
    }
    if (obj["editChildren"]) {
    }
    this.editChildren = false;
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@33411
    this.copyFromOther(obj);
    obj = obj;
    this.split = obj.split;
    this.binaryStorage = obj.binaryStorage;
    this.editChildren = obj.editChildren;
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@33412
    obj = this.copyToDynamic(obj);
    if (this.split != 0) {
      obj["split"] = this.split;
    }
    if (this.binaryStorage != false) {
      obj["binaryStorage"] = this.binaryStorage;
    }
    if (this.editChildren != false) {
      obj["editChildren"] = this.editChildren;
    }
    return obj;
  }

  function postCloneInit() {
    // postCloneInit@33413
    this.postCloneInit();
    this.clearBinaryMeshes = true;
  }
}

static function <none>(o: h3d.scene.Object): h3d.scene.Object {
  // check@14
  if (h3d.scene.$Mesh.check(o)) {
  }
  if (null != null) {
    return o;
  }
  return null;
}

static function <none>(o: h3d.scene.Object): h3d.scene.Object {
  // check@14
  if (h3d.scene.$Mesh.check(o)) {
  }
  if (null != null) {
    return o;
  }
  return null;
}

static function <none>(batchData: h3d.MatrixImpl, _: other) {
  var batch = reg1.batch;
  if (!reg1.init) {
    reg1.init = true;
    var emitCountTip = reg1.emitCountTip;
    emitCountTip = if (10 > emitCountTip) {
      10;
    } else {
      var STEP_TIP = 25;
      // math_floor@619
      math_floor(emitCountTip / STEP_TIP) + 1 * STEP_TIP;
    };
    batch.worldPosition = batchData;
  }
  // emitInstance@6329
  batch.emitInstance();
}

