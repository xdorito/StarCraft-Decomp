// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.prim.$ColliderData extends hl.Class {

  dynamic function __constructor__(data: h3d.prim.HMDModel, _: hxd.fmt.hmd.Collider) {
    this.hmdModel = hmdModel;
    this.data = data;
  }

  dynamic function fromHmd(): h3d.prim.ColliderData {
    var header = hmdModel.lib.header;
    while (header.models.length > 0) {
      if (header.models.length <= 0) {
        var h = null;
      }
      h = header.models.array[0];
      0++;
      if (h.collider != null) {
        if (header.geometries.length <= h.geometry) {
        }
        // get_data@4685
        if (header.geometries.array[h.geometry] == hmdModel.get_data()) {
          if (header.colliders.length <= h.collider) {
          }
          return new h3d.prim.ColliderData@764(hmdModel, header.colliders.array[h.collider]);
        }
      }
    }
    return null;
  }
}

class h3d.prim.ColliderData {
  var hmdModel: h3d.prim.HMDModel;
  var data: hxd.fmt.hmd.Collider;

  static function __constructor__(hmdModel: h3d.prim.ColliderData, data: h3d.prim.HMDModel, _: hxd.fmt.hmd.Collider) {
    this.hmdModel = hmdModel;
    this.data = data;
  }

  static function fromHmd(hmdModel: h3d.prim.HMDModel): h3d.prim.ColliderData {
    var header = hmdModel.lib.header;
    while (header.models.length > 0) {
      if (header.models.length <= 0) {
        var h = null;
      }
      h = header.models.array[0];
      0++;
      if (h.collider != null) {
        if (header.geometries.length <= h.geometry) {
        }
        // get_data@4685
        if (header.geometries.array[h.geometry] == hmdModel.get_data()) {
          if (header.colliders.length <= h.collider) {
          }
          return new h3d.prim.ColliderData@764(hmdModel, header.colliders.array[h.collider]);
        }
      }
    }
    return null;
  }

  function getCollider(): h3d.col.Collider {
    // getColliderFromData@4706
    return this.getColliderFromData(this.data);
  }

  function getColliderFromData(_: hxd.fmt.hmd.Collider): h3d.col.Collider {
    switch (data.type) {
      case 0:
        // check@14
        data = if (hxd.fmt.hmd.$ConvexHullsCollider.check(data)) {
          data;
        } else {
          null;
        };
        // getBuffersFromConvexHulls@4708
        var buffers = this.getBuffersFromConvexHulls(data);
        var bounds = new h3d.col.Bounds@672();
        // alloc_array@333
        // <none>@334
        var hulls = <none>(alloc_array([missing expr], 0));
        // resize@83
        hulls.resize(buffers.length);
        while (buffers.length > 0) {
          if (buffers.length <= 0) {
            var buf = null;
          }
          buf = buffers.array[0];
          var i = 0;
          i++;
          var p = new h3d.col.PolygonBuffer@1923();
          // setData@12115
          setData(p, buf.vertexes, buf.indexes, 0, -1, true);
          if (hulls.length <= i) {
            // __expand@84
            hulls.__expand(i);
          }
          hulls.array[i] = p;
          // getBounds@12116
          bounds.xMin = p.getBounds().xMin;
          bounds.xMax = p.getBounds().xMax;
          bounds.yMin = p.getBounds().yMin;
          bounds.yMax = p.getBounds().yMax;
          bounds.zMin = p.getBounds().zMin;
          bounds.zMax = p.getBounds().zMax;
        }
        var convexHulls = new h3d.col.GroupCollider@15213(hulls);
        return new h3d.col.OptimizedCollider@15212(bounds, convexHulls);
        // check@14
        data = if (hxd.fmt.hmd.$MeshCollider.check(data)) {
          data;
        } else {
          null;
        };
        // getBufferFromMesh@4707
        buf = getBufferFromMesh(this, data.vertexCount, data.vertexPosition, data.indexCount, data.indexPosition);
        p = new h3d.col.PolygonBuffer@1923();
        // setData@12115
        setData(p, buf.vertexes, buf.indexes, null, null, null);
        return new h3d.col.OptimizedCollider@15212(bounds, p);
        // check@14
        data = if (hxd.fmt.hmd.$GroupCollider.check(data)) {
          data;
        } else {
          null;
        };
        // alloc_array@333
        // <none>@334
        var shapes = <none>(alloc_array([missing expr], 0));
        while (data.colliders.length > 0) {
          if (data.colliders.length <= 0) {
            var sub = null;
          }
          sub = data.colliders.array[0];
          0++;
          // getColliderFromData@4706
          var c = this.getColliderFromData(sub);
          // push@64
        }
        return new h3d.col.GroupCollider@15213(shapes);
        // check@14
        data = if (hxd.fmt.hmd.$SphereCollider.check(data)) {
          data;
        } else {
          null;
        };
        p = data.position;
        return new h3d.col.Sphere@953(p.x, p.y, p.z, data.radius);
        data = if (hxd.fmt.hmd.$SphereCollider.check(data)) {
          data;
        } else {
          null;
        };
        var mat = I();
        var size.x = data.halfExtent.x * 2;
        var size.y = data.halfExtent.y * 2;
        var size.z = data.halfExtent.z * 2;
        var box = new h3d.col.OrientedBounds@3464();
        return box;
        data = if (hxd.fmt.hmd.$SphereCollider.check(data)) {
          data;
        } else {
          null;
        };
        var point1 = new h3d.VectorImpl@664(data.position.x + data.halfExtent.x, data.position.y + data.halfExtent.y, data.position.z + data.halfExtent.z);
        var point2 = new h3d.VectorImpl@664(data.position.x - data.halfExtent.x, data.position.y - data.halfExtent.y, data.position.z - data.halfExtent.z);
        return new h3d.col.Capsule@5682(point1, point2, data.radius);
        data = if (hxd.fmt.hmd.$SphereCollider.check(data)) {
          data;
        } else {
          null;
        };
        point1 = new h3d.VectorImpl@664(data.position.x + data.halfExtent.x, data.position.y + data.halfExtent.y, data.position.z + data.halfExtent.z);
        point2 = new h3d.VectorImpl@664(data.position.x - data.halfExtent.x, data.position.y - data.halfExtent.y, data.position.z - data.halfExtent.z);
        return new h3d.col.Cylinder@7401(point1, point2, data.radius);
        return null;
    }
    return null;
  }

