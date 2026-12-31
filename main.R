files <- readLines("contents", warn = FALSE)
todo <- readLines("passthrough", warn = FALSE)
term <- readLines("R-sub", warn = FALSE)
if (todo == "search") {
 
 output <- grep(term, files, value = TRUE, fixed = TRUE)
 writeLines(as.character(output), "R-contents")

}
if (todo == "organize") {
    newlines <- trimws(files)
    newlines <- sort(newlines, method = c("radix"))
    writeLines(newlines, "R-contents")
}