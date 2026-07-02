// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxd.res.$Any extends hl.Class {

  dynamic function fromBytes(bytes: haxe.io.Bytes): hxd.res.Any {
    var fs = new hxd.res._Any.SingleFileSystem@12817(path, bytes);
    if (fs == null) {
    } else {
      if (fs. == null) {
      }
    }
    // load@11797
    return new hxd.res.Loader@1867(fs).load(path);
  }

  dynamic function __constructor__(entry: hxd.res.Loader, _: hxd.fs.FileEntry) {
    // __constructor__@4618
    __constructor__(this, entry);
    this.loader = loader;
  }
}

class hxd.res.Any extends hxd.res.Resource {
  var loader: hxd.res.Loader;

  static function fromBytes(path: <none>, bytes: haxe.io.Bytes): hxd.res.Any {
    var fs = new hxd.res._Any.SingleFileSystem@12817(path, bytes);
    if (fs == null) {
    } else {
      if (fs. == null) {
      }
    }
    // load@11797
    return new hxd.res.Loader@1867(fs).load(path);
  }

  static function __constructor__(loader: hxd.res.Any, entry: hxd.res.Loader, _: hxd.fs.FileEntry) {
    // __constructor__@4618
    __constructor__(this, entry);
    this.loader = loader;
  }

  function toModel(): hxd.res.Model {
    // loadCache@11798
    return this.loader.loadCache(this.entry.<field10>(), hxd.res.$Model);
  }

  function toTexture(): h3d.mat.Texture {
    // toImage@11788
    // toTexture@7802
    return this.toImage().toTexture();
  }

  function toTile(): h2d.Tile {
    // toImage@11788
    // toTile@7803
    return this.toImage().toTile();
  }

  function toText(): <none> {
    // getText@3419
    return this.entry.getText();
  }

  function toImage(): hxd.res.Image {
    // loadCache@11798
    return this.loader.loadCache(this.entry.<field10>(), hxd.res.$Image);
  }

  function toSound(): hxd.res.Sound {
    // loadCache@11798
    return this.loader.loadCache(this.entry.<field10>(), hxd.res.$Sound);
  }

  function toPrefab(): hrt.prefab.Resource {
    // loadCache@11798
    return this.loader.loadCache(this.entry.<field10>(), hrt.prefab.$Resource);
  }

  function toAnimGraph(): hrt.animgraph.Resource {
    // loadCache@11798
    return this.loader.loadCache(this.entry.<field10>(), hrt.animgraph.$Resource);
  }

  function to(_: hl.Class): hxd.res.Resource {
    // loadCache@11798
    return this.loader.loadCache(this.entry.<field10>(), c);
  }

  function iterator(): hxd.impl.ArrayIterator_hxd_res_Any {
    // alloc_array@333
    // <none>@334
    while (this.entry.<field7>().l > this.entry.<field7>().i) {
      reg9++;
      this.entry.<field7>().i = reg9;
      if (this.entry.<field7>().a.length <= this.entry.<field7>().i) {
        var f = null;
      }
      f = this.entry.<field7>().a.array[this.entry.<field7>().i];
      // push@64
    }
    return new hxd.impl.ArrayIterator_hxd_res_Any@12831(<none>(alloc_array([missing expr], 0)));
  }
}

class hxd.res._Any.$SingleFileSystem extends hl.Class {

  dynamic function __constructor__(bytes: <none>, _: haxe.io.Bytes) {
    // __constructor__@20303
    __constructor__(this);
    this.path = path;
    this.bytes = bytes;
  }
}

class hxd.res._Any.SingleFileSystem extends hxd.fs.BytesFileSystem {
  var path: <none>;
  var bytes: haxe.io.Bytes;

  static function __constructor__(path: hxd.res._Any.SingleFileSystem, bytes: <none>, _: haxe.io.Bytes) {
    // __constructor__@20303
    __constructor__(this);
    this.path = path;
    this.bytes = bytes;
  }

  function getBytes(_: <none>): haxe.io.Bytes {
    if (p == this.path) {
      return this.bytes;
    }
    return null;
  }
}

