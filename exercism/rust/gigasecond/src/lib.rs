use time::{Duration, PlainDateTime};

// Returns a DateTime one billion seconds after start.
pub fn after(start: PlainDateTime) -> PlainDateTime {
    start.checked_add(Duration::seconds(1_000_000_000)).unwrap()
}
