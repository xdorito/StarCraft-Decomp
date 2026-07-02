// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.prefab.l3d.$Socket extends hl.Class {

  dynamic function __constructor__(name: <none>, _: <none>) {
    this.type = type;
    this.name = name;
  }
}

class hrt.prefab.l3d.$MeshPart extends hl.Class {

  dynamic function __constructor__() {
    // alloc_array@333
    // <none>@334
    this.childParts = <none>(alloc_array([missing expr], 0));
    this.enable = false;
    this.socket = new hrt.prefab.l3d.Socket@27523(null, null);
    this.offset = new h3d.VectorImpl@664(0, 0, 0);
  }
}

class hrt.prefab.l3d.$MeshGeneratorRoot extends hl.Class {

  dynamic function __constructor__(_: h3d.scene.Object) {
    // __constructor__@3962
    __constructor__(this, parent);
  }
}

class hrt.prefab.l3d.$MeshGenerator extends hl.Class {
  var _: Bool;
  var serializablePropsFields: hl.types.ArrayObj;

  dynamic function __constructor__(contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.shadows = true;
    this.maxDepth = 1;
    // __constructor__@4886
    __constructor__(this, parent, contextShared);
  }

  dynamic function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.l3d.$MeshGenerator.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 18)[0] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "shadows", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 18)[1] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "x", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 18)[2] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "y", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 18)[3] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "z", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[4] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleX", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[5] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleY", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[6] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleZ", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[7] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationX", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[8] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationY", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[9] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationZ", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[10] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "visible", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 18)[11] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 18)[12] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 18)[13] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 18)[14] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 18)[15] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 18)[16] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 18)[17] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.prefab.l3d.$MeshGenerator.serializablePropsFields = <none>(alloc_array([missing expr], 18));
    }
    return hrt.prefab.l3d.$MeshGenerator.serializablePropsFields;
  }
}

class hrt.prefab.l3d.MeshPart {
  var socket: hrt.prefab.l3d.Socket;
  var meshPath: <none>;
  var offset: h3d.VectorImpl;
  var enable: Bool;
  var childParts: hl.types.ArrayObj;

  static function __constructor__(_: hrt.prefab.l3d.MeshPart) {
    // alloc_array@333
    // <none>@334
    this.childParts = <none>(alloc_array([missing expr], 0));
    this.enable = false;
    this.socket = new hrt.prefab.l3d.Socket@27523(null, null);
    this.offset = new h3d.VectorImpl@664(0, 0, 0);
  }

  function clone(): hrt.prefab.l3d.MeshPart {
    var clone = new hrt.prefab.l3d.MeshPart@27525();
    clone.socket.name = this.socket.name;
    clone.socket.type = this.socket.type;
    clone.offset = this.offset;
    clone.enable = this.enable;
    clone.meshPath = this.meshPath;
    // copy@78
    clone.childParts = this.childParts.copy();
    // reverse@65
    clone.childParts.reverse();
    return clone;
  }

  function loadFrom(_: hrt.prefab.l3d.MeshPart) {
    this.socket.name = mp.socket.name;
    this.socket.type = mp.socket.type;
    this.offset = mp.offset;
    this.meshPath = mp.meshPath;
    this.enable = mp.enable;
    // copy@78
    this.childParts = mp.childParts.copy();
  }

