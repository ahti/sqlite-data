import Foundation
import GRDB
import SQLiteData
import Testing

@Suite struct DatabaseValueTests {
  let database: DatabaseQueue

  init() throws {
    database = try DatabaseQueue()
  }

  @Test func decodeInteger() throws {
    let value = try database.read { db in
      try #sql("SELECT 123", as: DatabaseValue.self).fetchOne(db)
    }
    let dbValue = try #require(value)
    #expect(dbValue == 123.databaseValue)
  }

  @Test func decodeString() throws {
    let value = try database.read { db in
      try #sql("SELECT 'hello'", as: DatabaseValue.self).fetchOne(db)
    }
    let dbValue = try #require(value)
    #expect(dbValue == "hello".databaseValue)
  }

  @Test func decodeDouble() throws {
    let value = try database.read { db in
      try #sql("SELECT 3.14", as: DatabaseValue.self).fetchOne(db)
    }
    let dbValue = try #require(value)
    #expect(dbValue == 3.14.databaseValue)
  }

  @Test func decodeNull() throws {
    let value = try database.read { db in
      try #sql("SELECT NULL", as: DatabaseValue.self).fetchOne(db)
    }
    let dbValue = try #require(value)
    #expect(dbValue == .null)
  }

  @Test func decodeBlob() throws {
    let value = try database.read { db in
      try #sql("SELECT X'DEADBEEF'", as: DatabaseValue.self).fetchOne(db)
    }
    let dbValue = try #require(value)
    #expect(dbValue == Data([0xDE, 0xAD, 0xBE, 0xEF]).databaseValue)
  }
}
