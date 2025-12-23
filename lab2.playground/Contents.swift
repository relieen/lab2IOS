import Foundation


enum ApartmentType: String {

    case studio = "Студія"

    case oneBedroom = "Одна кімната"

    case twoBedroom = "Дві кімнати"

}


struct Apartment {

    var rooms: Int

    var floor: Int?

    var hasBalcony: Bool?

    var type: ApartmentType

    

    func describe() {

        let floorDescription = floor != nil ? "\(floor!) поверх" : "Поверх не вказаний"

        

        let balconyDescription: String

        if let hasBalcony = hasBalcony {

            balconyDescription = hasBalcony ? "Є балкон" : "Балкона немає"

        } else {

            balconyDescription = "Інформація про балкон відсутня"

        }

        

        print("Квартира (\(type.rawValue)): \(rooms) кімнати, \(floorDescription), \(balconyDescription).")

    }

}

func describeApartment(apartment: Apartment) {

    let floorText = apartment.floor != nil ? "\(apartment.floor!) поверх" : "Поверх не вказаний"

    

    let balconyText: String

    if let hasBalcony = apartment.hasBalcony {

        balconyText = hasBalcony ? "Є балкон" : "Балкона немає"

    } else {

        balconyText = "Інформація про балкон відсутня"

    }

    

    print("Квартира (\(apartment.type.rawValue)): \(apartment.rooms) кімнати, \(floorText), \(balconyText).")

}


class Owner {

    var name: String

    var apartment: Apartment?

    

    init(name: String, apartment: Apartment? = nil) {

        self.name = name

        self.apartment = apartment

    }

    

    func describeApartment() {

        if let apartment = apartment {

            print("Власник \(name) має квартиру:")

            apartment.describe()

        } else {

            print("Власник \(name) не має квартири.")

        }

    }

}


func main() {


    let apt1 = Apartment(rooms: 1, floor: 3, hasBalcony: true, type: .oneBedroom)

    let apt2 = Apartment(rooms: 2, floor: nil, hasBalcony: false, type: .twoBedroom)

    let apt3 = Apartment(rooms: 1, floor: 5, hasBalcony: nil, type: .studio)


    let apartments = [apt1, apt2, apt3]


    print("=== Опис квартир (функція) ===")

    apartments.forEach { describeApartment(apartment: $0) }


    print("\n=== Опис квартир (метод) ===")

    apartments.forEach { $0.describe() }


    let owner1 = Owner(name: "Іван", apartment: apt1)

    let owner2 = Owner(name: "Марія")


    print("\n=== Власники ===")

    owner1.describeApartment()

    owner2.describeApartment()

}


main()