  function getBufferFromMesh(vertexPosition: Int, indexCount: Int, indexPosition: Int, _: Int): hxd.fmt.hmd.GeometryBuffer {
    vertexPosition = this.hmdModel.dataPosition + vertexPosition;
    indexPosition = this.hmdModel.dataPosition + indexPosition;
    var buf = new hxd.fmt.hmd.GeometryBuffer@16987();
    var is32 = if (vertexCount > 65536) {
      true;
    } else {
      false;
    };
    var vSize = vertexCount * 3 * 4;
    // alloc@350
    var vertexBytes = alloc(vSize);
    buf = new hxd.fmt.hmd.GeometryBuffer@16987();
    // alloc_bytes@14396
    // allocF32@56
    if (3 * vertexCount > 0) {
      if (allocF32(alloc_bytes(0), 0).length <= 3 * vertexCount - 1) {
        // __expand@230
        allocF32(alloc_bytes(0), 0).__expand(3 * vertexCount - 1);
      }
      allocF32(alloc_bytes(0), 0).bytes[3 * vertexCount - 1 << 2] = null;
    }
    buf.vertexes = allocF32(alloc_bytes(0), 0);
    while (3 * vertexCount > 0) {
      var i = 0;
      i++;
      // getFloat@358
      if (buf.vertexes.length <= i) {
        // __expand@230
        buf.vertexes.__expand(i);
      }
      buf.vertexes.bytes[i << 2] = vertexBytes.getFloat(i * 4);
    }
    if (is32) {
    }
    var iSize = indexCount * 2;
    // alloc@350
    var indexBytes = alloc(iSize);
    // alloc_bytes@14396
    // allocI32@53
    if (indexCount > 0) {
      if (allocI32(alloc_bytes(0), 0).length <= indexCount - 1) {
        // __expand@332
        allocI32(alloc_bytes(0), 0).__expand(indexCount - 1);
      }
      allocI32(alloc_bytes(0), 0).bytes[indexCount - 1 << 2] = null;
    }
    buf.indexes = allocI32(alloc_bytes(0), 0);
    var stride = if (is32) {
      4;
    } else {
      2;
    };
    if (is32) {
      while (indexCount > 0) {
        i = 0;
        i++;
        // getInt32@361
        if (buf.indexes.length <= i) {
          // __expand@332
          buf.indexes.__expand(i);
        }
        buf.indexes.bytes[i << 2] = indexBytes.getInt32(i * stride);
      }
    } else {
      while (reg27 > 0) {
        i = 0;
        i++;
        if (indexBytes.length <= i * stride + 1) {
        }
        if (buf.indexes.length <= i) {
          // __expand@332
          buf.indexes.__expand(i);
        }
        buf.indexes.bytes[i << 2] = reg33;
      }
    }
    return buf;
  }

  function getBuffersFromConvexHulls(_: hxd.fmt.hmd.ConvexHullsCollider): hl.types.ArrayObj {
    var vertexPosition = data.vertexPosition;
    var indexPosition = data.indexPosition;
    // alloc_array@333
    // <none>@334
    var buffers = <none>(alloc_array([missing expr], 0));
    while (data.vertexCounts.length > 0) {
      var i = 0;
      i++;
      if (data.vertexCounts.length <= i) {
        var vertexCount = 0;
      }
      vertexCount = data.vertexCounts.bytes[i << 2];
      if (data.indexCounts.length <= i) {
        var indexCount = 0;
      }
      indexCount = data.indexCounts.bytes[i << 2];
      // getBufferFromMesh@4707
      var buf = getBufferFromMesh(this, vertexCount, vertexPosition, indexCount, indexPosition);
      // push@64
      if (vertexCount > 65536) {
        var is32 = true;
      }
      is32 = false;
      vertexPosition = vertexPosition + vertexCount * 3 * 4;
      if (is32) {
      }
      indexPosition = indexPosition + indexCount * 2;
    }
    return buffers;
  }
}

