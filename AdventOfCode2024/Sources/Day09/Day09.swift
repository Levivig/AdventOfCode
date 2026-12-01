public struct Day09 {
    func solve(example: Bool = false) -> String {
        let input = processInput(example: example)
        var blocks: [String] = []

        var currentId = 0
        for (idx, char) in input.enumerated() {
            let number = Int(char)!
            guard number > 0 else { continue }

            if idx % 2 == 0 {
                // File blocks
                for _ in 0..<number {
                    blocks.append("\(currentId)")
                }
                currentId += 1
            } else {
                // Free spaces
                for _ in 0..<number {
                    blocks.append(".")
                }
            }
        }

        // Compact the disk by simulating the described moves efficiently
        compactDisk(&blocks)

        let part1 = calculateChecksum(for: blocks)

        let part2 = solve2(example: example)

        return "\(part1) \(part2)"
    }

    private func compactDisk(_ blocks: inout [String]) {
        var leftDot = 0
        var rightBlock = blocks.count - 1

        // Move leftDot to the first '.'
        while leftDot < blocks.count, blocks[leftDot] != "." {
            leftDot += 1
        }

        // Move rightBlock to the last non-'.' block
        while rightBlock >= 0, blocks[rightBlock] == "." {
            rightBlock -= 1
        }

        // Now simulate the moves
        while leftDot < rightBlock {
            // Swap the block from rightBlock to leftDot
            blocks[leftDot] = blocks[rightBlock]
            blocks[rightBlock] = "."

            // Move leftDot forward to next '.'
            repeat {
                leftDot += 1
            } while leftDot < rightBlock && leftDot < blocks.count && blocks[leftDot] != "."

            // Move rightBlock backward to next block
            repeat {
                rightBlock -= 1
            } while rightBlock > leftDot && rightBlock >= 0 && blocks[rightBlock] == "."
        }
    }

    public func solve2(example: Bool = false) -> String {
        let input = processInput(example: example)
        // Parse the disk into blocks: Int for file IDs, nil for free space
        var (blocks, currentId) = parseDiskMap(input)

        // Identify files
        var files = identifyFiles(in: blocks)

        // Sort files by decreasing ID
        files.sort { $0.id > $1.id }

        // Attempt to move each file (whole) in order of decreasing ID
        for i in 0..<files.count {
            let file = files[i]

            // Find a suitable free space run to the left of file.start
            if let (freeStart, freeLength) = findFreeSpaceRun(for: file, in: blocks) {
                // Move file if freeLength >= file.length
                if freeLength >= file.length {
                    moveFile(file, to: freeStart, blocks: &blocks)
                    // Update the file's start position
                    files[i].start = freeStart
                }
            }
        }

        // Compute checksum
        let checksum = calculateChecksum(for: blocks)
        return "\(checksum)"
    }

    // MARK: - Parsing

    private func parseDiskMap(_ input: [String]) -> ([Int?], Int) {
        var blocks: [Int?] = []
        var currentId = 0
        for (idx, char) in input.enumerated() {
            let number = Int(char)!
            guard number > 0 else { continue }

            if idx % 2 == 0 {
                // File blocks
                for _ in 0..<number {
                    blocks.append(currentId)
                }
                currentId += 1
            } else {
                // Free spaces
                for _ in 0..<number {
                    blocks.append(nil)
                }
            }
        }
        return (blocks, currentId)
    }

    // MARK: - File Identification

    struct FileInfo {
        let id: Int
        var start: Int
        let length: Int
    }

    private func identifyFiles(in blocks: [Int?]) -> [FileInfo] {
        var files: [FileInfo] = []
        var currentId: Int? = nil
        var currentStart = 0
        var count = 0

        for (idx, block) in blocks.enumerated() {
            if let f = block {
                // If this continues the same file run
                if f == currentId {
                    count += 1
                } else {
                    // Finish previous run if any
                    if let cid = currentId {
                        files.append(FileInfo(id: cid, start: currentStart, length: count))
                    }
                    // Start new run
                    currentId = f
                    currentStart = idx
                    count = 1
                }
            } else {
                // nil (free space): if we were in a file run, close it
                if let cid = currentId {
                    files.append(FileInfo(id: cid, start: currentStart, length: count))
                    currentId = nil
                    count = 0
                }
            }
        }

        // If ended in a file run
        if let cid = currentId {
            files.append(FileInfo(id: cid, start: currentStart, length: count))
        }

        return files
    }

    // MARK: - Finding Free Space

    private func findFreeSpaceRun(for file: FileInfo, in blocks: [Int?]) -> (Int, Int)? {
        // We need a free space run that ends before `file.start` and has length >= file.length
        // Let's scan free space runs from right to left up to file.start - 1
        let limit = file.start
        var runEnd: Int? = nil
        var runLength = 0

        var candidate: (Int, Int)? = nil

        for i in stride(from: limit - 1, through: 0, by: -1) {
            if blocks[i] == nil {
                // free space
                if runEnd == nil {
                    runEnd = i
                    runLength = 1
                } else {
                    runLength += 1
                }
            } else {
                // file block
                if let re = runEnd {
                    // We ended a free space run at re
                    let runStart = re - (runLength - 1)
                    // Check if this run can fit the file
                    if runLength >= file.length {
                        // This run works. Since we are going from right to left,
                        // the first suitable run we find will be the closest to the file.
                        candidate = (runStart, runLength)
                        break
                    }
                    // Reset run
                    runEnd = nil
                    runLength = 0
                }
            }
        }

        // If we ended in a run and didn't break
        if let re = runEnd, candidate == nil {
            let runStart = re - (runLength - 1)
            if runLength >= file.length {
                candidate = (runStart, runLength)
            }
        }

        return candidate
    }

    // MARK: - Moving Files

    private func moveFile(_ file: FileInfo, to newStart: Int, blocks: inout [Int?]) {
        // Copy file blocks from [file.start ..< file.start+file.length] to [newStart ..< newStart+file.length]
        let oldStart = file.start
        let oldEnd = file.start + file.length - 1
        let fileId = blocks[oldStart]! // safe to force unwrap, we know it's a file

        // Place the file in the new location
        for i in 0..<file.length {
            blocks[newStart + i] = fileId
        }

        // Mark old location as free space
        for i in oldStart...oldEnd {
            blocks[i] = nil
        }
    }

    // MARK: - Checksum

    private func calculateChecksum(for blocks: [Int?]) -> Int {
        var total = 0
        for (idx, val) in blocks.enumerated() {
            if let fileId = val {
                total += idx * fileId
            }
        }
        return total
    }

    private func calculateChecksum(for input: [String]) -> Int {
        var total = 0
        for (idx, char) in input.enumerated() {
            if let number = Int(char) {
                total += idx * number
            }
        }
        return total
    }

    private func processInput(example: Bool) -> [String] {
        let input = example ? Self.exampleInput : Self.input
        return Array(input).map { String($0) }
    }
}
