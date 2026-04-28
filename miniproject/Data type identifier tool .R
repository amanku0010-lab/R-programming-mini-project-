# -------------------------------
# Data Type Identifier Tool

my_list <- list()   # Initialize empty list

repeat {
  cat("\n====== Data Type Identifier Tool ======\n")
  cat("1. Identify Data Type\n")
  cat("2. Check Structure\n")
  cat("3. Add Element\n")
  cat("4. Display All Elements\n")
  cat("5. Search Element\n")
  cat("6. Exit\n")
  
  choice <- suppressWarnings(as.integer(readline("Enter your choice: ")))
  
  if (is.na(choice)) {
    cat("Invalid choice! Try again.\n")
    next
  }
  
  # -------------------------------
  # 1. Identify Data Type
  if (choice == 1) {
    val <- readline("Enter a value: ")
    
    # Logical
    if (tolower(val) %in% c("true", "false")) {
      cat("Data type is: logical\n")
      
      # Integer (10L or 10l)
    } else if (grepl("^[0-9]+[lL]$", val)) {
      cat("Data type is: integer\n")
      
      # Numeric (10, 10.5)
    } else if (!is.na(suppressWarnings(as.numeric(val)))) {
      cat("Data type is: numeric\n")
      
      # Character
    } else {
      cat("Data type is: character\n")
    }
  }
  
  # -------------------------------
  # 2. Check Structure
  else if (choice == 2) {
    cat("Structure of list:\n")
    str(my_list)
  }
  
  # -------------------------------
  # 3. Add Element
  else if (choice == 3) {
    key <- readline("Enter element name: ")
    val <- readline("Enter element value: ")
    my_list[[key]] <- val
    cat("Element added successfully!\n")
  }
  
  # -------------------------------
  # 4. Display All Elements
  else if (choice == 4) {
    if (length(my_list) == 0) {
      cat("List is empty!\n")
    } else {
      print(my_list)
    }
  }
  
  # -------------------------------
  # 5. Search Element
  else if (choice == 5) {
    key <- readline("Enter element name to search: ")
    
    if (key %in% names(my_list)) {
      cat("Element found:\n")
      print(my_list[[key]])
    } else {
      cat("Element not found!\n")
    }
  }
  
  # -------------------------------
  # 6. Exit
  else if (choice == 6) {
    cat("Exiting program...\n")
    break
  }
  
  # -------------------------------
  # Invalid Choice
  else {
    cat("Invalid choice! Try again.\n")
  }
}
