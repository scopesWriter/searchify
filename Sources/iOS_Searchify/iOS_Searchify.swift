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

    public func applyAllFilters(query: String, filters: Set<LDSRCHFilter>) {
        let lowercasedQuery = query.lowercased()
        
        results = originalData.filter { item in
            let matchesSearch = item.title.lowercased().contains(lowercasedQuery) ||
                (item.subtitle?.lowercased().contains(lowercasedQuery) ?? false)
            
            let matchesFilter = filters.isEmpty || filters.contains { filter in
                if let value = item.metadata?[filter.key] as? String {
                    return value.lowercased().contains(filter.value.lowercased())
                }
                return false
            }
            
            return matchesSearch || matchesFilter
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



///// Engine handling search, filter, and sort logic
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
