#!/usr/bin/swift

import Foundation

let cwd = FileManager.default.currentDirectoryPath
print("script run from:\n" + cwd)

let script = CommandLine.arguments[0];
print("\n\nfilepath given to script:\n" + script)

func part1(data: [String]) {
    print("part1:")
    for line in data {
        print(line)
    }
}

func part2(datai: [String]) {
    print("part2:")
    for line in data {
        print(line)
    }
}

func main() {
    part1(data: [])
    part2(data: [])
}

let startTime = Date()
main()
print("--- \(Date().timeIntervalSince(startTime)) ---")