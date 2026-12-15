-- trureturing-ref: 0ba2b066b3ebdc64478e7d7e640dd23b0c34ebff
import Target
import D5.S3.Combinatorics.SetFamilies.CrossTwoUnionProduct

open D5.S3.Combinatorics.SetFamilies.CrossTwoUnionProduct in
theorem wishpool_solution : wishpool_target_prop := by
  intro n hn F G H h
  simpa [sharpProductLimit, hn, Nat.not_lt.mpr hn] using exact_product_bound F G H h
