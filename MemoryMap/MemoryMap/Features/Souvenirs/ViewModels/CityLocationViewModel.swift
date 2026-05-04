import Foundation
import MapKit
import Combine

class LocationSearchService: NSObject, ObservableObject, MKLocalSearchCompleterDelegate {
    @Published var queryFragment: String = ""
    @Published var suggestions: [MKLocalSearchCompletion] = []

    private var completer: MKLocalSearchCompleter

    override init() {
        self.completer = MKLocalSearchCompleter()
        super.init()
        self.completer.delegate = self
        self.completer.resultTypes = .address

        // MAJ automatique du queryFragment
        $queryFragment
            .debounce(for: .milliseconds(20000000), scheduler: RunLoop.main)
            .sink { [weak self] fragment in
                self?.completer.queryFragment = fragment
            }
            .store(in: &cancellables)
    }

    private var cancellables = Set<AnyCancellable>()

    func completerDidUpdateResults(_ completer: MKLocalSearchCompleter) {
        // Filtrer les villes
        suggestions = completer.results.filter {
            !$0.title.lowercased().contains("rue") &&
            !$0.title.lowercased().contains("avenue")
        }
    }

    func completer(_ completer: MKLocalSearchCompleter, didFailWithError error: Error) {
        print("Erreur de complétion: \(error.localizedDescription)")
    }
}
