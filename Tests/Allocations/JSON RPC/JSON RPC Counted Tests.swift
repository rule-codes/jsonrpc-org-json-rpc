#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import IETF_RFC_8259
    import JSON_RPC
    import Testing

    extension Allocations {
        @Test
        func `JSON-RPC values build one object`() {
            let request = JSON_RPC.Request(method: "subtract", id: .number(IETF.RFC.`8259`.Number(1)))
            let error = JSON_RPC.Error(code: .invalidRequest, message: "Invalid Request")
            Self.record("JSON_RPC.Request.value", expected: 1) {
                Benchmark.consume(request.value)
            }
            Self.record("JSON_RPC.Error.value", expected: 1) {
                Benchmark.consume(error.value)
            }
        }
    }
#endif
