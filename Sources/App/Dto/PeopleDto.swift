import Foundation
import Vapor

struct PeopleDto: Codable, Content {
    let name: String
    let age: Int
    let occupation: String
    let hasChronicalIllness: Bool
    
    enum CodingKeys: String, CodingKey {
        case hasChronicalIllness = "has_chronical_illness"
        case name = "name"
        case age = "age"
        case occupation = "occupation"
    }
    
    func toPeople() -> People? {
        guard let occupation = Occupation(rawValue: self.occupation) else { return nil }
        return People(name: self.name, age: self.age, occupation: occupation, hasChronicalIllness: self.hasChronicalIllness)
    }
}
