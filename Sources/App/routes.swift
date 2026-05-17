import Vapor

func routes(_ app: Application) throws {
    let queue = PriorityQueue<People>()

    app.get("user") { req -> [PeopleDto] in
        return queue.getResult().map { $0.toPeopleDto() }
    }
    
    app.post("user") { req -> Int in
        let peopleDto = try req.content.decode(PeopleDto.self)
        guard let people = peopleDto.toPeople() else { return 400 }

        queue.enqueue(element: people)
        return 200
    }
}


/*
 [ VaporTest. Cases: [Request{path: user, method: POST, parameters: ['age': 51, 'occupation': 'education', 'has_chronical_illness': true, 'name': 'B727CC3D-8620-489F-AA2D-674843CE6D35'], expectedResult: Any}; AR: Optional('Not specified'); Results match: true, Request{path: user, method: GET, parameters: [:],
 expectedResult: Optional([{'name': 'B727CC3D-8620-489F-AA2D-674843CE6D35', 'age': 51, 'occupation': education, 'has_chronical_illness': true}])};
 AR: Optional([{'name': 'B727CC3D-8620-489F-AA2D-674843CE6D35', 'age': 51, 'occupation': education, 'has_chronical_illness': false}]); Results match: false]
 */

/*
 VaporTest. Cases: [
 Request{path: user, method: POST, parameters: ['age': 26, 'name': 'A07A59A2-36A6-4887-9A14-D95ADF8C6258', 'occupation': 'prison_worker', 'has_chronical_illness': true], expectedResult: Any}; AR: Optional('Not specified'); Results match: true,
 Request{path: user, method: GET, parameters: [:], expectedResult: Optional([{'name': 'A07A59A2-36A6-4887-9A14-D95ADF8C6258', 'age': 26, 'occupation': prison_worker, 'has_chronical_illness': true}])}; AR: Optional([{'name': 'A07A59A2-36A6-4887-9A14-D95ADF8C6258', 'age': 26, 'occupation': prison_worker, 'has_chronical_illness': false}]); Results match: false,
 Request{path: user, method: POST, parameters: ['has_chronical_illness': true, 'age': 27, 'name': 'E97F2DCB-ECAB-4B3C-8705-0B0AB710B202', 'occupation': 'critical_security_service'], expectedResult: Any}; AR: Optional('Not specified'); Results match: true,
 Request{path: user, method: GET, parameters: [:],
 expectedResult: Optional([{'name': 'E97F2DCB-ECAB-4B3C-8705-0B0AB710B202', 'age': 27, 'occupation': critical_security_service, 'has_chronical_illness': true}, {'name': 'A07A59A2-36A6-4887-9A14-D95ADF8C6258', 'age': 26, 'occupation': prison_worker, 'has_chronical_illness': true}])};
 AR: Optional([{'name': 'E97F2DCB-ECAB-4B3C-8705-0B0AB710B202', 'age': 27, 'occupation': critical_security_service, 'has_chronical_illness': false}, {'name': 'A07A59A2-36A6-4887-9A14-D95ADF8C6258', 'age': 26, 'occupation': prison_worker, 'has_chronical_illness': false}]); Results match: false]
 */

/*
 VaporTest. Cases: [
 Request{path: user, method: POST, parameters: ['age': 98, 'occupation': 'prisoner', 'name': '98B3E6FD-29C8-4044-842D-26E171120CC1', 'has_chronical_illness': true], expectedResult: Any}; AR: Optional('Not specified'); Results match: true,
 Request{path: user, method: GET, parameters: [:], expectedResult: Optional([{'name': '98B3E6FD-29C8-4044-842D-26E171120CC1', 'age': 98, 'occupation': prisoner, 'has_chronical_illness': true}])};AR: Optional([{'name': '98B3E6FD-29C8-4044-842D-26E171120CC1', 'age': 98, 'occupation': prisoner, 'has_chronical_illness': false}]); Results match: false,
 Request{path: user, method: POST, parameters: ['occupation': 'med_worker', 'has_chronical_illness': true, 'name': '58F4552B-C8A3-4BED-9B88-CBD8AC54E0DB', 'age': 91], expectedResult: Any}; AR: Optional('Not specified'); Results match: true,
 Request{path: user, method: GET, parameters: [:], expectedResult:
 Optional([{'name': '98B3E6FD-29C8-4044-842D-26E171120CC1', 'age': 98, 'occupation': prisoner, 'has_chronical_illness': true}, {'name': '58F4552B-C8A3-4BED-9B88-CBD8AC54E0DB', 'age': 91, 'occupation': med_worker, 'has_chronical_illness': true}])};
 AR: Optional([{'name': '98B3E6FD-29C8-4044-842D-26E171120CC1', 'age': 98, 'occupation': prisoner, 'has_chronical_illness': false}, {'name': '58F4552B-C8A3-4BED-9B88-CBD8AC54E0DB', 'age': 91, 'occupation': med_worker, 'has_chronical_illness': false}]); Results match: false,
 Request{path: user, method: POST, parameters: ['name': '37FCE552-9D39-44AF-917E-5A70F8A6A90C', 'occupation': 'other', 'age': 95, 'has_chronical_illness': true], expectedResult: Any}; AR: Optional('Not specified'); Results match: true,
 Request{path: user, method: GET, parameters: [:], expectedResult:
 Optional([{'name': '98B3E6FD-29C8-4044-842D-26E171120CC1', 'age': 98, 'occupation': prisoner, 'has_chronical_illness': true}, {'name': '58F4552B-C8A3-4BED-9B88-CBD8AC54E0DB', 'age': 91, 'occupation': med_worker, 'has_chronical_illness': true}, {'name': '37FCE552-9D39-44AF-917E-5A70F8A6A90C', 'age': 95, 'occupation': other, 'has_chronical_illness': true}])};
 AR: Optional([{'name': '98B3E6FD-29C8-4044-842D-26E171120CC1', 'age': 98, 'occupation': prisoner, 'has_chronical_illness': false}, {'name': '58F4552B-C8A3-4BED-9B88-CBD8AC54E0DB', 'age': 91, 'occupation': med_worker, 'has_chronical_illness': false}, {'name': '37FCE552-9D39-44AF-917E-5A70F8A6A90C', 'age': 95, 'occupation': other, 'has_chronical_illness': false}]); Results match: false] 
 */
