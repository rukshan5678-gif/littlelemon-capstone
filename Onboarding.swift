import SwiftUI

struct Onboarding: View {
    @State private var firstName = ""
    @State private var lastName = ""
    @State private var email = ""
    @State private var isLoggedIn = false
    
    var body: some View {
        NavigationStack {
            if isLoggedIn {
                Home()
            } else {
                VStack(spacing: 20) {
                    Image("Logo")
                        .resizable()
                        .scaledToFit()
                        .frame(height: 60)
                    
                    Text("Little Lemon")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .foregroundColor(Color(hex: "#495E57"))
                    
                    Text("Chicago")
                        .font(.title2)
                        .foregroundColor(.gray)
                    
                    TextField("First Name", text: $firstName)
                        .textFieldStyle(.roundedBorder)
                        .padding(.horizontal)
                    
                    TextField("Last Name", text: $lastName)
                        .textFieldStyle(.roundedBorder)
                        .padding(.horizontal)
                    
                    TextField("Email", text: $email)
                        .textFieldStyle(.roundedBorder)
                        .keyboardType(.emailAddress)
                        .padding(.horizontal)
                    
                    Button("Register") {
                        if !firstName.isEmpty && !lastName.isEmpty && !email.isEmpty {
                            UserDefaults.standard.set(firstName, forKey: "firstName")
                            UserDefaults.standard.set(lastName, forKey: "lastName")
                            UserDefaults.standard.set(email, forKey: "email")
                            UserDefaults.standard.set(true, forKey: "isLoggedIn")
                            isLoggedIn = true
                        }
                    }
                    .buttonStyle(.borderedProminent)
                    .tint(Color(hex: "#F4CE14"))
                    .foregroundColor(.black)
                }
                .padding()
            }
        }
        .onAppear {
            isLoggedIn = UserDefaults.standard.bool(forKey: "isLoggedIn")
        }
    }
}
