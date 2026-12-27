if {[get_collection_size [get_ports {CLOCK_50}]] > 0} {
  create_clock -name CLOCK_50 -period 20.000 [get_ports {CLOCK_50}]
}
derive_clock_uncertainty
# Human-operated asynchronous I/O; external input/output delays are not specified.
# Ex3 intentionally uses ~KEY[0] as a manual clock; no 50 MHz Fmax claim for Ex3.
