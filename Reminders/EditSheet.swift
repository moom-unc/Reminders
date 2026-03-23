//
//  EditSheet.swift
//  Reminders
//
//  Created by Olivia Moomaw on 3/17/26.
//
import SwiftUI

struct EditSheet: View {
    @Binding var title: String
    @Binding var selectedColor: Color
    
    var body: some View {
        VStack(spacing: 20) {
            Image(systemName: "list.bullet.circle.fill")
                .resizable()
                .frame(width: 50, height: 50)
            TextField("Edit", text:$title)
            
            ColorChooser(selectedColor: $selectedColor)
            
            Spacer()
        }

        .foregroundStyle(selectedColor)
        .padding()
        .background(selectedColor.opacity(0.25))
        .cornerRadius(20)
        .padding(.horizontal)
        .padding(.vertical)
    }
}
#Preview {
    @Previewable @State  var selectedColor: Color = .red
    
    @Previewable @State var title: String = "FILL IN"
    EditSheet(title: $title, selectedColor: $selectedColor)
 // EditSheet(selectedColor: $selectedColor)
     //   .preferredColorScheme(.dark)
}
