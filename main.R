
while (TRUE) {
    files <- readLines("contents", warn = FALSE)
    todo <- readLines("passthrough", warn = FALSE)[1]
    term <- readLines("R-sub", warn = FALSE)[1]
    if (todo == "search" && !is.na(todo[1]) && length(todo) > 0) {
 
    output <- grep(term, files, value = TRUE, fixed = TRUE)
    writeLines(as.character(output), "contents")

    }
    if (todo == "organize" && !is.na(todo[1]) && length(todo) > 0) {
        newlines <- trimws(files)
        newlines <- sort(newlines, method = c("radix"))
        writeLines(newlines, "R-contents")
    }
}