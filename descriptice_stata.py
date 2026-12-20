import pandas as pd
import numpy as np

# 模拟企业面板数据
np.random.seed(123)
n_firm = 200
n_year = 10

df = pd.DataFrame({
    "firm_id": np.repeat(range(1, n_firm + 1), n_year),
    "year": np.tile(range(2014, 2024), n_firm),
    "roa": np.random.normal(0.04, 0.03, size=n_firm * n_year),
    "size": np.random.lognormal(20, 0.8, size=n_firm * n_year),
    "lev": np.random.uniform(0.1, 0.6, size=n_firm * n_year),
    "treat": np.random.choice([0, 1], size=n_firm * n_year, p=[0.7, 0.3])
})

# 输出描述性统计
print("===== Descriptive Statistics =====")
print(df[["roa", "size", "lev"]].describe())

# 保存成 csv
df.to_csv("sim_firm_data.csv", index=False, encoding="utf-8-sig")
print("\nData saved to sim_firm_data.csv")