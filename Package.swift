// swift-tools-version: 6.4
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(name: "Trellis",
                      platforms: [.macOS(.v15)],
                      products: [.library(name: "Trellis",
                                          targets: ["Trellis"])],
                      dependencies: [.package(path: "../Apiary"),
                                     .package(path: "../Deltille"),
                                     .package(path: "../Harvest"),
                                     .package(path: "../Lattice"),
                                     .package(path: "../Proscenium"),
                                     .package(url: "https://github.com/nicklockwood/Euclid.git",
                                              branch: "main")],
                      targets: [.target(name: "Trellis",
                                        dependencies: ["Apiary",
                                                       "Deltille",
                                                       "Euclid",
                                                       "Harvest",
                                                       "Lattice",
                                                       "Proscenium"])])
