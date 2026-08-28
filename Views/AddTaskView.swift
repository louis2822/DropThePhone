import SwiftUI

struct AddTaskView: View {
    @ObservedObject var viewModel: TaskViewModel
    @Binding var isPresented: Bool
    
    @State private var taskTitle = ""
    @State private var taskDescription = ""
    @State private var dueDate = Date()
    @State private var includeDueDate = false
    
    var isFormValid: Bool {
        !taskTitle.trimmingCharacters(in: .whitespaces).isEmpty
    }
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color(.systemGray6)
                    .ignoresSafeArea()
                
                Form {
                    Section("Titre de la tâche") {
                        TextField("Ex: Faire mes devoirs", text: $taskTitle)
                    }
                    
                    Section("Description (optionnel)") {
                        TextEditor(text: $taskDescription)
                            .frame(height: 100)
                    }
                    
                    Section("Date d'échéance (optionnel)") {
                        Toggle("Ajouter une date", isOn: $includeDueDate)
                        
                        if includeDueDate {
                            DatePicker(
                                "Date",
                                selection: $dueDate,
                                displayedComponents: .date
                            )
                        }
                    }
                }
                .navigationTitle("Nouvelle Tâche")
                .navigationBarTitleDisplayMode(.inline)
                .toolbar {
                    ToolbarItem(placement: .navigationBarLeading) {
                        Button("Annuler") {
                            isPresented = false
                        }
                    }
                    
                    ToolbarItem(placement: .navigationBarTrailing) {
                        Button("Ajouter") {
                            addTask()
                        }
                        .disabled(!isFormValid)
                    }
                }
            }
        }
    }
    
    private func addTask() {
        let trimmedTitle = taskTitle.trimmingCharacters(in: .whitespaces)
        let trimmedDescription = taskDescription.trimmingCharacters(in: .whitespaces)
        
        viewModel.addTask(
            title: trimmedTitle,
            description: trimmedDescription,
            dueDate: includeDueDate ? dueDate : nil
        )
        
        isPresented = false
    }
}

#Preview {
    AddTaskView(viewModel: TaskViewModel(), isPresented: .constant(true))
}
