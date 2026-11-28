block <- 1e12
completed <- 0
add <- 0
st <- Sys.time()

for(index in 1:100000000)
{
    add <- add + index
    if (add >= block) {
        add <- add - block
        completed <- completed + block
    }
}

ed <- difftime(Sys.time(), st, units = "secs")

cat("==========================",fill=TRUE)
cat("R",fill=TRUE)
cat(sprintf("%.0f", completed + add),fill=TRUE)
cat(ed ,fill=TRUE)
