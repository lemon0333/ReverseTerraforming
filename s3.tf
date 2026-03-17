
resource "aws_s3_bucket" "eficar_common_assets" {
  bucket         = "eficar-common-assets"
 }

resource "aws_s3_bucket" "eficar_estimate_file_tmp_bucket" {
  bucket         = "eficar-estimate-file-tmp-bucket"
 }

resource "aws_s3_bucket" "eficar_estimate_image_tmp_bucket" {
  bucket         = "eficar-estimate-image-tmp-bucket"

}

resource "aws_s3_bucket" "eficar_grafana_bucket" {
  bucket         = "eficar-grafana-bucket"
}

resource "aws_s3_bucket" "efichub_image" {
  bucket         = "efichub-image"
}

resource "aws_s3_bucket" "eficlens_bucket" {
  bucket         = "eficlens-bucket"
}

