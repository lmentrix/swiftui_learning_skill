import Testing
@testable import Exercises

@Suite("Chapter 13 — Memory management")
struct Chapter13Tests {
    @Test func weakReferenceBreaksTheCycle() {
        let tracker = DeinitTracker()
        do {
            let ada = Tenant(name: "Ada", tracker: tracker)
            let flat = Apartment(unit: "4B", tracker: tracker)
            ada.apartment = flat
            flat.tenant = ada
            #expect(flat.tenant?.name == "Ada")
        }
        // Both locals are gone; with no cycle, ARC frees both objects.
        #expect(tracker.events.sorted() == ["Apartment 4B", "Tenant Ada"])
    }

    @Test func weakReferenceBecomesNil() {
        let tracker = DeinitTracker()
        let flat = Apartment(unit: "1A", tracker: tracker)
        do {
            let tenant = Tenant(name: "Lin", tracker: tracker)
            flat.tenant = tenant
        }
        #expect(flat.tenant == nil)
    }

    @Test func closureCaptureListAvoidsLeak() {
        let tracker = DeinitTracker()
        do {
            let downloader = Downloader(tracker: tracker)
            downloader.configure()
            downloader.onComplete?()
            #expect(downloader.finished)
        }
        #expect(tracker.events == ["Downloader"])
    }

    @Test func unownedReference() {
        let tracker = DeinitTracker()
        do {
            let customer = Customer(name: "Grace", tracker: tracker)
            customer.card = CreditCard(number: 1234, customer: customer, tracker: tracker)
            #expect(customer.card?.customer.name == "Grace")
        }
        #expect(tracker.events.sorted() == ["Card 1234", "Customer Grace"])
    }

    @Test func valueVersusReferenceQuiz() {
        let answer = copySemanticsQuiz()
        #expect(answer.arrayCount == 3)
        #expect(answer.boxedValue == 99)
    }
}
