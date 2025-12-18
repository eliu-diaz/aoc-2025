import Foundation

let directoryPath = FileManager.default.currentDirectoryPath

// Go back one directory (use ".." to navigate up)
let parentDirectoryPath = (directoryPath as NSString).deletingLastPathComponent  // Go one directory up
let filePath = parentDirectoryPath + "/input.txt"

let fileContents = try! String(contentsOfFile: filePath, encoding: .utf8)

let pairs = fileContents
    .components(separatedBy: "\n")

var currentDialPosition = 50
var timesDialHasReachedZero = 0


for pair in pairs {
    guard !pair.isEmpty else { continue }
    
    let pairNumber = Int(pair.dropFirst())!
    if pair.contains("L") {
        let subtraction = currentDialPosition - pairNumber
        let newPosition: Int
        if subtraction < 0 {
            newPosition = ((subtraction % 100) + 100) % 100
        } else {
            newPosition = subtraction
        }
        
        currentDialPosition = newPosition
    } else if pair.contains("R") {
        let sum = currentDialPosition + pairNumber
        let newPosition: Int
        if sum > 99 {
            newPosition = (sum % 100)
        } else {
            newPosition = sum
        }
        currentDialPosition = newPosition
    }
    
    if currentDialPosition == 0 { timesDialHasReachedZero += 1 }
    
    print("Times dial has reached Zero: \(timesDialHasReachedZero)")
}
