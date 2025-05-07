// LDSRCHEngine.swift
import Combine
import Foundation

/// Engine handling search, filter, and sort logic
public final class LDSRCHEngine<DataType: LDSRCHStorable>: ObservableObject {
    @Published public private(set) var results: [DataType] = []

    private var originalData: [DataType] = []

    public init(data: [DataType]) {
        originalData = data
        results = data
    }

    public func search(query: String) {
        let lowercasedQuery = query.lowercased()
        results = originalData.filter {
            $0.title.lowercased().contains(lowercasedQuery) ||
                ($0.subtitle?.lowercased().contains(lowercasedQuery) ?? false)
        }
    }

    public func filter(using filters: Set<LDSRCHFilter>) {
        var filtersByKey: [String: [String]] = [:]

        for filter in filters {
            filtersByKey[filter.key, default: []].append(filter.value.lowercased())
        }

        results = originalData.filter { item in
            guard let metadata = item.metadata else { return false }

            for (key, values) in filtersByKey {
                guard let itemValue = (metadata[key] as? String)?.lowercased() else {
                    return false
                }

                if !values.contains(where: { itemValue.contains($0) }) {
                    return false
                }
            }

            return true
        }
    }

    public func sort(by option: LDSRCHSortingOption) {
        switch option {
        case let .ascending(sorter):
            results.sort(by: sorter)
        case let .descending(sorter):
            results.sort { !sorter($0, $1) }
        }
    }

    public func reset() {
        results = originalData
    }
}


/// Engine handling search, filter, and sort logic
//public final class LDSRCHEngine<DataType: LDSRCHStorable>: ObservableObject {
//    @Published public private(set) var results: [DataType] = []
//
//    private var originalData: [DataType] = []
//
//    public init(data: [DataType]) {
//        originalData = data
//        results = data
//    }
//
//    public func search(query: String) {
//        let lowercasedQuery = query.lowercased()
//        results = originalData.filter {
//            $0.title.lowercased().contains(lowercasedQuery) ||
//                ($0.subtitle?.lowercased().contains(lowercasedQuery) ?? false)
//        }
//    }
//
//    public func filter(using filters: Set<LDSRCHFilter>) {
//        results = results.filter { item in
//            filters.allSatisfy { filter in
//                item.metadata?[filter.key] as? String == filter.value
//            }
//        }
//    }
//
//    public func sort(by option: LDSRCHSortingOption) {
//        switch option {
//        case let .ascending(sorter):
//            results.sort(by: sorter)
//        case let .descending(sorter):
//            results.sort { !sorter($0, $1) }
//        }
//    }
//
//    public func reset() {
//        results = originalData
//    }
//}
