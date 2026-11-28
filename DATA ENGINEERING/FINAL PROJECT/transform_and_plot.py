import json
from pathlib import Path
import pandas as pd
import matplotlib.pyplot as plt
import matplotlib.dates as mdates

RAW_DIR = Path(__file__).parent / "data" / "raw"
OUT_DIR = Path(__file__).parent / "data" / "processed"
FMI_NS = {"BsWfs": "http://xml.fmi.fi/schema/wfs/2.0"}


def load_open_meteo(filepath: Path) -> pd.DataFrame:
    with open(filepath, encoding="utf-8") as f:
        raw = json.load(f)
    # Lấy ngày chạy từ tên file, ví dụ: open_meteo_20261127_1000Z.json -> 20261127
    run_date = filepath.stem.split("_")[2]
    return pd.DataFrame({
        "time": pd.to_datetime(raw["hourly"]["time"], utc=True),
        "temperature": pd.to_numeric(raw["hourly"]["temperature_2m"]),
        "service": f"Open-Meteo ({run_date})",
    })


def load_fmi_xml(filepath: Path, service_name: str) -> pd.DataFrame:
    raw = pd.read_xml(
        filepath,
        xpath=".//BsWfs:BsWfsElement",
        namespaces=FMI_NS,
    )
    return pd.DataFrame({
        "time": pd.to_datetime(raw["Time"], utc=True),
        "temperature": pd.to_numeric(raw["ParameterValue"]),
        "service": service_name,
    })


def load_all_data() -> pd.DataFrame:
    frames = []

    for path in sorted(RAW_DIR.glob("open_meteo_*.json")):
        frames.append(load_open_meteo(path))

    for path in sorted(RAW_DIR.glob("fmi_forecast_*.xml")):
        run_date = path.stem.split("_")[2]
        frames.append(load_fmi_xml(path, f"FMI ({run_date})"))

    obs_path = RAW_DIR / "fmi_observation_101065.xml"
    if obs_path.exists():
        frames.append(load_fmi_xml(obs_path, "Turku Airport (Obs)"))

    df = pd.concat(frames, ignore_index=True)
    return df.dropna(subset=["temperature"]).sort_values("time")


def compute_winners_utc(df: pd.DataFrame) -> list[str]:
    """Chấm điểm tại mốc 10:00 UTC (12:00 Europe/Helsinki mùa đông)."""
    noon_utc = df[df["time"].dt.hour == 10]
    obs = noon_utc[noon_utc["service"] == "Turku Airport (Obs)"]
    forecasts = noon_utc[noon_utc["service"] != "Turku Airport (Obs)"]

    results = []
    for _, obs_row in obs.iterrows():
        t = obs_row["time"]
        actual = obs_row["temperature"]

        day_fc = forecasts[forecasts["time"] == t].copy()
        if day_fc.empty:
            continue

        day_fc["error"] = (day_fc["temperature"] - actual).abs()
        best = day_fc.loc[day_fc["error"].idxmin()]

        date_str = t.strftime("%Y-%m-%d")
        results.append(
            f"{date_str} (10:00Z / 12:00 EET) — Winner: {best['service']} "
            f"(Forecast: {best['temperature']:.1f}°C vs Actual: {actual:.1f}°C, "
            f"Error: {best['error']:.2f}°C)"
        )
    return results


def plot_temperatures(df: pd.DataFrame, winners: list[str]) -> None:
    # Further work: Đổi sang múi giờ Europe/Helsinki SAU KHI đã chấm điểm bằng UTC
    plot_df = df.copy()
    plot_df["time_hel"] = plot_df["time"].dt.tz_convert("Europe/Helsinki")

    fig, ax = plt.subplots(figsize=(12, 6))

    for service, group in plot_df.groupby("service"):
        if "Obs" in service:
            ax.plot(
                group["time_hel"],
                group["temperature"],
                label=service,
                color="black",
                linewidth=2.5,
                zorder=5,
            )
        else:
            ax.plot(
                group["time_hel"],
                group["temperature"],
                label=service,
                linestyle="--",
                alpha=0.85,
            )

    ax.set_title("Turku Airport Temperature: Forecasts vs. Observation")
    ax.set_xlabel("Time (Europe/Helsinki)")
    ax.set_ylabel("Temperature (°C)")
    ax.grid(True, linestyle=":", alpha=0.6)
    ax.legend()

    ax.xaxis.set_major_formatter(
        mdates.DateFormatter("%d.%m %H:%M", tz=plot_df["time_hel"].dt.tz)
    )
    fig.autofmt_xdate()

    # Ghi kết quả Winner ngay bên dưới biểu đồ
    winner_text = "\n".join(winners) if winners else "No matching 10:00Z observations yet."
    fig.text(0.5, 0.01, winner_text, ha="center", va="bottom", fontsize=10,
             bbox={"facecolor": "#f0f0f0", "alpha": 0.8, "pad": 6})

    plt.tight_layout(rect=[0, 0.12, 1, 1])
    out_img = Path(__file__).parent / "temperature_comparison.png"
    plt.savefig(out_img, dpi=150)
    print(f"Saved plot: {out_img}")
    plt.show()


def main():
    df = load_all_data()
    OUT_DIR.mkdir(parents=True, exist_ok=True)
    csv_path = OUT_DIR / "temperatures.csv"
    df.to_csv(csv_path, index=False)
    print(f"Saved combined table ({len(df)} rows): {csv_path}")

    winners = compute_winners_utc(df)
    print("\n--- Daily Winners (at 10:00 UTC / 12:00 Helsinki) ---")
    for line in winners:
        print(line)

    plot_temperatures(df, winners)


if __name__ == "__main__":
    main()