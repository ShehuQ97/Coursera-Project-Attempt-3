png("plot1.png", width = 480, height = 480)

hist(subset_data$Global_active_power,
     col = "red",
     main = "Global Active Power",
     xlab = "Global Active Power (kilowatts)")

dev.off()

png("plot2.png", width = 480, height = 480)

plot(subset_data$DateTime,
     subset_data$Global_active_power,
     type = "l",
     xlab = "",
     ylab = "Global Active Power (kilowatts)",
     xaxt = "n")  # suppress default x-axis

# Custom x-axis: Thu, Fri, Sat
axis(1, at = as.POSIXct(c("2007-02-01", "2007-02-02", "2007-02-03")),
     labels = c("Thu", "Fri", "Sat"))

dev.off()