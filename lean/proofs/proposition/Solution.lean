-- trureturing-ref: 5c944556f920f3b2806b458e82866ad0544e7b5b
import Target
import D5.S1.Words.Compositions.ConstantBlocksDistinctRunSums

theorem wishpool_solution : wishpool_target_prop :=
  fun n => D5.S1.Words.Compositions.ConstantBlocksDistinctRunSums.card_constantBlocks_eq_distinctRunSums n
