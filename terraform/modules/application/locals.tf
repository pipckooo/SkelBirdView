locals {
  consul_lan_rules = {
    for pair in setproduct(["lb", "web", "db"], ["tcp", "udp"]) :
    "${pair[0]}-${pair[1]}" => { sg = pair[0], protocol = pair[1] }
  }
}