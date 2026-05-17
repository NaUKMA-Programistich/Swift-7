import Foundation

class People: Comparable {
    static func < (lhs: People, rhs: People) -> Bool {
        let lhsPriotity = Priority(by: lhs)
        let rhsPriotity = Priority(by: rhs)
        return lhsPriotity.rawValue < rhsPriotity.rawValue
    }
    
    static func == (lhs: People, rhs: People) -> Bool {
        let lhsPriotity = Priority(by: lhs)
        let rhsPriotity = Priority(by: rhs)
        return lhsPriotity.rawValue == rhsPriotity.rawValue
    }
    
    let name: String
    let age: Int
    let occupation: Occupation
    let hasChronicalIllness: Bool
    
    init?(name: String, age: Int, occupation: Occupation, hasChronicalIllness: Bool) {
        self.name = name
        self.age = age
        self.occupation = occupation
        self.hasChronicalIllness = hasChronicalIllness
    }
    
    func toPeopleDto() -> PeopleDto {
        return PeopleDto(name: self.name, age: self.age, occupation: self.occupation.rawValue, hasChronicalIllness: self.hasChronicalIllness)
    }
}
