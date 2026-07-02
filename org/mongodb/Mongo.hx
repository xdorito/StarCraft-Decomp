// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class org.mongodb.$Mongo extends hl.Class {

  dynamic function __constructor__(port: <none>, _: other) {
    if (host == null) {
    }
    port = if (port == null) {
      27017;
    } else {
      port;
    };
    this.protocol = new org.mongodb.Protocol@2661("localhost", port);
  }
}

class org.mongodb.Mongo {
  var protocol: org.mongodb.Protocol;

  static function __constructor__(host: org.mongodb.Mongo, port: <none>, _: other) {
    if (host == null) {
    }
    port = if (port == null) {
      27017;
    } else {
      port;
    };
    this.protocol = new org.mongodb.Protocol@2661("localhost", port);
  }

  function getDB(_: <none>): org.mongodb.Database {
    return new org.mongodb.Database@2667(this.protocol, name);
  }

  function close() {
    // close@14308
    this.protocol.close();
  }
}

