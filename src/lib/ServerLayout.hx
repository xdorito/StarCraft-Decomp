// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class lib.$ServerLayout extends hl.Class {

  dynamic function __constructor__(_: hl.types.ArrayObj) {
    this.systems = new haxe.ds.StringMap@137();
    this.sectors = new haxe.ds.StringMap@137();
    this.ids = new haxe.ds.StringMap@137();
    this.config = cfg;
    while (this.config.length > 0) {
      if (this.config.length <= 0) {
        var c = null;
      }
      c = this.config.array[0];
      0++;
      if (c.sectors != null) {
        while (c.sectors.length > 0) {
          if (c.sectors.length <= 0) {
            var s = null;
          }
          s = c.sectors.array[0];
          0++;
          // set@533
          this.sectors.set(s, c.sid);
        }
      }
      if (c.systems != null) {
        while (c.systems.length > 0) {
          if (c.systems.length <= 0) {
            s = null;
          }
          s = c.systems.array[0];
          0++;
          // set@533
          this.systems.set(s, c.sid);
        }
      }
      if (c.solo) {
        this.soloId = c.sid;
      }
    }
    // get@532
    this.defaultId = this.sectors.get("*");
  }
}

class lib.ServerLayout {
  var config: hl.types.ArrayObj;
  var ids: haxe.ds.StringMap;
  var sectors: haxe.ds.StringMap;
  var systems: haxe.ds.StringMap;
  var soloId: <none>;
  var defaultId: <none>;

  static function __constructor__(cfg: lib.ServerLayout, _: hl.types.ArrayObj) {
    this.systems = new haxe.ds.StringMap@137();
    this.sectors = new haxe.ds.StringMap@137();
    this.ids = new haxe.ds.StringMap@137();
    this.config = cfg;
    while (this.config.length > 0) {
      if (this.config.length <= 0) {
        var c = null;
      }
      c = this.config.array[0];
      0++;
      if (c.sectors != null) {
        while (c.sectors.length > 0) {
          if (c.sectors.length <= 0) {
            var s = null;
          }
          s = c.sectors.array[0];
          0++;
          // set@533
          this.sectors.set(s, c.sid);
        }
      }
      if (c.systems != null) {
        while (c.systems.length > 0) {
          if (c.systems.length <= 0) {
            s = null;
          }
          s = c.systems.array[0];
          0++;
          // set@533
          this.systems.set(s, c.sid);
        }
      }
      if (c.solo) {
        this.soloId = c.sid;
      }
    }
    // get@532
    this.defaultId = this.sectors.get("*");
  }

  function getSoloId(): <none> {
    return this.soloId;
  }

  function initServer(sid: st.Quadrant, _: <none>) {
    if (q.sectors == null) {
    }
    while (q.sectors.array.length > 0) {
      reg9++;
      if (q.sectors.array.length <= 0) {
        var sect = null;
      }
      sect = q.sectors.array.array[0];
      // get@1022
      if (get(sect.id) != null) {
      }
      // resolveServerId@12760
      if (this.resolveServerId(null, null) == sid) {
        var isManaged = true;
      }
      isManaged = false;
      if (sect.systems == null) {
      }
      while (sect.systems.array.length > 0) {
        reg10++;
        if (sect.systems.array.length <= 0) {
          var s = null;
        }
        s = sect.systems.array.array[0];
        var m = isManaged;
        if (s.inf.id != null) {
          // get@1022
          if (get(sect.id) != null) {
          }
          // resolveServerId@12760
          if (this.resolveServerId(s.inf.id, null) == sid) {
          }
          m = false;
        }
        // resetCurrentServer@5028
        s.resetCurrentServer(m);
      }
    }
  }

  function resolveServer(_: ent.System): <none> {
    // get@1022
    if (get(s.sector.id) != null) {
    }
    // resolveServerId@12760
    return this.resolveServerId(s.inf.id, null);
  }

  function resolveUserServer(_: other): <none> {
    if (inf.solo) {
      // getSoloId@12756
      var sid = this.getSoloId();
      if (sid != null) {
        return sid;
      }
    }
    // resolveServerId@12760
    return this.resolveServerId(inf.system, inf.sector);
  }

  function resolveServerId(sectorId: <none>, _: <none>): <none> {
    var id = null;
    if (systemId != null) {
      // get@532
      id = this.systems.get(systemId);
    }
    if (id == null) {
      // get@532
      id = this.sectors.get(sectorId);
    }
    if (id == null) {
      id = this.defaultId;
    }
    return id;
  }

  function getConfig(): hl.types.ArrayObj {
    return this.config;
  }
}

