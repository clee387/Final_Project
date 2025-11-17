
#Importing the Data
library(readr)

# ===============================
# 2. IMPORT MEDICARE PART D DATA
# ===============================
Medicare <- read_csv("data/Medicare_Part_D_Spending_by_Drug_2023.csv")

# Long format (year-specific columns split)
Medicare_long <- Medicare %>%
  pivot_longer(
    cols = matches("_(2019|2020|2021|2022|2023)$"),
    names_to = c(".value", "year"),
    names_pattern = "(.+)_([0-9]{4})"
  ) %>%
  mutate(
    year = as.character(year),
    Tot_Spndng = as.numeric(gsub("[$,]", "", Tot_Spndng)),
    Avg_Spnd_Per_Dsg_Unt_Wghtd = as.numeric(gsub("[$,]", "", Avg_Spnd_Per_Dsg_Unt_Wghtd)),
    Avg_Spnd_Per_Clm = as.numeric(gsub("[$,]", "", Avg_Spnd_Per_Clm)),
    Avg_Spnd_Per_Bene = as.numeric(gsub("[$,]", "", Avg_Spnd_Per_Bene)),
    Chg_Avg_Spnd_Per_Dsg_Unt_22_23 = as.numeric(gsub("%", "", Chg_Avg_Spnd_Per_Dsg_Unt_22_23)),
    CAGR_Avg_Spnd_Per_Dsg_Unt_19_23 = as.numeric(gsub("%", "", CAGR_Avg_Spnd_Per_Dsg_Unt_19_23))
  )

dim(Medicare_long)
str(Medicare_long)
class(Medicare_long)
  

