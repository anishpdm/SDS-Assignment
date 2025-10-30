
brand <- c("Dunlop", "MRF", "Bridgestone", "Ceat", "Goodyear", "JK")
sales <- c(136, 221, 138, 84, 101, 120)


dev.new()  
barplot(
  sales,
  names.arg = brand,
  col = c("skyblue", "orange", "lightgreen", "pink", "violet", "yellow"),
  main = "Sales of Car Tyres by Brand",
  xlab = "Brand of Tyre",
  ylab = "Number of Tyres Sold",
  ylim = c(0, 250)
)

text(
  x = seq_along(sales),
  y = sales,
  labels = sales,
  pos = 3,
  cex = 0.8,
  col = "blue"
)

dev.new() 
pct <- round(sales / sum(sales) * 100, 1)
labels <- paste(brand, "-", pct, "%")

pie(
  sales,
  labels = labels,
  col = rainbow(length(brand)),
  main = "Market Share of Tyre Brands"
)
