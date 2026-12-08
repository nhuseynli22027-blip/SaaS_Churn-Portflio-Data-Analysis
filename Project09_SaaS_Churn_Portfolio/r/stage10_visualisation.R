# ============================================================================
# Stage 10: Visualisation with R and Plotly (tidyverse, ggplot2, plotly)
# Project 9: SaaS Subscriptions & Customer Churn Analytics
# ============================================================================

library(tidyverse)
library(plotly)

# Load cleaned datasets
accounts <- read_csv("data/cleaned/accounts_cleaned.csv")
subs     <- read_csv("data/cleaned/subscriptions_cleaned.csv")
churn    <- read_csv("data/cleaned/churn_events_cleaned.csv")

# 1. Bar Chart of Churn by Reason (dplyr + ggplot2)
churn_by_reason <- churn %>%
  filter(!is.na(reason_code)) %>%
  group_by(reason_code) %>%
  summarise(churn_count = n(), .groups = "drop") %>%
  arrange(desc(churn_count))

p_reason <- ggplot(churn_by_reason, aes(x = reorder(reason_code, churn_count), y = churn_count, fill = reason_code)) +
  geom_col(show.legend = FALSE, width = 0.7) +
  geom_text(aes(label = churn_count), hjust = -0.2, size = 3.5) +
  coord_flip() +
  scale_y_continuous(expand = expansion(mult = c(0, 0.15))) +
  labs(
    title = "Customer Churn Events by Reason Code",
    subtitle = "Missing features (114) and support/budget issues (104 each) lead cancellations",
    x = "Churn Reason",
    y = "Number of Churn Events"
  ) +
  theme_minimal(base_size = 12)

ggsave("r/05_r_churn_by_reason.png", plot = p_reason, width = 8, height = 5, dpi = 300)

# 2. Line Chart of Monthly MRR Trend (dplyr + ggplot2 + plotly)
mrr_by_month <- subs %>%
  mutate(start_month = format(as.Date(start_date), "%Y-%m")) %>%
  group_by(start_month) %>%
  summarise(total_mrr = sum(mrr_amount, na.rm = TRUE), .groups = "drop") %>%
  arrange(start_month)

p_mrr <- ggplot(mrr_by_month, aes(x = start_month, y = total_mrr, group = 1)) +
  geom_line(color = "#1F4E78", linewidth = 1.1) +
  geom_point(color = "#D9534F", size = 2.5) +
  labs(
    title = "Monthly Subscription MRR Trend (R / ggplot2)",
    subtitle = "Tracks recurring revenue trajectory across subscription start months",
    x = "Start Month",
    y = "Total MRR ($ USD)"
  ) +
  theme_minimal(base_size = 12) +
  theme(axis.text.x = element_text(angle = 45, hjust = 1))

ggsave("r/06_r_monthly_mrr_line.png", plot = p_mrr, width = 9, height = 5, dpi = 300)

# Interactive Plotly version
interactive_mrr_plot <- ggplotly(p_mrr)
htmlwidgets::saveWidget(interactive_mrr_plot, "r/06_r_monthly_mrr_interactive.html", selfcontained = TRUE)

# Chart Selection Justification:
# - Bar Chart: Ideal for comparing discrete categorical churn reasons and ranking top drivers clearly.
# - Line Chart + Plotly: Best suited for continuous time-series MRR progression; ggplotly() enables
#   exact monthly dollar inspection via interactive hover tooltips.
