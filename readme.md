# iOS_Searchify

![Platform](https://img.shields.io/badge/platform-iOS-blue)
![License](https://img.shields.io/badge/license-MIT-green)

## Description
A fully customizable search, filter, and sort Swift Package.

## Overview
The Search, Filter, and Sort Swift Package is designed to provide a fully customizable search experience for in-place data processing and API-driven results. This component supports filtering and sorting mechanisms with dynamic UI capabilities, caching options, fuzzy search, and Objective-C compatibility.

## Requirements
- iOS 14 and above

## Technologies
- Swift
- Combine
- SwiftUI
- MVVM

## Features
- 🔍 **Search**: Supports local and API-driven search.
- 📂 **Filtering**: Customizable filtering mechanisms.
- 🔀 **Sorting**: Multiple sorting criteria with dynamic configuration.
- 🗃️ **Caching**: Options for in-memory caching.
- 🔄 **Fuzzy Search**: Supports partial matching.
- 🏗️ **Dynamic UI**: UI components for search, filter, and sort.

## Installation

### Swift Package Manager (SPM)
1. Open your **Xcode project**.
2. Navigate to **File** → **Add Packages**.
3. Enter the repo URL:  
https://github.com/your-org/iOS_Searchify.git
4. Select the **latest version** and integrate.

## Usage
### Searching
import iOS_Searchify
let searchResults = SearchifyEngine.search(query: "Example", in: dataset)
### Filtering
let filteredData = SearchifyEngine.filter(dataset, with: .category("Books"))
### Sorting
let sortedResults = SearchifyEngine.sort(dataset, by: .priceDescending)
### Version
    •    1.0

