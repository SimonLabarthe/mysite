# exported helpers

#' compute classification metrics
#'
#' @param y      true labels (0/1)
#' @param y_hat  predicted labels (0/1)
#' @return a one-row data.frame of metrics
#' @export
do_metrics <- function(y, y_hat) {
  y     <- as.integer(y)
  y_hat <- as.integer(y_hat)
  keep  <- !is.na(y) & !is.na(y_hat)
  y     <- y[keep]
  y_hat <- y_hat[keep]
  tp <- sum(y == 1 & y_hat == 1)
  fp <- sum(y == 0 & y_hat == 1)
  fn <- sum(y == 1 & y_hat == 0)
  tn <- sum(y == 0 & y_hat == 0)
  precision <- if (tp + fp == 0) NA_real_ else tp / (tp + fp)
  recall    <- if (tp + fn == 0) NA_real_ else tp / (tp + fn)
  f1        <- if (is.na(precision) || is.na(recall) ||
                   (precision + recall) == 0) 0 else
                2 * precision * recall / (precision + recall)
  accuracy  <- (tp + tn) / length(y)
  data.frame(n = length(y), tp, fp, tn, fn,
             precision, recall, f1, accuracy)
}
