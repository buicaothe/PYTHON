# jq, then the MET Norway forecast

`jq` reads JSON, applies a filter, and prints JSON. The filter is the program. `.` is the whole document, `.name` is one field, and `|` passes the result into the next filter.

The airport download is one long line, so start with a three-step document of the same shape. Save it as `met-tiny.json`.

```json
{
  "type": "Feature",
  "geometry": {"type": "Point", "coordinates": [22.2792, 60.5157, 39]},
  "properties": {
    "meta": {
      "updated_at": "2026-11-18T08:30:36Z",
      "units": {
        "air_temperature": "celsius",
        "cloud_area_fraction": "%",
        "precipitation_amount": "mm"
      }
    },
    "timeseries": [
      {
        "time": "2026-11-18T09:00:00Z",
        "data": {
          "instant": {"details": {"air_temperature": 5.7, "cloud_area_fraction": 100.0}},
          "next_1_hours": {
            "summary": {"symbol_code": "lightrain"},
            "details": {"precipitation_amount": 0.2}
          }
        }
      },
      {
        "time": "2026-11-18T10:00:00Z",
        "data": {
          "instant": {"details": {"air_temperature": 4.1, "cloud_area_fraction": 75.0}},
          "next_1_hours": {
            "summary": {"symbol_code": "cloudy"},
            "details": {"precipitation_amount": 0.0}
          }
        }
      },
      {
        "time": "2026-11-20T12:00:00Z",
        "data": {
          "instant": {"details": {"air_temperature": 2.0, "cloud_area_fraction": 40.0}}
        }
      }
    ]
  }
}
```

`properties.timeseries` is the forecast. Each step has a UTC `time`. `data.instant.details` is the weather at that time. `data.next_1_hours` is the following hour. The third step has no `next_1_hours`, which is what the real file does once the step grows from one hour to six.

## Keys, fields, and indexes

`keys` lists the names at the current level. A dotted path walks into an object. `[0]` is the first array item and `[-1]` is the last.

```bash
jq 'keys' met-tiny.json
```

```text
[
  "geometry",
  "properties",
  "type"
]
```

```bash
jq '.type' met-tiny.json
```

```text
"Feature"
```

```bash
jq '.geometry.coordinates' met-tiny.json
```

```text
[
  22.2792,
  60.5157,
  39
]
```

Those three numbers are longitude, latitude, and height in metres. The pipe takes the array and asks for its length.

```bash
jq '.properties.timeseries | length' met-tiny.json
```

```text
3
```

```bash
jq '.properties.timeseries[0].time' met-tiny.json
```

```text
"2026-11-18T09:00:00Z"
```

```bash
jq '.properties.meta.units.air_temperature' met-tiny.json
```

```text
"celsius"
```

## Walking every step

`.[]` visits each item of an array. Quotes stay in the output because the result is still JSON.

```bash
jq '.properties.timeseries[].time' met-tiny.json
```

```text
"2026-11-18T09:00:00Z"
"2026-11-18T10:00:00Z"
"2026-11-20T12:00:00Z"
```

`{time, temp: ...}` builds a new object. A missing field becomes `null`, which is what happens to the rain on the third step.

```bash
jq '.properties.timeseries[] | {
  time,
  temp: .data.instant.details.air_temperature,
  cloud: .data.instant.details.cloud_area_fraction,
  rain: .data.next_1_hours.details.precipitation_amount,
  symbol: .data.next_1_hours.summary.symbol_code
}' met-tiny.json
```

```text
{
  "time": "2026-11-18T09:00:00Z",
  "temp": 5.7,
  "cloud": 100.0,
  "rain": 0.2,
  "symbol": "lightrain"
}
{
  "time": "2026-11-18T10:00:00Z",
  "temp": 4.1,
  "cloud": 75.0,
  "rain": 0.0,
  "symbol": "cloudy"
}
{
  "time": "2026-11-20T12:00:00Z",
  "temp": 2.0,
  "cloud": 40.0,
  "rain": null,
  "symbol": null
}
```

## select

`select` keeps an item when the test is true. Put `| .time` after it to print the time instead of the whole step.

```bash
jq '.properties.timeseries[]
  | select(.data.instant.details.cloud_area_fraction == 100)
  | .time' met-tiny.json
```

```text
"2026-11-18T09:00:00Z"
```

`== null` finds the step that has no one-hour block.

```bash
jq '.properties.timeseries[] | select(.data.next_1_hours == null) | .time' met-tiny.json
```

```text
"2026-11-20T12:00:00Z"
```

## Rows of text

`-r` prints strings without quotes. `@tsv` joins an array with tabs.

```bash
jq -r '.properties.timeseries[].time' met-tiny.json
```

```text
2026-11-18T09:00:00Z
2026-11-18T10:00:00Z
2026-11-20T12:00:00Z
```

```bash
jq -r '.properties.timeseries[]
  | [.time,
     .data.instant.details.air_temperature,
     .data.instant.details.cloud_area_fraction]
  | @tsv' met-tiny.json
```

```text
2026-11-18T09:00:00Z	5.7	100.0
2026-11-18T10:00:00Z	4.1	75.0
2026-11-20T12:00:00Z	2.0	40.0
```

Square brackets around a stream collect it into one array. `add / length` is the mean of that array.

```bash
jq '[.properties.timeseries[].data.instant.details.air_temperature] | add / length' met-tiny.json
```

```text
3.9333333333333336
```

## The airport file

The same filters work on the download. From the project directory:

```bash
file=forecasts/2026-11-18_1105/met-norway.json
```

The model update time and the number of steps:

```bash
jq -r '.properties.meta.updated_at' "$file"
jq '.properties.timeseries | length' "$file"
```

```text
2026-11-18T08:30:36Z
83
```

The first and last timestamps. `.[-1]` is the last step.

```bash
jq -r '.properties.timeseries[0].time, .properties.timeseries[-1].time' "$file"
```

```text
2026-11-18T09:00:00Z
2026-11-28T06:00:00Z
```

`[:3]` keeps the first three steps, then `[]` walks those three. Temperature is °C, cloud cover is percent, and the last two columns are the next hour's precipitation in millimetres and its symbol.

```bash
jq -r '.properties.timeseries[:3][]
  | [.time,
     .data.instant.details.air_temperature,
     .data.instant.details.cloud_area_fraction,
     .data.next_1_hours.details.precipitation_amount,
     .data.next_1_hours.summary.symbol_code]
  | @tsv' "$file"
```

```text
2026-11-18T09:00:00Z	5.7	100.0	0.2	lightrain
2026-11-18T10:00:00Z	5.0	100.0	0.2	lightrain
2026-11-18T11:00:00Z	4.9	100.0	0.1	lightrain
```

Hours with rain in the next one-hour block. The brackets count them.

```bash
jq '[.properties.timeseries[]
  | select(.data.next_1_hours.details.precipitation_amount > 0)]
  | length' "$file"
```

```text
21
```

From `2026-11-20T12:00:00Z` onward the one-hour block is absent, so precipitation and the symbol are `null` if you still ask for them. There are 32 such steps. The first two:

```bash
jq -r '.properties.timeseries[]
  | select(.data.next_1_hours == null)
  | .time' "$file" | head -2
```

```text
2026-11-20T12:00:00Z
2026-11-20T18:00:00Z
```
