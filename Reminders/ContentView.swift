//
//  ContentView.swift
//  Reminders
//
//  Created by Olivia Moomaw on 3/17/26.
//
import SwiftUI

struct ContentView: View {
    @State private var isEditing: Bool = false
    @State private var page: RemindersPage = RemindersPage(id:UUID(),title: "Reminders", items:[], color: .pink)
    var body: some View {
        VStack {
            // TODO: Add header view
            HStack{
                Text(page.title)
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .foregroundStyle(page.color)
                Spacer()
                Button(action: {
                    isEditing = true
                }){
                    Image(systemName: "pencil")
                }
                .foregroundStyle(page.color)
                .font(.system(size: 30))
            }
            .padding()
            
            List {
                // TODO: Loop through the page's reminders using ForEach
                ForEach($page.items) { $reminder in
                    HStack{
                        Button(action: {
                            reminder.isCompleted.toggle()
                        }) {
                            Image(systemName: reminder.isCompleted ? "cat.circle.fill" : "cat.circle")
                                .font(.system(size: 38))
                                .foregroundStyle(page.color)
                        }
                        .buttonStyle(.plain)
                        TextField("New Reminder", text: $reminder.title)
                    }
                }
                .onDelete { indexSet in
                    page.items.remove(atOffsets: indexSet)
                }
                .padding(.vertical, 5)
            }
            .listStyle(.plain)
            
            // TODO: Add footer view
            Button(action: {
                let newReminder = Reminder(id: UUID(), title: "", isCompleted: false)
                page.items.append(newReminder)
            }){
                HStack{
                    Image(systemName: "plus.circle")
                    Text("Add Reminder")
                }
                .fontWeight(.thin)
                .foregroundStyle(page.color)
            }
            .padding()
            .sheet(isPresented: $isEditing) {
                // TODO: Add remaining binding
                EditSheet(title: $page.title, selectedColor: $page.color)
            }
        }
    }
}
