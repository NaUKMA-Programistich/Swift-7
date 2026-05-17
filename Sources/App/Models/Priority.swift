enum Priority: Int {
    case first = 4
    case second = 3
    case three = 2
    case four = 1
    case five = 0
    
    init(by people: People) {
        let age = people.age
        let occupation = people.occupation
        let hasChronicalIllness = people.hasChronicalIllness
        
        switch (age, occupation, hasChronicalIllness) {
        // 1-й етап – медики, які працюють із пацієнтами з COVID-19, персонал та мешканці закладів для літніх людей, військовослужбовці на фронті (≈ 367 тис. людей).
        case
            (_, Occupation.medWorkerCovid, _),
            (_, Occupation.elderlyWorker, _),
            (_, Occupation.soldiersAtWar, _): self = Priority.first
        // 2-й етап – решта медичних працівників, люди віком 80+ та соціальні працівники (≈ 3 млн людей).
        case
            (_, Occupation.medWorker, _),
            (80..., _, _),
            (_, Occupation.socialWorkers, _): self = Priority.second
        // 3-й етап – люди віком 65-79 років, працівники критично важливих структур державної безпеки, працівники сфери освіти (≈ 7 млн людей).
        case
            (65...79, _, _),
            (_, Occupation.criticalSecurityService, _),
            (_, Occupation.education, _): self = Priority.three
        // 4-й етап – люди віком 60-64 роки, люди з хронічними захворюваннями, люди, що працюють та відбувають покарання в місцях обмеження волі  (≈ 11 млн людей).
        case
            (60...64, _, _),
            (_, _, true),
            (_, Occupation.prisonWorker, _),
            (_, Occupation.prisoner, _): self = Priority.four
        // 5-й етап – решта дорослого населення України (≈ 13 млн людей).
        default: self = Priority.five
        }
    }
}
