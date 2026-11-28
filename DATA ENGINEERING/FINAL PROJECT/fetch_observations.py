import urllib.request
from pathlib import Path

STATION_ID = "101065"  # Turku Airport

# Khung thời gian UTC bao phủ đủ các ngày dự báo (27/11 -> 30/11)
START_TIME = "2026-11-27T00:00:00Z"
END_TIME = "2026-11-30T23:00:00Z"

URL = (
    f"https://opendata.fmi.fi/wfs?service=WFS&version=2.0.0"
    f"&request=getFeature"
    f"&storedquery_id=fmi::observations::weather::simple"
    f"&fmisid={STATION_ID}"
    f"&parameters=t2m"
    f"&timestep=60"
    f"&starttime={START_TIME}"
    f"&endtime={END_TIME}"
)

def main():
    out_dir = Path(__file__).parent / "data" / "raw"
    out_dir.mkdir(parents=True, exist_ok=True)

    filepath = out_dir / f"fmi_observation_{STATION_ID}.xml"
    urllib.request.urlretrieve(URL, filepath)
    print(f"Saved: {filepath}")

if __name__ == "__main__":
    main()