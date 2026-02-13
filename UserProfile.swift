import SwiftUI

struct UserProfile: View {
    @State private var firstName = UserDefaults.standard.string(forKey: "firstName") ?? ""
    @State private var lastName = UserDefaults.standard.string(forKey: "lastName") ?? ""
    @State private var email = UserDefaults.standard.string(forKey: "email") ?? ""
    
    var body: some View {
        NavigationStack {
            Form {
                Section("Personal Information") {
                    HStack {
                        Image(systemName: "person.circle.fill")
                            .resizable()
                            .frame(width: 60, height: 60)
                            .foregroundColor(Color(hex: "#495E57"))
                        VStack(alignment: .leading) {
                            Text("\(firstName) \(lastName)")
                                .font(.headline)
                            Text(email)
                                .font(.subheadline)
                                .foregroundColor(.gray)
                        }
                    }
                    TextField("First Name", text: $firstName)
                    TextField("Last Name", text: $lastName)
                    TextField("Email", text: $email)
                }
                
                Section {
                    Button("Save Changes") {
                        UserDefaults.standard.set(firstName, forKey: "firstName")
                        UserDefaults.standard.set(lastName, forKey: "lastName")
                        UserDefaults.standard.set(email, forKey: "email")
                    }
                    .frame(maxWidth: .infinity)
                    
                    Button("Log Out", role: .destructive) {
                        UserDefaults.standard.set(false, forKey: "isLoggedIn")
                        UserDefaults.standard.removeObject(forKey: "firstName")
                        UserDefaults.standard.removeObject(forKey: "lastName")
                        UserDefaults.standard.removeObject(forKey: "email")
                    }
                    .frame(maxWidth: .infinity)
                }
            }
            .navigationTitle("Profile")
        }
    }
}
