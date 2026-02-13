import CoreData

@objc(Dish)
public class Dish: NSManagedObject {
    static func deleteAll(_ context: NSManagedObjectContext) {
        let fetchRequest: NSFetchRequest<NSFetchRequestResult> = NSFetchRequest(entityName: "Dish")
        let batchDeleteRequest = NSBatchDeleteRequest(fetchRequest: fetchRequest)
        try? context.execute(batchDeleteRequest)
    }
}
