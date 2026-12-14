-- trureturing-ref: 229414d4a530a347b67df88e0f61d817116c905b
import Target
import D5.S3.Combinatorics.Graph.DegreeMonotone.CaroDegreeMonotoneExtremalRefutation

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  apply D5.S3.Combinatorics.Graph.CaroDegreeMonotoneExtremalRefutation.result
  exact Or.inl h