  function save(): Dynamic {
    var o = new dynobj@10325();
    // math_sqrt@15808
    if (math_sqrt(this.offset.x * this.offset.x + this.offset.y * this.offset.y + this.offset.z * this.offset.z) != 0) {
      o["offset"] = {x: this.offset.x, y: this.offset.y, z: this.offset.z};
    }
    o["socket"] = {name: this.socket.name, type: this.socket.type};
    o["meshPath"] = this.meshPath;
    o["enable"] = this.enable;
    if (this.childParts.length > 0) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      var sp = alloc(<none>(alloc_array([missing expr], 0)), true);
      while (this.childParts.length > 0) {
        if (this.childParts.length <= 0) {
          var mp = null;
        }
        mp = this.childParts.array[0];
        0++;
        if (mp.meshPath != null) {
          // save@33384
          // push@559
        }
      }
      o["childParts"] = sp;
    }
    return o;
  }

  function load(_: Dynamic) {
    if (o["enable"] == null) {
    }
    this.enable = o["enable"];
    if (o["socket"] != null) {
      this.socket.type = o["socket"]["type"];
      this.socket.name = o["socket"]["name"];
    }
    if (o["offset"] != null) {
      this.offset.x = o["offset"]["x"];
      this.offset.y = o["offset"]["y"];
      this.offset.z = o["offset"]["z"];
    }
    if (o["meshPath"] == "none") {
    }
    this.meshPath = o["meshPath"];
    var ps = o["childParts"];
    if (ps != null) {
      while (ps.get_length() > 0) {
        // get_length@552
        var p = ps.array(0);
        0++;
        var mp = new hrt.prefab.l3d.MeshPart@27525();
        // load@33385
        mp.load(p);
        // push@64
      }
    }
  }

  function isRoot(): Bool {
    if (this.socket.type == "Root") {
    }
    return false;
  }

  function getSocketFullName(): <none> {
    if (this.socket.name == null) {
    } else {
      // __add__@21
    }
    // __add__@21
    return this.socket.type + " " + this.socket.name;
  }
}

class hrt.prefab.l3d.MeshGeneratorRoot extends h3d.scene.Object {

  static function __constructor__(parent: hrt.prefab.l3d.MeshGeneratorRoot, _: h3d.scene.Object) {
    // __constructor__@3962
    __constructor__(this, parent);
  }

  function syncRec(_: h3d.scene.RenderContext) {
    if (this.flags && 1 != 0) {
      // syncRec@3932
      this.syncRec(ctx);
    }
  }
}

class hrt.prefab.l3d.MeshGenerator extends hrt.prefab.Object3D {
  var root: hrt.prefab.l3d.MeshPart;
  var maxDepth: Int;
  var shadows: Bool;
  static var _: Bool;
  static var serializablePropsFields: hl.types.ArrayObj;

  static function __constructor__(parent: hrt.prefab.l3d.MeshGenerator, contextShared: hrt.prefab.Prefab, _: hrt.prefab.ContextShared) {
    this.shadows = true;
    this.maxDepth = 1;
    // __constructor__@4886
    __constructor__(this, parent, contextShared);
  }

