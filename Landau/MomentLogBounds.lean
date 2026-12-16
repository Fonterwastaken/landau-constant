import Landau.SpectralMoment

namespace Landau.MomentLogBounds

set_option maxHeartbeats 0

/-- Certified upper bound for the negative log at the archived radius 500/1000. -/
theorem neglog_500 : -Real.log (1 - (500 / 1000 : ℝ)^2) ≤ (287683 / 1000000 : ℝ) := by
  have h20 := Real.log_le_sub_one_of_pos (show 0 < (1000000274355041424 / 1000000000000000000 : ℝ) by norm_num)
  have h19 := SpectralMoment.log_upper_step (1000000548710158118 / 1000000000000000000 : ℝ) (1000000274355041424 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h20
  have h18 := SpectralMoment.log_upper_step (1000001097420617317 / 1000000000000000000 : ℝ) (1000000548710158118 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h19
  have h17 := SpectralMoment.log_upper_step (1000002194842438966 / 1000000000000000000 : ℝ) (1000001097420617317 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h18
  have h16 := SpectralMoment.log_upper_step (1000004389689695265 / 1000000000000000000 : ℝ) (1000002194842438966 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h17
  have h15 := SpectralMoment.log_upper_step (1000008779398659905 / 1000000000000000000 : ℝ) (1000004389689695265 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h16
  have h14 := SpectralMoment.log_upper_step (1000017558874397649 / 1000000000000000000 : ℝ) (1000008779398659905 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h15
  have h13 := SpectralMoment.log_upper_step (1000035118057109368 / 1000000000000000000 : ℝ) (1000017558874397649 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h14
  have h12 := SpectralMoment.log_upper_step (1000070237347496671 / 1000000000000000000 : ℝ) (1000035118057109368 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h13
  have h11 := SpectralMoment.log_upper_step (1000140479628278325 / 1000000000000000000 : ℝ) (1000070237347496671 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h12
  have h10 := SpectralMoment.log_upper_step (1000280978991082611 / 1000000000000000000 : ℝ) (1000140479628278325 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h11
  have h9 := SpectralMoment.log_upper_step (1000562036931358651 / 1000000000000000000 : ℝ) (1000280978991082611 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h10
  have h8 := SpectralMoment.log_upper_step (1001124389748229512 / 1000000000000000000 : ℝ) (1000562036931358651 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h9
  have h7 := SpectralMoment.log_upper_step (1002250043748764947 / 1000000000000000000 : ℝ) (1001124389748229512 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h8
  have h6 := SpectralMoment.log_upper_step (1004505150194401250 / 1000000000000000000 : ℝ) (1002250043748764947 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h7
  have h5 := SpectralMoment.log_upper_step (1009030596767076613 / 1000000000000000000 : ℝ) (1004505150194401250 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h6
  have h4 := SpectralMoment.log_upper_step (1018142745212122760 / 1000000000000000000 : ℝ) (1009030596767076613 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h5
  have h3 := SpectralMoment.log_upper_step (1036614649628077522 / 1000000000000000000 : ℝ) (1018142745212122760 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h4
  have h2 := SpectralMoment.log_upper_step (1074569931823541921 / 1000000000000000000 : ℝ) (1036614649628077522 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h3
  have h1 := SpectralMoment.log_upper_step (1154700538379251530 / 1000000000000000000 : ℝ) (1074569931823541921 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h2
  have h0 := SpectralMoment.log_upper_step ((1 - (500 / 1000 : ℝ)^2)⁻¹) (1154700538379251530 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h1
  rw [Real.log_inv] at h0
  linarith only [h0]

/-- Certified upper bound for the negative log at the archived radius 675/1000. -/
theorem neglog_675 : -Real.log (1 - (675 / 1000 : ℝ)^2) ≤ (608118 / 1000000 : ℝ) := by
  have h20 := Real.log_le_sub_one_of_pos (show 0 < (1000000579945666994 / 1000000000000000000 : ℝ) by norm_num)
  have h19 := SpectralMoment.log_upper_step (1000001159891670324 / 1000000000000000000 : ℝ) (1000000579945666994 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h20
  have h18 := SpectralMoment.log_upper_step (1000002319784685995 / 1000000000000000000 : ℝ) (1000001159891670324 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h19
  have h17 := SpectralMoment.log_upper_step (1000004639574753390 / 1000000000000000000 : ℝ) (1000002319784685995 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h18
  have h16 := SpectralMoment.log_upper_step (1000009279171032433 / 1000000000000000000 : ℝ) (1000004639574753390 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h17
  have h15 := SpectralMoment.log_upper_step (1000018558428167881 / 1000000000000000000 : ℝ) (1000009279171032433 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h16
  have h14 := SpectralMoment.log_upper_step (1000037117200751018 / 1000000000000000000 : ℝ) (1000018558428167881 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h15
  have h13 := SpectralMoment.log_upper_step (1000074235779188627 / 1000000000000000000 : ℝ) (1000037117200751018 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h14
  have h12 := SpectralMoment.log_upper_step (1000148477069328165 / 1000000000000000000 : ℝ) (1000074235779188627 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h13
  have h11 := SpectralMoment.log_upper_step (1000296976184096445 / 1000000000000000000 : ℝ) (1000148477069328165 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h12
  have h10 := SpectralMoment.log_upper_step (1000594040563046809 / 1000000000000000000 : ℝ) (1000296976184096445 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h11
  have h9 := SpectralMoment.log_upper_step (1001188434010284162 / 1000000000000000000 : ℝ) (1000594040563046809 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h10
  have h8 := SpectralMoment.log_upper_step (1002378280395965123 / 1000000000000000000 : ℝ) (1001188434010284162 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h9
  have h7 := SpectralMoment.log_upper_step (1004762217009572077 / 1000000000000000000 : ℝ) (1002378280395965123 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h8
  have h6 := SpectralMoment.log_upper_step (1009547112729990411 / 1000000000000000000 : ℝ) (1004762217009572077 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h7
  have h5 := SpectralMoment.log_upper_step (1019185372821459966 / 1000000000000000000 : ℝ) (1009547112729990411 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h6
  have h4 := SpectralMoment.log_upper_step (1038738824173218345 / 1000000000000000000 : ℝ) (1019185372821459966 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h5
  have h3 := SpectralMoment.log_upper_step (1078978344844760215 / 1000000000000000000 : ℝ) (1038738824173218345 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h4
  have h2 := SpectralMoment.log_upper_step (1164194268643938292 / 1000000000000000000 : ℝ) (1078978344844760215 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h3
  have h1 := SpectralMoment.log_upper_step (1355348295143394360 / 1000000000000000000 : ℝ) (1164194268643938292 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h2
  have h0 := SpectralMoment.log_upper_step ((1 - (675 / 1000 : ℝ)^2)⁻¹) (1355348295143394360 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h1
  rw [Real.log_inv] at h0
  linarith only [h0]

/-- Certified upper bound for the negative log at the archived radius 775/1000. -/
theorem neglog_775 : -Real.log (1 - (775 / 1000 : ℝ)^2) ≤ (917855 / 1000000 : ℝ) := by
  have h20 := Real.log_le_sub_one_of_pos (show 0 < (1000000875334601942 / 1000000000000000000 : ℝ) by norm_num)
  have h19 := SpectralMoment.log_upper_step (1000001750669970094 / 1000000000000000000 : ℝ) (1000000875334601942 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h20
  have h18 := SpectralMoment.log_upper_step (1000003501343005033 / 1000000000000000000 : ℝ) (1000001750669970094 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h19
  have h17 := SpectralMoment.log_upper_step (1000007002698269467 / 1000000000000000000 : ℝ) (1000003501343005033 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h18
  have h16 := SpectralMoment.log_upper_step (1000014005445576717 / 1000000000000000000 : ℝ) (1000007002698269467 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h17
  have h15 := SpectralMoment.log_upper_step (1000028011087305938 / 1000000000000000000 : ℝ) (1000014005445576717 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h16
  have h14 := SpectralMoment.log_upper_step (1000056022959232887 / 1000000000000000000 : ℝ) (1000028011087305938 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h15
  have h13 := SpectralMoment.log_upper_step (1000112049057037734 / 1000000000000000000 : ℝ) (1000056022959232887 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h14
  have h12 := SpectralMoment.log_upper_step (1000224110669066651 / 1000000000000000000 : ℝ) (1000112049057037734 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h13
  have h11 := SpectralMoment.log_upper_step (1000448271563725291 / 1000000000000000000 : ℝ) (1000224110669066651 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h12
  have h10 := SpectralMoment.log_upper_step (1000896744074845425 / 1000000000000000000 : ℝ) (1000448271563725291 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h11
  have h9 := SpectralMoment.log_upper_step (1001794292299626619 / 1000000000000000000 : ℝ) (1000896744074845425 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h10
  have h8 := SpectralMoment.log_upper_step (1003591804084109737 / 1000000000000000000 : ℝ) (1001794292299626619 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h9
  have h7 := SpectralMoment.log_upper_step (1007196509224798101 / 1000000000000000000 : ℝ) (1003591804084109737 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h8
  have h6 := SpectralMoment.log_upper_step (1014444808194618805 / 1000000000000000000 : ℝ) (1007196509224798101 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h7
  have h5 := SpectralMoment.log_upper_step (1029098268873016935 / 1000000000000000000 : ℝ) (1014444808194618805 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h6
  have h4 := SpectralMoment.log_upper_step (1059043246997440256 / 1000000000000000000 : ℝ) (1029098268873016935 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h5
  have h3 := SpectralMoment.log_upper_step (1121572599010881248 / 1000000000000000000 : ℝ) (1059043246997440256 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h4
  have h2 := SpectralMoment.log_upper_step (1257925094852023018 / 1000000000000000000 : ℝ) (1121572599010881248 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h3
  have h1 := SpectralMoment.log_upper_step (1582375544258471105 / 1000000000000000000 : ℝ) (1257925094852023018 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h2
  have h0 := SpectralMoment.log_upper_step ((1 - (775 / 1000 : ℝ)^2)⁻¹) (1582375544258471105 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h1
  rw [Real.log_inv] at h0
  linarith only [h0]

/-- Certified upper bound for the negative log at the archived radius 825/1000. -/
theorem neglog_825 : -Real.log (1 - (825 / 1000 : ℝ)^2) ≤ (1141390 / 1000000 : ℝ) := by
  have h20 := Real.log_le_sub_one_of_pos (show 0 < (1000001088514270052 / 1000000000000000000 : ℝ) by norm_num)
  have h19 := SpectralMoment.log_upper_step (1000002177029724967 / 1000000000000000000 : ℝ) (1000001088514270052 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h20
  have h18 := SpectralMoment.log_upper_step (1000004354064189391 / 1000000000000000000 : ℝ) (1000002177029724967 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h19
  have h17 := SpectralMoment.log_upper_step (1000008708147336656 / 1000000000000000000 : ℝ) (1000004354064189391 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h18
  have h16 := SpectralMoment.log_upper_step (1000017416370505142 / 1000000000000000000 : ℝ) (1000008708147336656 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h17
  have h15 := SpectralMoment.log_upper_step (1000034833044340245 / 1000000000000000000 : ℝ) (1000017416370505142 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h16
  have h14 := SpectralMoment.log_upper_step (1000069667302021468 / 1000000000000000000 : ℝ) (1000034833044340245 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h15
  have h13 := SpectralMoment.log_upper_step (1000139339457575905 / 1000000000000000000 : ℝ) (1000069667302021468 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h14
  have h12 := SpectralMoment.log_upper_step (1000278698330636247 / 1000000000000000000 : ℝ) (1000139339457575905 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h13
  have h11 := SpectralMoment.log_upper_step (1000557474334031992 / 1000000000000000000 : ℝ) (1000278698330636247 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h12
  have h10 := SpectralMoment.log_upper_step (1001115259445697087 / 1000000000000000000 : ℝ) (1000557474334031992 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h11
  have h9 := SpectralMoment.log_upper_step (1002231762695025390 / 1000000000000000000 : ℝ) (1001115259445697087 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h10
  have h8 := SpectralMoment.log_upper_step (1004468506154777685 / 1000000000000000000 : ℝ) (1002231762695025390 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h9
  have h7 := SpectralMoment.log_upper_step (1008956979856810656 / 1000000000000000000 : ℝ) (1004468506154777685 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h8
  have h6 := SpectralMoment.log_upper_step (1017994187201776622 / 1000000000000000000 : ℝ) (1008956979856810656 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h7
  have h5 := SpectralMoment.log_upper_step (1036312165176605824 / 1000000000000000000 : ℝ) (1017994187201776622 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h6
  have h4 := SpectralMoment.log_upper_step (1073942903693024752 / 1000000000000000000 : ℝ) (1036312165176605824 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h5
  have h3 := SpectralMoment.log_upper_step (1153353360392605437 / 1000000000000000000 : ℝ) (1073942903693024752 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h4
  have h2 := SpectralMoment.log_upper_step (1330223973928915198 / 1000000000000000000 : ℝ) (1153353360392605437 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h3
  have h1 := SpectralMoment.log_upper_step (1769495820815235260 / 1000000000000000000 : ℝ) (1330223973928915198 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h2
  have h0 := SpectralMoment.log_upper_step ((1 - (825 / 1000 : ℝ)^2)⁻¹) (1769495820815235260 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h1
  rw [Real.log_inv] at h0
  linarith only [h0]

/-- Certified upper bound for the negative log at the archived radius 850/1000. -/
theorem neglog_850 : -Real.log (1 - (850 / 1000 : ℝ)^2) ≤ (1281936 / 1000000 : ℝ) := by
  have h20 := Real.log_le_sub_one_of_pos (show 0 < (1000001222548608217 / 1000000000000000000 : ℝ) by norm_num)
  have h19 := SpectralMoment.log_upper_step (1000002445098711059 / 1000000000000000000 : ℝ) (1000001222548608217 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h20
  have h18 := SpectralMoment.log_upper_step (1000004890203400624 / 1000000000000000000 : ℝ) (1000002445098711059 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h19
  have h17 := SpectralMoment.log_upper_step (1000009780430715337 / 1000000000000000000 : ℝ) (1000004890203400624 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h18
  have h16 := SpectralMoment.log_upper_step (1000019560957087497 / 1000000000000000000 : ℝ) (1000009780430715337 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h17
  have h15 := SpectralMoment.log_upper_step (1000039122296806035 / 1000000000000000000 : ℝ) (1000019560957087497 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h16
  have h14 := SpectralMoment.log_upper_step (1000078246124166176 / 1000000000000000000 : ℝ) (1000039122296806035 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h15
  have h13 := SpectralMoment.log_upper_step (1000156498370788299 / 1000000000000000000 : ℝ) (1000078246124166176 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h14
  have h12 := SpectralMoment.log_upper_step (1000313021233316657 / 1000000000000000000 : ℝ) (1000156498370788299 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h13
  have h11 := SpectralMoment.log_upper_step (1000626140448925820 / 1000000000000000000 : ℝ) (1000313021233316657 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h12
  have h10 := SpectralMoment.log_upper_step (1001252672949713420 / 1000000000000000000 : ℝ) (1000626140448925820 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h11
  have h9 := SpectralMoment.log_upper_step (1002506915088945783 / 1000000000000000000 : ℝ) (1001252672949713420 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h10
  have h8 := SpectralMoment.log_upper_step (1005020114801154749 / 1000000000000000000 : ℝ) (1002506915088945783 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h9
  have h7 := SpectralMoment.log_upper_step (1010065431154926270 / 1000000000000000000 : ℝ) (1005020114801154749 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h8
  have h6 := SpectralMoment.log_upper_step (1020232175214187099 / 1000000000000000000 : ℝ) (1010065431154926270 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h7
  have h5 := SpectralMoment.log_upper_step (1040873691342271763 / 1000000000000000000 : ℝ) (1020232175214187099 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h6
  have h4 := SpectralMoment.log_upper_step (1083418041328486827 / 1000000000000000000 : ℝ) (1040873691342271763 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h5
  have h3 := SpectralMoment.log_upper_step (1173794652276054790 / 1000000000000000000 : ℝ) (1083418041328486827 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h4
  have h2 := SpectralMoment.log_upper_step (1377793885711864375 / 1000000000000000000 : ℝ) (1173794652276054790 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h3
  have h1 := SpectralMoment.log_upper_step (1898315991504997991 / 1000000000000000000 : ℝ) (1377793885711864375 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h2
  have h0 := SpectralMoment.log_upper_step ((1 - (850 / 1000 : ℝ)^2)⁻¹) (1898315991504997991 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h1
  rw [Real.log_inv] at h0
  linarith only [h0]

/-- Certified upper bound for the negative log at the archived radius 875/1000. -/
theorem neglog_875 : -Real.log (1 - (875 / 1000 : ℝ)^2) ≤ (1450834 / 1000000 : ℝ) := by
  have h20 := Real.log_le_sub_one_of_pos (show 0 < (1000001383623014413 / 1000000000000000000 : ℝ) by norm_num)
  have h19 := SpectralMoment.log_upper_step (1000002767247943238 / 1000000000000000000 : ℝ) (1000001383623014413 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h20
  have h18 := SpectralMoment.log_upper_step (1000005534503544136 / 1000000000000000000 : ℝ) (1000002767247943238 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h19
  have h17 := SpectralMoment.log_upper_step (1000011069037719000 / 1000000000000000000 : ℝ) (1000005534503544136 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h18
  have h16 := SpectralMoment.log_upper_step (1000022138197961595 / 1000000000000000000 : ℝ) (1000011069037719000 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h17
  have h15 := SpectralMoment.log_upper_step (1000044276886022997 / 1000000000000000000 : ℝ) (1000022138197961595 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h16
  have h14 := SpectralMoment.log_upper_step (1000088555732488629 / 1000000000000000000 : ℝ) (1000044276886022997 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h15
  have h13 := SpectralMoment.log_upper_step (1000177119307095013 / 1000000000000000000 : ℝ) (1000088555732488629 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h14
  have h12 := SpectralMoment.log_upper_step (1000354269985438970 / 1000000000000000000 : ℝ) (1000177119307095013 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h13
  have h11 := SpectralMoment.log_upper_step (1000708665478100522 / 1000000000000000000 : ℝ) (1000354269985438970 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h12
  have h10 := SpectralMoment.log_upper_step (1001417833162960895 / 1000000000000000000 : ℝ) (1000708665478100522 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h11
  have h9 := SpectralMoment.log_upper_step (1002837676576799781 / 1000000000000000000 : ℝ) (1001417833162960895 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h10
  have h8 := SpectralMoment.log_upper_step (1005683405561954079 / 1000000000000000000 : ℝ) (1002837676576799781 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h9
  have h7 := SpectralMoment.log_upper_step (1011399112222689807 / 1000000000000000000 : ℝ) (1005683405561954079 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h8
  have h6 := SpectralMoment.log_upper_step (1022928164204845089 / 1000000000000000000 : ℝ) (1011399112222689807 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h7
  have h5 := SpectralMoment.log_upper_step (1046382029123494517 / 1000000000000000000 : ℝ) (1022928164204845089 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h6
  have h4 := SpectralMoment.log_upper_step (1094915350872601726 / 1000000000000000000 : ℝ) (1046382029123494517 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h5
  have h3 := SpectralMoment.log_upper_step (1198839625576472549 / 1000000000000000000 : ℝ) (1094915350872601726 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h4
  have h2 := SpectralMoment.log_upper_step (1437216447852336892 / 1000000000000000000 : ℝ) (1198839625576472549 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h3
  have h1 := SpectralMoment.log_upper_step (2065591117977289006 / 1000000000000000000 : ℝ) (1437216447852336892 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h2
  have h0 := SpectralMoment.log_upper_step ((1 - (875 / 1000 : ℝ)^2)⁻¹) (2065591117977289006 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h1
  rw [Real.log_inv] at h0
  linarith only [h0]

/-- Certified upper bound for the negative log at the archived radius 900/1000. -/
theorem neglog_900 : -Real.log (1 - (900 / 1000 : ℝ)^2) ≤ (1660733 / 1000000 : ℝ) := by
  have h20 := Real.log_le_sub_one_of_pos (show 0 < (1000001583797952608 / 1000000000000000000 : ℝ) by norm_num)
  have h19 := SpectralMoment.log_upper_step (1000003167598413631 / 1000000000000000000 : ℝ) (1000001583797952608 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h20
  have h18 := SpectralMoment.log_upper_step (1000006335206860940 / 1000000000000000000 : ℝ) (1000003167598413631 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h19
  have h17 := SpectralMoment.log_upper_step (1000012670453856725 / 1000000000000000000 : ℝ) (1000006335206860940 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h18
  have h16 := SpectralMoment.log_upper_step (1000025341068253849 / 1000000000000000000 : ℝ) (1000012670453856725 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h17
  have h15 := SpectralMoment.log_upper_step (1000050682778677438 / 1000000000000000000 : ℝ) (1000025341068253849 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h16
  have h14 := SpectralMoment.log_upper_step (1000101368126098930 / 1000000000000000000 : ℝ) (1000050682778677438 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h15
  have h13 := SpectralMoment.log_upper_step (1000202746527694847 / 1000000000000000000 : ℝ) (1000101368126098930 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h14
  have h12 := SpectralMoment.log_upper_step (1000405534161544186 / 1000000000000000000 : ℝ) (1000202746527694847 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h13
  have h11 := SpectralMoment.log_upper_step (1000811232781044550 / 1000000000000000000 : ℝ) (1000405534161544186 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h12
  have h10 := SpectralMoment.log_upper_step (1001623123660714140 / 1000000000000000000 : ℝ) (1000811232781044550 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h11
  have h9 := SpectralMoment.log_upper_step (1003248881851846249 / 1000000000000000000 : ℝ) (1001623123660714140 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h10
  have h8 := SpectralMoment.log_upper_step (1006508318936979753 / 1000000000000000000 : ℝ) (1003248881851846249 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h9
  have h7 := SpectralMoment.log_upper_step (1013058996089344954 / 1000000000000000000 : ℝ) (1006508318936979753 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h8
  have h6 := SpectralMoment.log_upper_step (1026288529557551433 / 1000000000000000000 : ℝ) (1013058996089344954 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h7
  have h5 := SpectralMoment.log_upper_step (1053268145901401121 / 1000000000000000000 : ℝ) (1026288529557551433 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h6
  have h4 := SpectralMoment.log_upper_step (1109373787170575198 / 1000000000000000000 : ℝ) (1053268145901401121 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h5
  have h3 := SpectralMoment.log_upper_step (1230710199661184675 / 1000000000000000000 : ℝ) (1109373787170575198 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h4
  have h2 := SpectralMoment.log_upper_step (1514647595550073047 / 1000000000000000000 : ℝ) (1230710199661184675 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h3
  have h1 := SpectralMoment.log_upper_step (2294157338705617660 / 1000000000000000000 : ℝ) (1514647595550073047 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h2
  have h0 := SpectralMoment.log_upper_step ((1 - (900 / 1000 : ℝ)^2)⁻¹) (2294157338705617660 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h1
  rw [Real.log_inv] at h0
  linarith only [h0]

/-- Certified upper bound for the negative log at the archived radius 925/1000. -/
theorem neglog_925 : -Real.log (1 - (925 / 1000 : ℝ)^2) ≤ (1935343 / 1000000 : ℝ) := by
  have h20 := Real.log_le_sub_one_of_pos (show 0 < (1000001845686897014 / 1000000000000000000 : ℝ) by norm_num)
  have h19 := SpectralMoment.log_upper_step (1000003691377200588 / 1000000000000000000 : ℝ) (1000001845686897014 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h20
  have h18 := SpectralMoment.log_upper_step (1000007382768027440 / 1000000000000000000 : ℝ) (1000003691377200588 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h19
  have h17 := SpectralMoment.log_upper_step (1000014765590560142 / 1000000000000000000 : ℝ) (1000007382768027440 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h18
  have h16 := SpectralMoment.log_upper_step (1000029531399142947 / 1000000000000000000 : ℝ) (1000014765590560142 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h17
  have h15 := SpectralMoment.log_upper_step (1000059063670389429 / 1000000000000000000 : ℝ) (1000029531399142947 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h16
  have h14 := SpectralMoment.log_upper_step (1000118130829296016 / 1000000000000000000 : ℝ) (1000059063670389429 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h15
  have h13 := SpectralMoment.log_upper_step (1000236275613484862 / 1000000000000000000 : ℝ) (1000118130829296016 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h14
  have h12 := SpectralMoment.log_upper_step (1000472607053135250 / 1000000000000000000 : ℝ) (1000236275613484862 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h13
  have h11 := SpectralMoment.log_upper_step (1000945437463697173 / 1000000000000000000 : ℝ) (1000472607053135250 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h12
  have h10 := SpectralMoment.log_upper_step (1001891768779392108 / 1000000000000000000 : ℝ) (1000945437463697173 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h11
  have h9 := SpectralMoment.log_upper_step (1003787116347898898 / 1000000000000000000 : ℝ) (1001891768779392108 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h10
  have h8 := SpectralMoment.log_upper_step (1007588574946030318 / 1000000000000000000 : ℝ) (1003787116347898898 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h9
  have h7 := SpectralMoment.log_upper_step (1015234736361772154 / 1000000000000000000 : ℝ) (1007588574946030318 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h8
  have h6 := SpectralMoment.log_upper_step (1030701569915557009 / 1000000000000000000 : ℝ) (1015234736361772154 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h7
  have h5 := SpectralMoment.log_upper_step (1062345726226393853 / 1000000000000000000 : ℝ) (1030701569915557009 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h6
  have h4 := SpectralMoment.log_upper_step (1128578442031484159 / 1000000000000000000 : ℝ) (1062345726226393853 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h5
  have h3 := SpectralMoment.log_upper_step (1273689299818212050 / 1000000000000000000 : ℝ) (1128578442031484159 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h4
  have h2 := SpectralMoment.log_upper_step (1622284432471407264 / 1000000000000000000 : ℝ) (1273689299818212050 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h3
  have h1 := SpectralMoment.log_upper_step (2631806779839075954 / 1000000000000000000 : ℝ) (1622284432471407264 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h2
  have h0 := SpectralMoment.log_upper_step ((1 - (925 / 1000 : ℝ)^2)⁻¹) (2631806779839075954 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h1
  rw [Real.log_inv] at h0
  linarith only [h0]

/-- Certified upper bound for the negative log at the archived radius 950/1000. -/
theorem neglog_950 : -Real.log (1 - (950 / 1000 : ℝ)^2) ≤ (2327906 / 1000000 : ℝ) := by
  have h20 := Real.log_le_sub_one_of_pos (show 0 < (1000002220063672089 / 1000000000000000000 : ℝ) by norm_num)
  have h19 := SpectralMoment.log_upper_step (1000004440132272860 / 1000000000000000000 : ℝ) (1000002220063672089 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h20
  have h18 := SpectralMoment.log_upper_step (1000008880284260494 / 1000000000000000000 : ℝ) (1000004440132272860 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h19
  have h17 := SpectralMoment.log_upper_step (1000017760647380436 / 1000000000000000000 : ℝ) (1000008880284260494 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h18
  have h16 := SpectralMoment.log_upper_step (1000035521610201467 / 1000000000000000000 : ℝ) (1000017760647380436 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h17
  have h15 := SpectralMoment.log_upper_step (1000071044482187724 / 1000000000000000000 : ℝ) (1000035521610201467 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h16
  have h14 := SpectralMoment.log_upper_step (1000142094011693897 / 1000000000000000000 : ℝ) (1000071044482187724 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h15
  have h13 := SpectralMoment.log_upper_step (1000284208214095953 / 1000000000000000000 : ℝ) (1000142094011693897 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h14
  have h12 := SpectralMoment.log_upper_step (1000568497202500864 / 1000000000000000000 : ℝ) (1000284208214095953 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h13
  have h11 := SpectralMoment.log_upper_step (1001137317594070979 / 1000000000000000000 : ℝ) (1000568497202500864 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h12
  have h10 := SpectralMoment.log_upper_step (1002275928679451740 / 1000000000000000000 : ℝ) (1001137317594070979 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h11
  have h9 := SpectralMoment.log_upper_step (1004557037210257430 / 1000000000000000000 : ℝ) (1002275928679451740 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h10
  have h8 := SpectralMoment.log_upper_step (1009134841008650530 / 1000000000000000000 : ℝ) (1004557037210257430 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h9
  have h7 := SpectralMoment.log_upper_step (1018353127337554383 / 1000000000000000000 : ℝ) (1009134841008650530 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h8
  have h6 := SpectralMoment.log_upper_step (1037043091958177251 / 1000000000000000000 : ℝ) (1018353127337554383 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h7
  have h5 := SpectralMoment.log_upper_step (1075458374578176477 / 1000000000000000000 : ℝ) (1037043091958177251 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h6
  have h4 := SpectralMoment.log_upper_step (1156610715450333342 / 1000000000000000000 : ℝ) (1075458374578176477 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h5
  have h3 := SpectralMoment.log_upper_step (1337748347094531962 / 1000000000000000000 : ℝ) (1156610715450333342 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h4
  have h2 := SpectralMoment.log_upper_step (1789570640154152359 / 1000000000000000000 : ℝ) (1337748347094531962 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h3
  have h1 := SpectralMoment.log_upper_step (3202563076101742670 / 1000000000000000000 : ℝ) (1789570640154152359 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h2
  have h0 := SpectralMoment.log_upper_step ((1 - (950 / 1000 : ℝ)^2)⁻¹) (3202563076101742670 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h1
  rw [Real.log_inv] at h0
  linarith only [h0]

/-- Certified upper bound for the negative log at the archived radius 975/1000. -/
theorem neglog_975 : -Real.log (1 - (975 / 1000 : ℝ)^2) ≤ (3008316 / 1000000 : ℝ) := by
  have h20 := Real.log_le_sub_one_of_pos (show 0 < (1000002868953105079 / 1000000000000000000 : ℝ) by norm_num)
  have h19 := SpectralMoment.log_upper_step (1000005737914441049 / 1000000000000000000 : ℝ) (1000002868953105079 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h20
  have h18 := SpectralMoment.log_upper_step (1000011475861805759 / 1000000000000000000 : ℝ) (1000005737914441049 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h19
  have h17 := SpectralMoment.log_upper_step (1000022951855306922 / 1000000000000000000 : ℝ) (1000011475861805759 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h18
  have h16 := SpectralMoment.log_upper_step (1000045904237401506 / 1000000000000000000 : ℝ) (1000022951855306922 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h17
  have h15 := SpectralMoment.log_upper_step (1000091810582002023 / 1000000000000000000 : ℝ) (1000045904237401506 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h16
  have h14 := SpectralMoment.log_upper_step (1000183629593187012 / 1000000000000000000 : ℝ) (1000091810582002023 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h15
  have h13 := SpectralMoment.log_upper_step (1000367292906201518 / 1000000000000000000 : ℝ) (1000183629593187012 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h14
  have h12 := SpectralMoment.log_upper_step (1000734720716481980 / 1000000000000000000 : ℝ) (1000367292906201518 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h13
  have h11 := SpectralMoment.log_upper_step (1001469981247495186 / 1000000000000000000 : ℝ) (1000734720716481980 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h12
  have h10 := SpectralMoment.log_upper_step (1002942123339858359 / 1000000000000000000 : ℝ) (1001469981247495186 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h11
  have h9 := SpectralMoment.log_upper_step (1005892902769463656 / 1000000000000000000 : ℝ) (1002942123339858359 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h10
  have h8 := SpectralMoment.log_upper_step (1011820531841977664 / 1000000000000000000 : ℝ) (1005892902769463656 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h9
  have h7 := SpectralMoment.log_upper_step (1023780788656982534 / 1000000000000000000 : ℝ) (1011820531841977664 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h8
  have h6 := SpectralMoment.log_upper_step (1048127103223113136 / 1000000000000000000 : ℝ) (1023780788656982534 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h7
  have h5 := SpectralMoment.log_upper_step (1098570424510874457 / 1000000000000000000 : ℝ) (1048127103223113136 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h6
  have h4 := SpectralMoment.log_upper_step (1206856977610002912 / 1000000000000000000 : ℝ) (1098570424510874457 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h5
  have h3 := SpectralMoment.log_upper_step (1456503764405951068 / 1000000000000000000 : ℝ) (1206856977610002912 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h4
  have h2 := SpectralMoment.log_upper_step (2121403215728706211 / 1000000000000000000 : ℝ) (1456503764405951068 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h3
  have h1 := SpectralMoment.log_upper_step (4500351603704095621 / 1000000000000000000 : ℝ) (2121403215728706211 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h2
  have h0 := SpectralMoment.log_upper_step ((1 - (975 / 1000 : ℝ)^2)⁻¹) (4500351603704095621 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h1
  rw [Real.log_inv] at h0
  linarith only [h0]

/-- Certified upper bound for the negative log at the archived radius 990/1000. -/
theorem neglog_990 : -Real.log (1 - (990 / 1000 : ℝ)^2) ≤ (3917043 / 1000000 : ℝ) := by
  have h20 := Real.log_le_sub_one_of_pos (show 0 < (1000003735583175139 / 1000000000000000000 : ℝ) by norm_num)
  have h19 := SpectralMoment.log_upper_step (1000007471180304858 / 1000000000000000000 : ℝ) (1000003735583175139 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h20
  have h18 := SpectralMoment.log_upper_step (1000014942416428250 / 1000000000000000000 : ℝ) (1000007471180304858 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h19
  have h17 := SpectralMoment.log_upper_step (1000029885056132308 / 1000000000000000000 : ℝ) (1000014942416428250 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h18
  have h16 := SpectralMoment.log_upper_step (1000059771005381195 / 1000000000000000000 : ℝ) (1000029885056132308 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h17
  have h15 := SpectralMoment.log_upper_step (1000119545583335474 / 1000000000000000000 : ℝ) (1000059771005381195 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h16
  have h14 := SpectralMoment.log_upper_step (1000239105457817442 / 1000000000000000000 : ℝ) (1000119545583335474 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h15
  have h13 := SpectralMoment.log_upper_step (1000478268087054841 / 1000000000000000000 : ℝ) (1000239105457817442 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h14
  have h12 := SpectralMoment.log_upper_step (1000956764914472776 / 1000000000000000000 : ℝ) (1000478268087054841 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h13
  have h11 := SpectralMoment.log_upper_step (1001914445228047118 / 1000000000000000000 : ℝ) (1000956764914472776 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h12
  have h10 := SpectralMoment.log_upper_step (1003832555556625427 / 1000000000000000000 : ℝ) (1001914445228047118 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h11
  have h9 := SpectralMoment.log_upper_step (1007679799595345474 / 1000000000000000000 : ℝ) (1003832555556625427 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h10
  have h8 := SpectralMoment.log_upper_step (1015418578512515615 / 1000000000000000000 : ℝ) (1007679799595345474 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h9
  have h7 := SpectralMoment.log_upper_step (1031074889588377837 / 1000000000000000000 : ℝ) (1015418578512515615 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h8
  have h6 := SpectralMoment.log_upper_step (1063115427939685546 / 1000000000000000000 : ℝ) (1031074889588377837 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h7
  have h5 := SpectralMoment.log_upper_step (1130214413123380729 / 1000000000000000000 : ℝ) (1063115427939685546 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h6
  have h4 := SpectralMoment.log_upper_step (1277384619631827924 / 1000000000000000000 : ℝ) (1130214413123380729 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h5
  have h3 := SpectralMoment.log_upper_step (1631711466471949703 / 1000000000000000000 : ℝ) (1277384619631827924 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h4
  have h2 := SpectralMoment.log_upper_step (2662482309816040639 / 1000000000000000000 : ℝ) (1631711466471949703 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h3
  have h1 := SpectralMoment.log_upper_step (7088812050083359008 / 1000000000000000000 : ℝ) (2662482309816040639 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h2
  have h0 := SpectralMoment.log_upper_step ((1 - (990 / 1000 : ℝ)^2)⁻¹) (7088812050083359008 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h1
  rw [Real.log_inv] at h0
  linarith only [h0]

/-- Certified upper bound for the negative log at the archived radius 995/1000. -/
theorem neglog_995 : -Real.log (1 - (995 / 1000 : ℝ)^2) ≤ (4607684 / 1000000 : ℝ) := by
  have h20 := Real.log_le_sub_one_of_pos (show 0 < (1000004394229354655 / 1000000000000000000 : ℝ) by norm_num)
  have h19 := SpectralMoment.log_upper_step (1000008788478018561 / 1000000000000000000 : ℝ) (1000004394229354655 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h20
  have h18 := SpectralMoment.log_upper_step (1000017577033274466 / 1000000000000000000 : ℝ) (1000008788478018561 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h19
  have h17 := SpectralMoment.log_upper_step (1000035154375501029 / 1000000000000000000 : ℝ) (1000017577033274466 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h18
  have h16 := SpectralMoment.log_upper_step (1000070309986832173 / 1000000000000000000 : ℝ) (1000035154375501029 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h17
  have h15 := SpectralMoment.log_upper_step (1000140624917158593 / 1000000000000000000 : ℝ) (1000070309986832173 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h16
  have h14 := SpectralMoment.log_upper_step (1000281269609684510 / 1000000000000000000 : ℝ) (1000140624917158593 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h15
  have h13 := SpectralMoment.log_upper_step (1000562618331962351 / 1000000000000000000 : ℝ) (1000281269609684510 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h14
  have h12 := SpectralMoment.log_upper_step (1001125553203312162 / 1000000000000000000 : ℝ) (1000562618331962351 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h13
  have h11 := SpectralMoment.log_upper_step (1002252373276637810 / 1000000000000000000 : ℝ) (1001125553203312162 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h12
  have h10 := SpectralMoment.log_upper_step (1004509819738652932 / 1000000000000000000 : ℝ) (1002252373276637810 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h11
  have h9 := SpectralMoment.log_upper_step (1009039977951381006 / 1000000000000000000 : ℝ) (1004509819738652932 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h10
  have h8 := SpectralMoment.log_upper_step (1018161677104123466 / 1000000000000000000 : ℝ) (1009039977951381006 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h9
  have h7 := SpectralMoment.log_upper_step (1036653200723481373 / 1000000000000000000 : ℝ) (1018161677104123466 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h8
  have h6 := SpectralMoment.log_upper_step (1074649858570238560 / 1000000000000000000 : ℝ) (1036653200723481373 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h7
  have h5 := SpectralMoment.log_upper_step (1154872318525033739 / 1000000000000000000 : ℝ) (1074649858570238560 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h6
  have h4 := SpectralMoment.log_upper_step (1333730072095386986 / 1000000000000000000 : ℝ) (1154872318525033739 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h5
  have h3 := SpectralMoment.log_upper_step (1778835905211566167 / 1000000000000000000 : ℝ) (1333730072095386986 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h4
  have h2 := SpectralMoment.log_upper_step (3164257177669852012 / 1000000000000000000 : ℝ) (1778835905211566167 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h3
  have h1 := SpectralMoment.log_upper_step (10012523486435177402 / 1000000000000000000 : ℝ) (3164257177669852012 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h2
  have h0 := SpectralMoment.log_upper_step ((1 - (995 / 1000 : ℝ)^2)⁻¹) (10012523486435177402 / 1000000000000000000 : ℝ) _
    (by norm_num) (by norm_num) (by norm_num) h1
  rw [Real.log_inv] at h0
  linarith only [h0]

end Landau.MomentLogBounds
