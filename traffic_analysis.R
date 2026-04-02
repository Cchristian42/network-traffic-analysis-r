# =============================================
# Network Traffic Analysis - Real Data
# Christian Cruz - Data Science Portfolio
# =============================================

# Install ggplot2 (only runs the first time)
if (!require(ggplot2)) install.packages("ggplot2")
library(ggplot2)

#Create a filePath

filePath <- "~/Desktop/Network-Analysis"
setwd(filePath)

# Load the data you exported from Wireshark
data <- read.csv("traffic_data.csv")

cat("=== Network Traffic Analysis ===\n")
cat("Total packets captured:", nrow(data), "\n")
cat("Number of unique protocols:", length(unique(data$Protocol)), "\n\n")

# 1. Protocol Distribution
protocol_count <- table(data$Protocol)
print("Protocol Distribution:")
print(protocol_count)

ggplot(data, aes(x = reorder(Protocol, Protocol, function(x) -length(x)))) +
  geom_bar(fill = "steelblue") +
  labs(title = "Protocol Distribution",
       subtitle = paste("Total Packets:", nrow(data)),
       x = "Protocol",
       y = "Number of Packets") +
  theme_minimal() +
  theme(axis.text.x = element_text(angle = 45, hjust = 1))

ggsave("protocol_distribution.png", width = 9, height = 6)

# 2. Packet Size Distribution (if Length column exists)
if ("Length" %in% colnames(data)) {
  ggplot(data, aes(x = Length)) +
    geom_histogram(binwidth = 50, fill = "darkgreen", color = "black") +
    labs(title = "Packet Size Distribution",
         x = "Packet Size (bytes)",
         y = "Frequency") +
    theme_minimal()
  
  ggsave("packet_size_distribution.png", width = 9, height = 6)
  
  cat("\nAverage packet size:", round(mean(data$Length), 1), "bytes")
}

print("\n\n✅ Analysis complete!")
print("Two plot files have been saved:")
print("- protocol_distribution.png")
print("- packet_size_distribution.png (if Length column existed)")