  static function getSerializablePropsStatic(): hl.types.ArrayObj {
    if (hrt.prefab.l3d.$MeshGenerator.serializablePropsFields == null) {
      // alloc_array@333
      alloc_array([missing expr], 18)[0] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "shadows", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 18)[1] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "x", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 18)[2] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "y", type: [unknown enum variant]};
      new dynobj@10325()["range_min"] = 0;
      new dynobj@10325()["range_max"] = 400;
      alloc_array([missing expr], 18)[3] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "z", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[4] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleX", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[5] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleY", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[6] = {defaultValue: 1, hasSetter: false, meta: new dynobj@10325(), name: "scaleZ", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[7] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationX", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[8] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationY", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[9] = {defaultValue: 0, hasSetter: false, meta: new dynobj@10325(), name: "rotationZ", type: [unknown enum variant]};
      alloc_array([missing expr], 18)[10] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "visible", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The name of the prefab in the tree view
	";
      alloc_array([missing expr], 18)[11] = {defaultValue: "", hasSetter: false, meta: new dynobj@10325(), name: "name", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		The associated source file (an image, a 3D model, etc.) if the prefab type needs it.
	";
      alloc_array([missing expr], 18)[12] = {defaultValue: null, hasSetter: true, meta: new dynobj@10325(), name: "source", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when calling make() or be ignored. Also apply to this prefab children.
	";
      alloc_array([missing expr], 18)[13] = {defaultValue: true, hasSetter: false, meta: new dynobj@10325(), name: "enabled", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in an other prefab or in game. Also apply to this prefab children.
	";
      alloc_array([missing expr], 18)[14] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "editorOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Tells if the prefab will create an instance when used in editor. Also apply to this prefab children.
	";
      alloc_array([missing expr], 18)[15] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "inGameOnly", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		Prevent the prefab from being selected in Hide. Also apply to this prefab children.
	";
      alloc_array([missing expr], 18)[16] = {defaultValue: false, hasSetter: false, meta: new dynobj@10325(), name: "locked", type: [unknown enum variant]};
      new dynobj@10325()["doc"] = "
		A storage for some extra properties
	";
      alloc_array([missing expr], 18)[17] = {defaultValue: null, hasSetter: false, meta: new dynobj@10325(), name: "props", type: [unknown enum variant]};
      // <none>@334
      hrt.prefab.l3d.$MeshGenerator.serializablePropsFields = <none>(alloc_array([missing expr], 18));
    }
    return hrt.prefab.l3d.$MeshGenerator.serializablePropsFields;
  }

  function save(): Dynamic {
    // save@4811
    var obj = this.save();
    // save@33384
    obj.root = this.root.save();
    return obj;
  }

  function load(_: Dynamic) {
    // load@4809
    this.load(obj);
    this.root = new hrt.prefab.l3d.MeshPart@27525();
    // load@33385
    this.root.load(obj["root"]);
  }

  function copy(_: hrt.prefab.Prefab) {
    // copy@4810
    this.copy(_tmp_obj);
    this.root = new hrt.prefab.l3d.MeshPart@27525();
    if (_tmp_obj["root"]) {
      // load@33385
      this.root.load(_tmp_obj["root"]);
    }
  }

  function makeInstance() {
    this.local3d = new h3d.scene.Object@653(this.shared.current3d);
    this.local3d.name = this.name;
    var rootObject = new hrt.prefab.l3d.MeshGeneratorRoot@27535(this.shared.current3d);
    rootObject.name = "rootObject";
    if (this.root == null) {
      this.root = new hrt.prefab.l3d.MeshPart@27525();
      this.root.socket.type = "Root";
    }
    // updateInstance@33396
    this.updateInstance(null);
  }

  function updateInstance(_: <none>) {
    // updateInstance@4864
    this.updateInstance(propName);
    // resetMesh@33399
    this.resetMesh();
    var rootObject = this.local3d.cullingCollider("rootObject");
    // createMeshPart@33398
    this.createMeshPart(this.root, rootObject);
  }

  function getSocket(s: h3d.scene.Object, _: hrt.prefab.l3d.Socket): h3d.scene.Object {
    while (obj.children.length > 0) {
      if (obj.children.length <= 0) {
        var c = null;
      }
      c = obj.children.array[0];
      0++;
      if (c.name == null) {
        continue;
      }
      // split@7
      var nameInfos = c.name.split("_");
      if (1 > nameInfos.length) {
        continue;
      }
      if (nameInfos.length <= 0) {
      }
      if (nameInfos.array[0] == "Socket") {
        if (2 > nameInfos.length) {
          continue;
        }
        if (nameInfos.length <= 1) {
        }
        if (nameInfos.array[1] == s.type) {
          if (s.name == null) {
            return c;
          }
          if (3 > nameInfos.length) {
            continue;
          }
          if (nameInfos.length <= 2) {
          }
          if (nameInfos.array[2] == s.name) {
            return c;
          }
        }
      }
    }
    return null;
  }

  function createMeshPart(parent: hrt.prefab.l3d.MeshPart, _: h3d.scene.Object) {
    // isRoot@33386
    if (!mp.isRoot()) {
      if (!mp.enable) {
        return;
      }
    }
    if (mp.meshPath == null) {
      return;
    }
    // loadModel@4828
    var obj = this.shared.loadModel(mp.meshPath, null);
    while (obj.children(null, null).length > 0) {
      if (obj.children(null, null).length <= 0) {
        var m = null;
      }
      m = obj.children(null, null).array[0];
      0++;
      // set_castShadows@4571
    }
    // isRoot@33386
    if (mp.isRoot()) {
      // addChild@3909
      parent.addChild(obj);
    } else {
      // getSocket@33397
      var socket = this.getSocket(parent, mp.socket);
      if (socket != null) {
        // addChild@3909
        socket.addChild(obj);
      }
    }
    if (obj.x != mp.offset.x) {
      if (true) {
        obj.flags = obj.flags || 1;
      } else {
        obj.flags = obj.flags && 1 ^ -1;
      }
      if (true) {
        if (obj.flags && 131072 != 0) {
          obj.flags = obj.flags || 262144;
        }
      }
    }
    obj.x = mp.offset.x;
    if (obj.y != mp.offset.y) {
      if (true) {
        obj.flags = obj.flags || 1;
      } else {
        obj.flags = obj.flags && 1 ^ -1;
      }
      if (true) {
        if (obj.flags && 131072 != 0) {
          obj.flags = obj.flags || 262144;
        }
      }
    }
    obj.y = mp.offset.y;
    if (obj.z != mp.offset.z) {
      if (true) {
        obj.flags = obj.flags || 1;
      } else {
        obj.flags = obj.flags && 1 ^ -1;
      }
      if (true) {
        if (obj.flags && 131072 != 0) {
          obj.flags = obj.flags || 262144;
        }
      }
    }
    obj.z = mp.offset.z;
    while (mp.childParts.length > 0) {
      if (mp.childParts.length <= 0) {
        var cmp = null;
      }
      cmp = mp.childParts.array[0];
      0++;
      // createMeshPart@33398
      this.createMeshPart(cmp, obj);
    }
  }

  function resetMesh() {
    // removeChildren@3916
    this.local3d.cullingCollider("rootObject").removeChildren();
  }

  function getSocketMatFromHMD(s: hxd.fmt.hmd.Library, _: hrt.prefab.l3d.Socket): h3d.MatrixImpl {
    if (hmd == null) {
      return null;
    }
    while (hmd.header.models.length > 0) {
      if (hmd.header.models.length <= 0) {
        var m = null;
      }
      m = hmd.header.models.array[0];
      0++;
      if (m.name == null) {
        continue;
      }
      // split@7
      var nameInfos = m.name.split("_");
      if (2 > nameInfos.length) {
        continue;
      }
      if (nameInfos.length <= 0) {
      }
      if (nameInfos.array[0] == "Socket") {
        if (nameInfos.length <= 1) {
        }
        if (nameInfos.array[1] == s.type) {
          if (s.name == null) {
          }
          if (3 <= nameInfos.length) {
          }
          if (3 <= nameInfos.length) {
            if (nameInfos.length <= 2) {
            }
            if (s.name == nameInfos.array[2]) {
              // toMatrix@4721
              return m.position.toMatrix(null);
            }
          }
        }
      }
    }
    return null;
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
    // __makeInternal@4861
    return this.__makeInternal(null);
  }

  function copyFromDynamic(_: Dynamic) {
    // copyFromDynamic@4878
    this.copyFromDynamic(obj);
    if (obj["shadows"] != null) {
    }
    this.shadows = true;
  }

  function copyFromOther(_: hrt.prefab.Prefab) {
    // copyFromOther@4879
    this.copyFromOther(obj);
    obj = obj;
    this.root = obj.root;
    this.shadows = obj.shadows;
  }

  function copyToDynamic(_: Dynamic): Dynamic {
    if (obj == null) {
      obj = new dynobj@10325();
    }
    // copyToDynamic@4880
    obj = this.copyToDynamic(obj);
    if (this.shadows != true) {
      obj["shadows"] = this.shadows;
    }
    return obj;
  }

  function postCloneInit() {
    // postCloneInit@4881
    this.postCloneInit();
    this.maxDepth = 1;
  }
}

