import Foundation

class PriorityQueue<Element: Comparable> {
    private var result: [Element] = []
    func getResult() -> [Element] {
        return result
    }
    
    func enqueue(element: Element) {
        result.append(element)
        var index = result.count - 1
        
        while index > 0 && element > result[index - 1]  {
            result[index] = result[index - 1]
            index = index - 1
        }
        result[index] = element
    }
}
