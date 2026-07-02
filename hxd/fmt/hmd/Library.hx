// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

// <failed to decompile class hxd.fmt.hmd.Library>

class hxd.fmt.hmd.$Library extends hl.Class {
  var defaultModelConfigs: haxe.ds.StringMap;
  var materialContainer: h3d.scene.Mesh;

  dynamic function setupMaterialLibrary(mat: h3d.mat.Material, lib: hrt.prefab.Resource, name: <none>): Bool {
    var m = lib.reloadedVersion().<field11>(hrt.prefab.$Material, name, null);
    if (m == null) {
      return false;
    }
    if (hxd.fmt.hmd.$Library.materialContainer == null) {
      hxd.fmt.hmd.$Library.materialContainer = new h3d.scene.Mesh@794(null, mat, null);
    }
    var shared = new hxd.fmt.hmd._Library.ContextShared@16974(loadTexture, hxd.fmt.hmd.$Library.materialContainer);
    hxd.fmt.hmd.$Library.materialContainer.material = mat;
    hxd.fmt.hmd.$Library.materialContainer.material = null;
    while (hxd.fmt.hmd.$Library.materialContainer.children.length > 0) {
      if (hxd.fmt.hmd.$Library.materialContainer.children.length <= hxd.fmt.hmd.$Library.materialContainer.children.length - 1) {
      }
      if (hxd.fmt.hmd.$Library.materialContainer.children.array[hxd.fmt.hmd.$Library.materialContainer.children.length - 1] != null) {
        if (hxd.fmt.hmd.$Library.materialContainer.children.array[hxd.fmt.hmd.$Library.materialContainer.children.length - 1].parent != null) {
          // removeChild@3915
          hxd.fmt.hmd.$Library.materialContainer.children.array[hxd.fmt.hmd.$Library.materialContainer.children.length - 1].parent.removeChild(hxd.fmt.hmd.$Library.materialContainer.children.array[hxd.fmt.hmd.$Library.materialContainer.children.length - 1]);
        }
      }
    }
    return true;
  }

  dynamic function __constructor__(header: hxd.res.Resource, _: hxd.fmt.hmd.Data) {
    this.resource = res;
    this.header = header;
    // alloc_array@333
    // <none>@334
    this.cachedPrimitives = <none>(alloc_array([missing expr], 0));
    this.cachedAnimations = new haxe.ds.StringMap@137();
    this.cachedSkin = new haxe.ds.StringMap@137();
  }
}

class hxd.fmt.hmd._Library.$ContextShared extends hl.Class {

  dynamic function __constructor__(root3d: Function, _: h3d.scene.Object) {
    // __constructor__@4840
    __constructor__(this, null, null, root3d, null);
    this.customLoadTexture = loadTexture;
  }
}

class hxd.fmt.hmd.$GeometryBuffer extends hl.Class {

  dynamic function __constructor__() {}
}

class hxd.fmt.hmd._Library.$FormatMap extends hl.Class {

  dynamic function __constructor__(offset: Int, def: Int, prec: h3d.Vector4Impl, _: Int) {
    this.size = size;
    this.offset = offset;
    this.precision = prec;
    this.def = def;
  }
}

class hxd.fmt.hmd._Library.ContextShared extends hrt.prefab.ContextShared {
  var customLoadTexture: Function;

  static function __constructor__(loadTexture: hxd.fmt.hmd._Library.ContextShared, root3d: Function, _: h3d.scene.Object) {
    // __constructor__@4840
    __constructor__(this, null, null, root3d, null);
    this.customLoadTexture = loadTexture;
  }

  function loadTexture(async: <none>, _: other): h3d.mat.Texture {
    async = if (async == null) {
      false;
    } else {
      async;
    };
    return this.customLoadTexture(path);
  }
}

static function <none>(_: <none>): h3d.mat.Texture {
  // fromColor@2883
  return fromColor(16711935, null);
}

