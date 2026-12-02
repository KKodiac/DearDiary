import Foundation
import SwiftUI

import ComposableArchitecture

import DesignSystem

public struct ResultScreen: View {
    @FocusState private var isEditorFocused: Bool
    @Environment(\.colorScheme) private var colorScheme
    @Bindable var store: StoreOf<Result>
    
    public var body: some View {
        NavigationStack {
            ZStack {
                if store.entry != nil {
                    mainContent
                } else {
                    ContentUnavailableView(
                        "Diary entry unavailable",
                        systemImage: "doc.questionmark",
                        description: Text("Go back and compose your diary entry again.")
                    )
                }
            }
            .onAppear { store.send(.didAppear) }
            .padding(.horizontal)
            .navigationBarBackButtonHidden()
            .navigationBarTitleDisplayMode(.inline)
            .toolbar { toolbarContent }
        }
    }
    
    // MARK: - Main Content
    private var mainContent: some View {
        VStack(alignment: .leading) {
            dateDivider
            titleText
            contentEditor
            if let error = store.saveError {
                Text(error).foregroundStyle(.red).font(.callout)
            }
        }
    }
    
    @ViewBuilder
    private var dateDivider: some View {
        if let entry = store.entry {
            DateDivider(
                colorScheme: colorScheme,
                date: Calendar.current.startOfDay(for: entry.createdAt)
            )
            .padding(.bottom, 10)
        }
    }
    
    private var titleText: some View {
        Text(store.title)
            .font(.title2.bold())
            .accessibilityAddTraits(.isHeader)
    }
    
    @ViewBuilder
    private var contentEditor: some View {
        if store.editable && !store.isSaving {
            TextEditor(text: $store.content)
                .font(.body)
                .accessibilityLabel("Diary entry")
                .focused($isEditorFocused)
                .defaultFocus($isEditorFocused, true)
                .scrollDismissesKeyboard(.interactively)
        } else {
            ScrollView {
                Text(store.content)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .textSelection(.enabled)
            }
        }
    }
    
    private var editButton: some View {
        Button {
            store.send(.didTapEditButton)
        } label: {
            Label(
                store.editable ? "Done editing" : "Edit entry",
                systemImage: store.editable ? "checkmark" : "pencil"
            )
            .labelStyle(.iconOnly)
        }
        .disabled(store.isSaving)
    }

    // MARK: - Toolbar Content
    @ToolbarContentBuilder
    private var toolbarContent: some ToolbarContent {
        ToolbarItem(placement: .topBarLeading) {
            backButton
        }
        
        ToolbarItem(placement: .principal) {
            dateTitle
        }
        
        ToolbarItemGroup(placement: .topBarTrailing) {
            if store.entry != nil { editButton }
            saveButton
        }
    }
    
    private var backButton: some View {
        Button {
            store.send(.didTapBackButton)
        } label: {
            Label("Back", systemImage: "chevron.backward")
                .labelStyle(.iconOnly)
        }
    }
    
    @ViewBuilder
    private var dateTitle: some View {
        if let entry = store.entry {
            Text(entry.createdAt, format: .dateTime.month(.abbreviated).year())
                .bold()
        }
    }

    private var saveButton: some View {
        Button {
            isEditorFocused = false
            store.send(.didTapSaveButton)
        } label: {
            HStack(spacing: 6) {
                if store.isSaving {
                    ProgressView().tint(.white)
                }
                Text(store.isSaving ? LocalizedStringKey("Saving…") : LocalizedStringKey("Save"))
            }
            .padding(.horizontal, 8)
        }
        .buttonStyle(ToolbarPrimaryButtonStyle())
        .disabled(store.entry == nil || store.isSaving)
    }
}

