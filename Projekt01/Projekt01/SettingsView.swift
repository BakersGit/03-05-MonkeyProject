//
//  SettingsView.swift
//  MonkeyBox
//
//  Created by Markus Wirtz on 25.09.24.
//
import SwiftUI
import SwiftData

let profileImages: [String] = [
    "1",
    "2",
    "3",
    "4",
    "5"
]

struct SettingsView: View {
    
    @AppStorage("darkMode") var darkMode: Bool = false
    @AppStorage("userName") var savedUsername: String = ""
    @AppStorage("password") var savedPassword: String = ""
    @AppStorage("profileImage") var savedProfileImage: String = ""
    
    @State private var notifications: Bool = true
    
    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("Profile-Settings")) {
                    VStack {
                        TextField("Username", text: $savedUsername)
                        SecureField("Password", text: $savedPassword)
                        Text("Profile Avatar")
                        ScrollView(.horizontal) {
                            HStack {
                                ForEach(profileImages, id: \.self) { image in
                                    Button(action: {
                                        savedProfileImage = image
                                    }) {
                                        Image(image)
                                            .resizable()
                                            .scaledToFit()
                                            .frame(width: 50, height: 50)
                                            .cornerRadius(25)
                                            .border(Color.gray, width: image == savedProfileImage ? 2 : 0)
                                            .padding(4)
                                    }
                                }
                            }
                        }
                    }
                }
                
                Section(header: Text("App-Settings")) {
                                    Toggle("Dark Mode", isOn: $darkMode)
                                        .tint(.mint)
                                    Toggle("Notifications", isOn: $notifications)
                                        .tint(.mint)
                }
            }
            .navigationTitle("Settings")
            .scrollContentBackground(.hidden)
        }
        .preferredColorScheme(darkMode ? .dark : .light)
    }
}

#Preview {
    SettingsView()
}



/*
struct SettingsView: View {
    @AppStorage("loginState") private var loginState: Bool = false
    
    var body: some View {
        VStack {
            Text(/*@START_MENU_TOKEN@*/"Hello, World!"/*@END_MENU_TOKEN@*/)
            
            Button("Abmelden") {
                loginState = false
            }
        }

    }
}

#Preview {
    SettingsView()
}
*/
