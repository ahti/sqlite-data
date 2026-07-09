public import GRDB
public import StructuredQueriesCore

extension DatabaseValue: @retroactive QueryBindable {
  public var queryBinding: QueryBinding {
    switch storage {
    case .null:
      return .null
    case .int64(let n):
      return .int(n)
    case .double(let d):
      return .double(d)
    case .string(let s):
      return .text(s)
    case .blob(let data):
      return .blob([UInt8](data))
    }
  }

  public init(decoder: inout some QueryDecoder) throws {
    guard decoder is SQLiteQueryDecoder else {
      throw QueryDecodingError.missingRequiredColumn
    }

    self = withUnsafeMutablePointer(to: &decoder) { ptr in
      ptr.withMemoryRebound(to: SQLiteQueryDecoder.self, capacity: 1) { decoderPtr in
        decoderPtr.pointee.decodeDatabaseValue()
      }
    } ?? .null
  }
}
