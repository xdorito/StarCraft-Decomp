// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxd.$Save extends hl.Class {
  var cur: haxe.ds.StringMap;
  var SALT: <none>;

  dynamic function readSaveData(): <none> {
    // __add__@21
    // getContent@15798
    return getContent(name + ".sav");
  }

  dynamic function saveData(checkSum: Bool): Dynamic {
    // run@15990
    var data = run(value);
    if (checkSum) {
      // __add__@21
      // makeCRC@15972
      // __add__@21
      return data + "#" + makeCRC(data);
    }
    return data;
  }

  dynamic function save(name: <none>, checkSum: other): Bool {
    if (name == null) {
    }
    checkSum = if (checkSum == null) {
      false;
    } else {
      checkSum;
    };
    // saveData@15976
    var data = saveData(val, checkSum);
    try {
      if (hxd.$Save.readSaveData("save") == data) {
        return false;
      }
    }
    hxd.$Save.writeSaveData("save", data);
    return true;
  }

  dynamic function delete() {
    if (name == null) {
    }
    try {
      // __add__@21
      // deleteFile@447
      deleteFile("save" + ".sav");
    }
  }

  dynamic function makeCRC(): <none> {
    // __add__@21
    // encode@15973
    // __add__@21
    // encode@15973
    // substr@8
    return encode(data + encode(data + hxd.$Save.SALT)).substr(4, 32);
  }

  dynamic function load(name: <none>, checkSum: other): Dynamic {
    if (name == null) {
    }
    checkSum = if (checkSum == null) {
      false;
    } else {
      checkSum;
    };
    try {
      // loadData@15974
      return loadData(hxd.$Save.readSaveData("save"), checkSum, defValue);
    }
    return defValue;
  }

  dynamic function writeSaveData(data: <none>) {
    // __add__@21
    // saveContent@15991
    saveContent(name + ".sav", data);
  }

  dynamic function updateRec(defValue: Dynamic): Dynamic {
    if (defValue != null) {
      // typeof@15985
      if (typeof(obj) == [unknown enum variant]) {
        // typeof@15985
        if (typeof(defValue) == [unknown enum variant]) {
          // fields@15986
          while (fields(defValue).length > 0) {
            if (fields(defValue).length <= 0) {
              var f = null;
            }
            f = fields(defValue).array[0];
            0++;
            // field@15987
            var def = field(defValue, f);
            // hasField@15988
            if (hasField(obj, f)) {
              // field@15987
              // updateRec@15975
              continue;
            }
            // setField@15989
            setField(obj, f, def);
          }
        }
      }
    }
    return obj;
  }

  dynamic function loadData(checkSum: Bool, defValue: Dynamic): Dynamic {
    if (checkSum) {
      // charCodeAt@3
      if (data.charCodeAt(data.length - 33) != null) {
      }
      if (data.charCodeAt(data.length - 33) != 35) {
        // thrown@23
        throw thrown("Missing CRC")
      }
      // substr@8
      var crc = data.substr(data.length - 32, null);
      // substr@8
      data = data.substr(0, -33);
      // makeCRC@15972
      if (makeCRC(data) != crc) {
        // thrown@23
        throw thrown("Invalid CRC")
      }
    }
    // run@15982
    var obj = run(data);
    // updateRec@15975
    return obj;
  }
}

class hxd.Save {
  static var cur: haxe.ds.StringMap;
  static var SALT: <none>;

  static function readSaveData(name: <none>): <none> {
    // __add__@21
    // getContent@15798
    return getContent(name + ".sav");
  }

  static function saveData(value: Dynamic, checkSum: Bool): Dynamic {
    // run@15990
    var data = run(value);
    if (checkSum) {
      // __add__@21
      // makeCRC@15972
      // __add__@21
      return data + "#" + makeCRC(data);
    }
    return data;
  }

  static function save(val: Dynamic, name: <none>, checkSum: other): Bool {
    if (name == null) {
    }
    checkSum = if (checkSum == null) {
      false;
    } else {
      checkSum;
    };
    // saveData@15976
    var data = saveData(val, checkSum);
    try {
      if (hxd.$Save.readSaveData("save") == data) {
        return false;
      }
    }
    hxd.$Save.writeSaveData("save", data);
    return true;
  }

  static function delete(name: <none>) {
    if (name == null) {
    }
    try {
      // __add__@21
      // deleteFile@447
      deleteFile("save" + ".sav");
    }
  }

  static function makeCRC(data: <none>): <none> {
    // __add__@21
    // encode@15973
    // __add__@21
    // encode@15973
    // substr@8
    return encode(data + encode(data + hxd.$Save.SALT)).substr(4, 32);
  }

  static function load(defValue: Dynamic, name: <none>, checkSum: other): Dynamic {
    if (name == null) {
    }
    checkSum = if (checkSum == null) {
      false;
    } else {
      checkSum;
    };
    try {
      // loadData@15974
      return loadData(hxd.$Save.readSaveData("save"), checkSum, defValue);
    }
    return defValue;
  }

  static function writeSaveData(name: <none>, data: <none>) {
    // __add__@21
    // saveContent@15991
    saveContent(name + ".sav", data);
  }

  static function updateRec(obj: Dynamic, defValue: Dynamic): Dynamic {
    if (defValue != null) {
      // typeof@15985
      if (typeof(obj) == [unknown enum variant]) {
        // typeof@15985
        if (typeof(defValue) == [unknown enum variant]) {
          // fields@15986
          while (fields(defValue).length > 0) {
            if (fields(defValue).length <= 0) {
              var f = null;
            }
            f = fields(defValue).array[0];
            0++;
            // field@15987
            var def = field(defValue, f);
            // hasField@15988
            if (hasField(obj, f)) {
              // field@15987
              // updateRec@15975
              continue;
            }
            // setField@15989
            setField(obj, f, def);
          }
        }
      }
    }
    return obj;
  }

  static function loadData(data: <none>, checkSum: Bool, defValue: Dynamic): Dynamic {
    if (checkSum) {
      // charCodeAt@3
      if (data.charCodeAt(data.length - 33) != null) {
      }
      if (data.charCodeAt(data.length - 33) != 35) {
        // thrown@23
        throw thrown("Missing CRC")
      }
      // substr@8
      var crc = data.substr(data.length - 32, null);
      // substr@8
      data = data.substr(0, -33);
      // makeCRC@15972
      if (makeCRC(data) != crc) {
        // thrown@23
        throw thrown("Invalid CRC")
      }
    }
    // run@15982
    var obj = run(data);
    // updateRec@15975
    return obj;
  }
}

