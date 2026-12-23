data "google_compute_subnetwork" "central1" {
  name = element(
    [
      for subnet in [google_compute_subnetwork.default_subnetwork[0].self_link] :
      split("/", subnet)[10]
      if split("/", subnet)[8] == "us-central1"
    ], 0
  )

  region = "us-central1"
}

data "google_compute_zones" "available" {
  region = "us-central1"
  status = "UP"
}

data "google_project" "current" {}
 