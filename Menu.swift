import SwiftUI
import CoreData

struct Menu: View {
    @Environment(\.managedObjectContext) private var viewContext
    @State private var searchText = ""
    @State private var selectedCategory = ""
    
    let categories = ["Starters", "Mains", "Desserts", "Drinks"]
    
    var body: some View {
        NavigationStack {
            VStack {
                // Hero section
                VStack(alignment: .leading) {
                    Text("Little Lemon")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .foregroundColor(Color(hex: "#F4CE14"))
                    Text("Chicago")
                        .font(.title3)
                        .foregroundColor(.white)
                    Text("We are a family owned Mediterranean restaurant, focused on traditional recipes served with a modern twist.")
                        .font(.body)
                        .foregroundColor(.white)
                        .padding(.top, 2)
                }
                .padding()
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(Color(hex: "#495E57"))
                
                // Search
                TextField("Search menu", text: $searchText)
                    .textFieldStyle(.roundedBorder)
                    .padding(.horizontal)
                
                // Category filters
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack {
                        ForEach(categories, id: \.self) { category in
                            Button(category) {
                                selectedCategory = selectedCategory == category ? "" : category
                            }
                            .buttonStyle(.bordered)
                            .tint(selectedCategory == category ? Color(hex: "#495E57") : .gray)
                        }
                    }
                    .padding(.horizontal)
                }
                
                // Menu items from Core Data
                FetchedObjects(predicate: buildPredicate(), sortDescriptors: buildSortDescriptors()) { (dishes: [Dish]) in
                    List(dishes, id: \.self) { dish in
                        HStack {
                            VStack(alignment: .leading) {
                                Text(dish.title ?? "")
                                    .font(.headline)
                                Text(dish.descriptionDish ?? "")
                                    .font(.caption)
                                    .foregroundColor(.gray)
                                    .lineLimit(2)
                                Text("$\(dish.price ?? "")")
                                    .font(.subheadline)
                                    .fontWeight(.semibold)
                            }
                            Spacer()
                            AsyncImage(url: URL(string: dish.image ?? "")) { image in
                                image.resizable().scaledToFill()
                            } placeholder: {
                                Color.gray.opacity(0.3)
                            }
                            .frame(width: 80, height: 80)
                            .clipShape(RoundedRectangle(cornerRadius: 8))
                        }
                    }
                }
            }
            .navigationTitle("Menu")
            .onAppear { getMenuData() }
        }
    }
    
    func buildPredicate() -> NSPredicate {
        var predicates = [NSPredicate]()
        if !searchText.isEmpty {
            predicates.append(NSPredicate(format: "title CONTAINS[cd] %@", searchText))
        }
        if !selectedCategory.isEmpty {
            predicates.append(NSPredicate(format: "category CONTAINS[cd] %@", selectedCategory))
        }
        if predicates.isEmpty { return NSPredicate(value: true) }
        return NSCompoundPredicate(andPredicateWithSubpredicates: predicates)
    }
    
    func buildSortDescriptors() -> [NSSortDescriptor] {
        [NSSortDescriptor(key: "title", ascending: true, selector: #selector(NSString.localizedStandardCompare))]
    }
    
    func getMenuData() {
        let url = URL(string: "https://raw.githubusercontent.com/niccolocorsini/little-lemon-data/main/menu.json")!
        URLSession.shared.dataTask(with: url) { data, _, _ in
            guard let data = data else { return }
            if let menuList = try? JSONDecoder().decode(MenuList.self, from: data) {
                DispatchQueue.main.async {
                    Dish.deleteAll(viewContext)
                    for item in menuList.menu {
                        let dish = Dish(context: viewContext)
                        dish.title = item.title
                        dish.descriptionDish = item.description
                        dish.price = item.price
                        dish.image = item.image
                        dish.category = item.category
                    }
                    try? viewContext.save()
                }
            }
        }.resume()
    }
}
