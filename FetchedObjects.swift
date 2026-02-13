import SwiftUI
import CoreData

struct FetchedObjects<T: NSManagedObject, Content: View>: View {
    let content: ([T]) -> Content
    var request: FetchRequest<T>
    var results: FetchedResults<T> { request.wrappedValue }
    
    init(predicate: NSPredicate, sortDescriptors: [NSSortDescriptor], @ViewBuilder content: @escaping ([T]) -> Content) {
        self.content = content
        self.request = FetchRequest<T>(sortDescriptors: sortDescriptors, predicate: predicate)
    }
    
    var body: some View {
        self.content(Array(results))
    }
}
