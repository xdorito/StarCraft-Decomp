// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class shiro.db.$ObjectDBLate extends hl.Class {

  dynamic function __constructor__(_: shiro.db.Database) {
    if (this.onCommit == null) {
      // closure : onCommit@13011
      this.onCommit = this.onCommit;
    }
    // alloc_array@333
    // <none>@334
    this.toInsert = <none>(alloc_array([missing expr], 0));
    // __constructor__@13003
    __constructor__(this, db);
  }
}

class shiro.db.ObjectDBLate extends shiro.db.ObjectDB {
  var toInsert: hl.types.ArrayObj;

  dynamic function onCommit(_: hl.types.ArrayObj) {}

  static function __constructor__(db: shiro.db.ObjectDBLate, _: shiro.db.Database) {
    if (this.onCommit == null) {
      // closure : onCommit@13011
      this.onCommit = this.onCommit;
    }
    // alloc_array@333
    // <none>@334
    this.toInsert = <none>(alloc_array([missing expr], 0));
    // __constructor__@13003
    __constructor__(this, db);
  }

  function delayInsert(_: shiro.db.State) {
    if (!s.<field22>()) {
      if (s.databaseFlags && 4 == 0) {
        // string@388
        // __add__@21
        // __add__@21
        // thrown@23
        throw thrown("Can't insert " + string(s) + " which is not owned by current server")
      }
    }
    // push@64
    s.databaseFlags = s.databaseFlags || 128;
    if (s.databaseFlags && 256 != 0) {
      // remove@74
    } else {
      s.databaseFlags = s.databaseFlags || 256;
    }
  }

  function search(key: hl.Class, onResult: haxe.io.Bytes, skipAutoFlush: Function, _: other) {
    skipAutoFlush = if (skipAutoFlush == null) {
      false;
    } else {
      skipAutoFlush;
    };
    while (this.toInsert.length > 0) {
      if (this.toInsert.length <= 0) {
        var s = null;
      }
      s = this.toInsert.array[0];
      0++;
      var dkey = s.databaseKey;
      if (dkey != null) {
        // isOfType@387
        if (isOfType(s, cl)) {
          // compare@356
          if (dkey.compare(key) == 0) {
            onResult(s);
            return;
          }
        }
      }
    }
    // search@12968
    search(this, cl, key, onResult, skipAutoFlush);
  }

  function delete(_: shiro.db.State) {
    // delete@12992
    this.delete(s);
    if (s.databaseFlags && 128 != 0) {
      s.databaseFlags = s.databaseFlags && -129;
      // remove@74
    }
  }

  function getChildren(_: shiro.db.State): hl.types.ArrayObj {
    // getChildren@12994
    var children = this.getChildren(s);
    while (this.toInsert.length > 0) {
      if (this.toInsert.length <= 0) {
        var s2 = null;
      }
      s2 = this.toInsert.array[0];
      0++;
      if (s2.parentState == s) {
        // push@64
      }
    }
    return children;
  }

  function update(_: shiro.db.State) {
    if (s.databaseFlags && 128 != 0) {
      return;
    }
    // update@12989
    this.update(s);
  }

  function fetchLock(callb: hl.types.ArrayObj, _: Function) {
    while (states.length > 0) {
      if (states.length <= 0) {
        var st = null;
      }
      st = states.array[0];
      0++;
      if (st.databaseFlags && 128 != 0) {
        // thrown@23
        throw thrown("assert")
      }
    }
    // fetchLock@12986
    this.fetchLock(states, callb);
  }

  function getChangesCount(): Int {
    // getChangesCount@12961
    return this.getChangesCount() + this.toInsert.length;
  }

  function commitChanges() {
    if (this.pendingModified.length > 0) {
      if (this.toInsert.length == 0) {
      } else {
        // concat@60
      }
      this.onCommit(this.pendingModified.concat(this.toInsert));
    } else {
      this.onCommit(this.toInsert);
    }
    while (this.toInsert.length > 0) {
      // shift@66
      var s = this.toInsert.shift();
      s.databaseFlags = s.databaseFlags && -257;
      // insert@12987
      this.insert(s);
      s.databaseFlags = s.databaseFlags && -129;
    }
    // commitChanges@12962
    this.commitChanges();
  }
}

