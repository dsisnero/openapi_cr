require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./../../../../../../../base_request_builder"
require "./microsoftGraphAbs/microsoft_graph_abs_request_builder"
require "./microsoftGraphAccrint/microsoft_graph_accr_int_request_builder"
require "./microsoftGraphAccrintm/microsoft_graph_accr_int_m_request_builder"
require "./microsoftGraphAcos/microsoft_graph_acos_request_builder"
require "./microsoftGraphAcosh/microsoft_graph_acosh_request_builder"
require "./microsoftGraphAcot/microsoft_graph_acot_request_builder"
require "./microsoftGraphAcoth/microsoft_graph_acoth_request_builder"
require "./microsoftGraphAmordegrc/microsoft_graph_amor_degrc_request_builder"
require "./microsoftGraphAmorlinc/microsoft_graph_amor_linc_request_builder"
require "./microsoftGraphAnd/microsoft_graph_and_request_builder"
require "./microsoftGraphArabic/microsoft_graph_arabic_request_builder"
require "./microsoftGraphAreas/microsoft_graph_areas_request_builder"
require "./microsoftGraphAsc/microsoft_graph_asc_request_builder"
require "./microsoftGraphAsin/microsoft_graph_asin_request_builder"
require "./microsoftGraphAsinh/microsoft_graph_asinh_request_builder"
require "./microsoftGraphAtan/microsoft_graph_atan_request_builder"
require "./microsoftGraphAtan2/microsoft_graph_atan2_request_builder"
require "./microsoftGraphAtanh/microsoft_graph_atanh_request_builder"
require "./microsoftGraphAvedev/microsoft_graph_ave_dev_request_builder"
require "./microsoftGraphAverage/microsoft_graph_average_request_builder"
require "./microsoftGraphAveragea/microsoft_graph_average_a_request_builder"
require "./microsoftGraphAverageif/microsoft_graph_average_if_request_builder"
require "./microsoftGraphAverageifs/microsoft_graph_average_ifs_request_builder"
require "./microsoftGraphBahttext/microsoft_graph_baht_text_request_builder"
require "./microsoftGraphBase/microsoft_graph_base_request_builder"
require "./microsoftGraphBesseli/microsoft_graph_bessel_i_request_builder"
require "./microsoftGraphBesselj/microsoft_graph_bessel_j_request_builder"
require "./microsoftGraphBesselk/microsoft_graph_bessel_k_request_builder"
require "./microsoftGraphBessely/microsoft_graph_bessel_y_request_builder"
require "./microsoftGraphBeta_dist/microsoft_graph_beta_dist_request_builder"
require "./microsoftGraphBeta_inv/microsoft_graph_beta_inv_request_builder"
require "./microsoftGraphBin2dec/microsoft_graph_bin2_dec_request_builder"
require "./microsoftGraphBin2hex/microsoft_graph_bin2_hex_request_builder"
require "./microsoftGraphBin2oct/microsoft_graph_bin2_oct_request_builder"
require "./microsoftGraphBinom_dist/microsoft_graph_binom_dist_request_builder"
require "./microsoftGraphBinom_dist_range/microsoft_graph_binom_dist_range_request_builder"
require "./microsoftGraphBinom_inv/microsoft_graph_binom_inv_request_builder"
require "./microsoftGraphBitand/microsoft_graph_bitand_request_builder"
require "./microsoftGraphBitlshift/microsoft_graph_bitlshift_request_builder"
require "./microsoftGraphBitor/microsoft_graph_bitor_request_builder"
require "./microsoftGraphBitrshift/microsoft_graph_bitrshift_request_builder"
require "./microsoftGraphBitxor/microsoft_graph_bitxor_request_builder"
require "./microsoftGraphCeiling_math/microsoft_graph_ceiling_math_request_builder"
require "./microsoftGraphCeiling_precise/microsoft_graph_ceiling_precise_request_builder"
require "./microsoftGraphChar/microsoft_graph_char_request_builder"
require "./microsoftGraphChisq_dist/microsoft_graph_chi_sq_dist_request_builder"
require "./microsoftGraphChisq_dist_rt/microsoft_graph_chi_sq_dist_r_t_request_builder"
require "./microsoftGraphChisq_inv/microsoft_graph_chi_sq_inv_request_builder"
require "./microsoftGraphChisq_inv_rt/microsoft_graph_chi_sq_inv_r_t_request_builder"
require "./microsoftGraphChoose/microsoft_graph_choose_request_builder"
require "./microsoftGraphClean/microsoft_graph_clean_request_builder"
require "./microsoftGraphCode/microsoft_graph_code_request_builder"
require "./microsoftGraphColumns/microsoft_graph_columns_request_builder"
require "./microsoftGraphCombin/microsoft_graph_combin_request_builder"
require "./microsoftGraphCombina/microsoft_graph_combina_request_builder"
require "./microsoftGraphComplex/microsoft_graph_complex_request_builder"
require "./microsoftGraphConcatenate/microsoft_graph_concatenate_request_builder"
require "./microsoftGraphConfidence_norm/microsoft_graph_confidence_norm_request_builder"
require "./microsoftGraphConfidence_t/microsoft_graph_confidence_t_request_builder"
require "./microsoftGraphConvert/microsoft_graph_convert_request_builder"
require "./microsoftGraphCos/microsoft_graph_cos_request_builder"
require "./microsoftGraphCosh/microsoft_graph_cosh_request_builder"
require "./microsoftGraphCot/microsoft_graph_cot_request_builder"
require "./microsoftGraphCoth/microsoft_graph_coth_request_builder"
require "./../worksheets/item/tables/item/rows/microsoftGraphCount/microsoft_graph_count_request_builder"
require "./microsoftGraphCounta/microsoft_graph_count_a_request_builder"
require "./microsoftGraphCountblank/microsoft_graph_count_blank_request_builder"
require "./microsoftGraphCountif/microsoft_graph_count_if_request_builder"
require "./microsoftGraphCountifs/microsoft_graph_count_ifs_request_builder"
require "./microsoftGraphCoupdaybs/microsoft_graph_coup_day_bs_request_builder"
require "./microsoftGraphCoupdays/microsoft_graph_coup_days_request_builder"
require "./microsoftGraphCoupdaysnc/microsoft_graph_coup_days_nc_request_builder"
require "./microsoftGraphCoupncd/microsoft_graph_coup_ncd_request_builder"
require "./microsoftGraphCoupnum/microsoft_graph_coup_num_request_builder"
require "./microsoftGraphCouppcd/microsoft_graph_coup_pcd_request_builder"
require "./microsoftGraphCsc/microsoft_graph_csc_request_builder"
require "./microsoftGraphCsch/microsoft_graph_csch_request_builder"
require "./microsoftGraphCumprinc/microsoft_graph_cum_princ_request_builder"
require "./microsoftGraphCumipmt/microsoft_graph_cum_i_pmt_request_builder"
require "./microsoftGraphDate/microsoft_graph_date_request_builder"
require "./microsoftGraphDatevalue/microsoft_graph_datevalue_request_builder"
require "./microsoftGraphDaverage/microsoft_graph_daverage_request_builder"
require "./microsoftGraphDay/microsoft_graph_day_request_builder"
require "./microsoftGraphDays/microsoft_graph_days_request_builder"
require "./microsoftGraphDays360/microsoft_graph_days360_request_builder"
require "./microsoftGraphDb/microsoft_graph_db_request_builder"
require "./microsoftGraphDbcs/microsoft_graph_dbcs_request_builder"
require "./microsoftGraphDcount/microsoft_graph_dcount_request_builder"
require "./microsoftGraphDcounta/microsoft_graph_dcount_a_request_builder"
require "./microsoftGraphDdb/microsoft_graph_ddb_request_builder"
require "./microsoftGraphDec2bin/microsoft_graph_dec2_bin_request_builder"
require "./microsoftGraphDec2hex/microsoft_graph_dec2_hex_request_builder"
require "./microsoftGraphDec2oct/microsoft_graph_dec2_oct_request_builder"
require "./microsoftGraphDecimal/microsoft_graph_decimal_request_builder"
require "./microsoftGraphDegrees/microsoft_graph_degrees_request_builder"
require "./../../../../../../users/item/todo/lists/item/tasks/microsoftGraphDelta/microsoft_graph_delta_request_builder"
require "./microsoftGraphDevsq/microsoft_graph_dev_sq_request_builder"
require "./microsoftGraphDget/microsoft_graph_dget_request_builder"
require "./microsoftGraphDisc/microsoft_graph_disc_request_builder"
require "./microsoftGraphDmax/microsoft_graph_dmax_request_builder"
require "./microsoftGraphDmin/microsoft_graph_dmin_request_builder"
require "./microsoftGraphDollar/microsoft_graph_dollar_request_builder"
require "./microsoftGraphDollarde/microsoft_graph_dollar_de_request_builder"
require "./microsoftGraphDollarfr/microsoft_graph_dollar_fr_request_builder"
require "./microsoftGraphDproduct/microsoft_graph_dproduct_request_builder"
require "./microsoftGraphDstdev/microsoft_graph_dst_dev_request_builder"
require "./microsoftGraphDstdevp/microsoft_graph_dst_dev_p_request_builder"
require "./microsoftGraphDsum/microsoft_graph_dsum_request_builder"
require "./microsoftGraphDuration/microsoft_graph_duration_request_builder"
require "./microsoftGraphDvar/microsoft_graph_dvar_request_builder"
require "./microsoftGraphDvarp/microsoft_graph_dvar_p_request_builder"
require "./microsoftGraphEcma_ceiling/microsoft_graph_ecma_ceiling_request_builder"
require "./microsoftGraphEdate/microsoft_graph_edate_request_builder"
require "./microsoftGraphEffect/microsoft_graph_effect_request_builder"
require "./microsoftGraphEomonth/microsoft_graph_eo_month_request_builder"
require "./microsoftGraphErf/microsoft_graph_erf_request_builder"
require "./microsoftGraphErfc/microsoft_graph_erf_c_request_builder"
require "./microsoftGraphErfc_precise/microsoft_graph_erf_c_precise_request_builder"
require "./microsoftGraphErf_precise/microsoft_graph_erf_precise_request_builder"
require "./microsoftGraphError_type/microsoft_graph_error_type_request_builder"
require "./microsoftGraphEven/microsoft_graph_even_request_builder"
require "./microsoftGraphExact/microsoft_graph_exact_request_builder"
require "./microsoftGraphExp/microsoft_graph_exp_request_builder"
require "./microsoftGraphExpon_dist/microsoft_graph_expon_dist_request_builder"
require "./microsoftGraphF_dist/microsoft_graph_f_dist_request_builder"
require "./microsoftGraphF_dist_rt/microsoft_graph_f_dist_r_t_request_builder"
require "./microsoftGraphF_inv/microsoft_graph_f_inv_request_builder"
require "./microsoftGraphF_inv_rt/microsoft_graph_f_inv_r_t_request_builder"
require "./microsoftGraphFact/microsoft_graph_fact_request_builder"
require "./microsoftGraphFactdouble/microsoft_graph_fact_double_request_builder"
require "./microsoftGraphFalse/microsoft_graph_false_request_builder"
require "./microsoftGraphFind/microsoft_graph_find_request_builder"
require "./microsoftGraphFindb/microsoft_graph_find_b_request_builder"
require "./microsoftGraphFisher/microsoft_graph_fisher_request_builder"
require "./microsoftGraphFisherinv/microsoft_graph_fisher_inv_request_builder"
require "./microsoftGraphFixed/microsoft_graph_fixed_request_builder"
require "./microsoftGraphFloor_math/microsoft_graph_floor_math_request_builder"
require "./microsoftGraphFloor_precise/microsoft_graph_floor_precise_request_builder"
require "./microsoftGraphFv/microsoft_graph_fv_request_builder"
require "./microsoftGraphFvschedule/microsoft_graph_fvschedule_request_builder"
require "./microsoftGraphGamma/microsoft_graph_gamma_request_builder"
require "./microsoftGraphGamma_dist/microsoft_graph_gamma_dist_request_builder"
require "./microsoftGraphGamma_inv/microsoft_graph_gamma_inv_request_builder"
require "./microsoftGraphGammaln/microsoft_graph_gamma_ln_request_builder"
require "./microsoftGraphGammaln_precise/microsoft_graph_gamma_ln_precise_request_builder"
require "./microsoftGraphGauss/microsoft_graph_gauss_request_builder"
require "./microsoftGraphGcd/microsoft_graph_gcd_request_builder"
require "./microsoftGraphGestep/microsoft_graph_ge_step_request_builder"
require "./microsoftGraphGeomean/microsoft_graph_geo_mean_request_builder"
require "./microsoftGraphHarmean/microsoft_graph_har_mean_request_builder"
require "./microsoftGraphHex2bin/microsoft_graph_hex2_bin_request_builder"
require "./microsoftGraphHex2dec/microsoft_graph_hex2_dec_request_builder"
require "./microsoftGraphHex2oct/microsoft_graph_hex2_oct_request_builder"
require "./microsoftGraphHlookup/microsoft_graph_hlookup_request_builder"
require "./microsoftGraphHour/microsoft_graph_hour_request_builder"
require "./microsoftGraphHypgeom_dist/microsoft_graph_hyp_geom_dist_request_builder"
require "./microsoftGraphHyperlink/microsoft_graph_hyperlink_request_builder"
require "./microsoftGraphIf/microsoft_graph_if_request_builder"
require "./microsoftGraphImabs/microsoft_graph_im_abs_request_builder"
require "./microsoftGraphImargument/microsoft_graph_im_argument_request_builder"
require "./microsoftGraphImconjugate/microsoft_graph_im_conjugate_request_builder"
require "./microsoftGraphImcos/microsoft_graph_im_cos_request_builder"
require "./microsoftGraphImcosh/microsoft_graph_im_cosh_request_builder"
require "./microsoftGraphImcot/microsoft_graph_im_cot_request_builder"
require "./microsoftGraphImcsc/microsoft_graph_im_csc_request_builder"
require "./microsoftGraphImcsch/microsoft_graph_im_csch_request_builder"
require "./microsoftGraphImdiv/microsoft_graph_im_div_request_builder"
require "./microsoftGraphImexp/microsoft_graph_im_exp_request_builder"
require "./microsoftGraphImln/microsoft_graph_im_ln_request_builder"
require "./microsoftGraphImlog10/microsoft_graph_im_log10_request_builder"
require "./microsoftGraphImlog2/microsoft_graph_im_log2_request_builder"
require "./microsoftGraphImpower/microsoft_graph_im_power_request_builder"
require "./microsoftGraphImproduct/microsoft_graph_im_product_request_builder"
require "./microsoftGraphImreal/microsoft_graph_im_real_request_builder"
require "./microsoftGraphImsec/microsoft_graph_im_sec_request_builder"
require "./microsoftGraphImsech/microsoft_graph_im_sech_request_builder"
require "./microsoftGraphImsin/microsoft_graph_im_sin_request_builder"
require "./microsoftGraphImsinh/microsoft_graph_im_sinh_request_builder"
require "./microsoftGraphImsqrt/microsoft_graph_im_sqrt_request_builder"
require "./microsoftGraphImsub/microsoft_graph_im_sub_request_builder"
require "./microsoftGraphImsum/microsoft_graph_im_sum_request_builder"
require "./microsoftGraphImtan/microsoft_graph_im_tan_request_builder"
require "./microsoftGraphImaginary/microsoft_graph_imaginary_request_builder"
require "./microsoftGraphInt/microsoft_graph_int_request_builder"
require "./microsoftGraphIntrate/microsoft_graph_int_rate_request_builder"
require "./microsoftGraphIpmt/microsoft_graph_ipmt_request_builder"
require "./microsoftGraphIrr/microsoft_graph_irr_request_builder"
require "./microsoftGraphIserr/microsoft_graph_is_err_request_builder"
require "./microsoftGraphIserror/microsoft_graph_is_error_request_builder"
require "./microsoftGraphIseven/microsoft_graph_is_even_request_builder"
require "./microsoftGraphIsformula/microsoft_graph_is_formula_request_builder"
require "./microsoftGraphIslogical/microsoft_graph_is_logical_request_builder"
require "./microsoftGraphIsna/microsoft_graph_is_n_a_request_builder"
require "./microsoftGraphIsnontext/microsoft_graph_is_non_text_request_builder"
require "./microsoftGraphIsnumber/microsoft_graph_is_number_request_builder"
require "./microsoftGraphIsodd/microsoft_graph_is_odd_request_builder"
require "./microsoftGraphIstext/microsoft_graph_is_text_request_builder"
require "./microsoftGraphIso_ceiling/microsoft_graph_iso_ceiling_request_builder"
require "./microsoftGraphIsoweeknum/microsoft_graph_iso_week_num_request_builder"
require "./microsoftGraphIspmt/microsoft_graph_ispmt_request_builder"
require "./microsoftGraphIsref/microsoft_graph_isref_request_builder"
require "./microsoftGraphKurt/microsoft_graph_kurt_request_builder"
require "./microsoftGraphLarge/microsoft_graph_large_request_builder"
require "./microsoftGraphLcm/microsoft_graph_lcm_request_builder"
require "./microsoftGraphLeft/microsoft_graph_left_request_builder"
require "./microsoftGraphLeftb/microsoft_graph_leftb_request_builder"
require "./microsoftGraphLen/microsoft_graph_len_request_builder"
require "./microsoftGraphLenb/microsoft_graph_lenb_request_builder"
require "./microsoftGraphLn/microsoft_graph_ln_request_builder"
require "./microsoftGraphLog/microsoft_graph_log_request_builder"
require "./microsoftGraphLog10/microsoft_graph_log10_request_builder"
require "./microsoftGraphLognorm_dist/microsoft_graph_log_norm_dist_request_builder"
require "./microsoftGraphLognorm_inv/microsoft_graph_log_norm_inv_request_builder"
require "./microsoftGraphLookup/microsoft_graph_lookup_request_builder"
require "./microsoftGraphLower/microsoft_graph_lower_request_builder"
require "./microsoftGraphMatch/microsoft_graph_match_request_builder"
require "./microsoftGraphMax/microsoft_graph_max_request_builder"
require "./microsoftGraphMaxa/microsoft_graph_max_a_request_builder"
require "./microsoftGraphMduration/microsoft_graph_mduration_request_builder"
require "./microsoftGraphMedian/microsoft_graph_median_request_builder"
require "./microsoftGraphMid/microsoft_graph_mid_request_builder"
require "./microsoftGraphMidb/microsoft_graph_midb_request_builder"
require "./microsoftGraphMin/microsoft_graph_min_request_builder"
require "./microsoftGraphMina/microsoft_graph_min_a_request_builder"
require "./microsoftGraphMinute/microsoft_graph_minute_request_builder"
require "./microsoftGraphMirr/microsoft_graph_mirr_request_builder"
require "./microsoftGraphMod/microsoft_graph_mod_request_builder"
require "./microsoftGraphMonth/microsoft_graph_month_request_builder"
require "./microsoftGraphMround/microsoft_graph_mround_request_builder"
require "./microsoftGraphMultinomial/microsoft_graph_multi_nomial_request_builder"
require "./microsoftGraphN/microsoft_graph_n_request_builder"
require "./microsoftGraphNa/microsoft_graph_na_request_builder"
require "./microsoftGraphNegbinom_dist/microsoft_graph_neg_binom_dist_request_builder"
require "./microsoftGraphNetworkdays/microsoft_graph_network_days_request_builder"
require "./microsoftGraphNetworkdays_intl/microsoft_graph_network_days_intl_request_builder"
require "./microsoftGraphNominal/microsoft_graph_nominal_request_builder"
require "./microsoftGraphNorm_dist/microsoft_graph_norm_dist_request_builder"
require "./microsoftGraphNorm_inv/microsoft_graph_norm_inv_request_builder"
require "./microsoftGraphNorm_s_dist/microsoft_graph_norm_s_dist_request_builder"
require "./microsoftGraphNorm_s_inv/microsoft_graph_norm_s_inv_request_builder"
require "./microsoftGraphNot/microsoft_graph_not_request_builder"
require "./microsoftGraphNow/microsoft_graph_now_request_builder"
require "./microsoftGraphNper/microsoft_graph_nper_request_builder"
require "./microsoftGraphNpv/microsoft_graph_npv_request_builder"
require "./microsoftGraphNumbervalue/microsoft_graph_number_value_request_builder"
require "./microsoftGraphOct2bin/microsoft_graph_oct2_bin_request_builder"
require "./microsoftGraphOct2dec/microsoft_graph_oct2_dec_request_builder"
require "./microsoftGraphOct2hex/microsoft_graph_oct2_hex_request_builder"
require "./microsoftGraphOdd/microsoft_graph_odd_request_builder"
require "./microsoftGraphOddfprice/microsoft_graph_odd_f_price_request_builder"
require "./microsoftGraphOddfyield/microsoft_graph_odd_f_yield_request_builder"
require "./microsoftGraphOddlprice/microsoft_graph_odd_l_price_request_builder"
require "./microsoftGraphOddlyield/microsoft_graph_odd_l_yield_request_builder"
require "./microsoftGraphOr/microsoft_graph_or_request_builder"
require "./microsoftGraphPduration/microsoft_graph_pduration_request_builder"
require "./microsoftGraphPercentrank_exc/microsoft_graph_percent_rank_exc_request_builder"
require "./microsoftGraphPercentrank_inc/microsoft_graph_percent_rank_inc_request_builder"
require "./microsoftGraphPercentile_exc/microsoft_graph_percentile_exc_request_builder"
require "./microsoftGraphPercentile_inc/microsoft_graph_percentile_inc_request_builder"
require "./microsoftGraphPermut/microsoft_graph_permut_request_builder"
require "./microsoftGraphPermutationa/microsoft_graph_permutationa_request_builder"
require "./microsoftGraphPhi/microsoft_graph_phi_request_builder"
require "./microsoftGraphPi/microsoft_graph_pi_request_builder"
require "./microsoftGraphPmt/microsoft_graph_pmt_request_builder"
require "./microsoftGraphPoisson_dist/microsoft_graph_poisson_dist_request_builder"
require "./microsoftGraphPower/microsoft_graph_power_request_builder"
require "./microsoftGraphPpmt/microsoft_graph_ppmt_request_builder"
require "./microsoftGraphPrice/microsoft_graph_price_request_builder"
require "./microsoftGraphPricedisc/microsoft_graph_price_disc_request_builder"
require "./microsoftGraphPricemat/microsoft_graph_price_mat_request_builder"
require "./microsoftGraphProduct/microsoft_graph_product_request_builder"
require "./microsoftGraphProper/microsoft_graph_proper_request_builder"
require "./microsoftGraphPv/microsoft_graph_pv_request_builder"
require "./microsoftGraphQuartile_exc/microsoft_graph_quartile_exc_request_builder"
require "./microsoftGraphQuartile_inc/microsoft_graph_quartile_inc_request_builder"
require "./microsoftGraphQuotient/microsoft_graph_quotient_request_builder"
require "./microsoftGraphRadians/microsoft_graph_radians_request_builder"
require "./microsoftGraphRand/microsoft_graph_rand_request_builder"
require "./microsoftGraphRandbetween/microsoft_graph_rand_between_request_builder"
require "./microsoftGraphRank_avg/microsoft_graph_rank_avg_request_builder"
require "./microsoftGraphRank_eq/microsoft_graph_rank_eq_request_builder"
require "./microsoftGraphRate/microsoft_graph_rate_request_builder"
require "./microsoftGraphReceived/microsoft_graph_received_request_builder"
require "./microsoftGraphReplace/microsoft_graph_replace_request_builder"
require "./microsoftGraphReplaceb/microsoft_graph_replace_b_request_builder"
require "./microsoftGraphRept/microsoft_graph_rept_request_builder"
require "./microsoftGraphRight/microsoft_graph_right_request_builder"
require "./microsoftGraphRightb/microsoft_graph_rightb_request_builder"
require "./microsoftGraphRoman/microsoft_graph_roman_request_builder"
require "./microsoftGraphRound/microsoft_graph_round_request_builder"
require "./microsoftGraphRounddown/microsoft_graph_round_down_request_builder"
require "./microsoftGraphRoundup/microsoft_graph_round_up_request_builder"
require "./microsoftGraphRows/microsoft_graph_rows_request_builder"
require "./microsoftGraphRri/microsoft_graph_rri_request_builder"
require "./microsoftGraphSec/microsoft_graph_sec_request_builder"
require "./microsoftGraphSech/microsoft_graph_sech_request_builder"
require "./microsoftGraphSecond/microsoft_graph_second_request_builder"
require "./microsoftGraphSeriessum/microsoft_graph_series_sum_request_builder"
require "./microsoftGraphSheet/microsoft_graph_sheet_request_builder"
require "./microsoftGraphSheets/microsoft_graph_sheets_request_builder"
require "./microsoftGraphSign/microsoft_graph_sign_request_builder"
require "./microsoftGraphSin/microsoft_graph_sin_request_builder"
require "./microsoftGraphSinh/microsoft_graph_sinh_request_builder"
require "./microsoftGraphSkew/microsoft_graph_skew_request_builder"
require "./microsoftGraphSkew_p/microsoft_graph_skew_p_request_builder"
require "./microsoftGraphSln/microsoft_graph_sln_request_builder"
require "./microsoftGraphSmall/microsoft_graph_small_request_builder"
require "./microsoftGraphSqrt/microsoft_graph_sqrt_request_builder"
require "./microsoftGraphSqrtpi/microsoft_graph_sqrt_pi_request_builder"
require "./microsoftGraphStdeva/microsoft_graph_st_dev_a_request_builder"
require "./microsoftGraphStdev_p/microsoft_graph_st_dev_p_request_builder"
require "./microsoftGraphStdevpa/microsoft_graph_st_dev_p_a_request_builder"
require "./microsoftGraphStdev_s/microsoft_graph_st_dev_s_request_builder"
require "./microsoftGraphStandardize/microsoft_graph_standardize_request_builder"
require "./microsoftGraphSubstitute/microsoft_graph_substitute_request_builder"
require "./microsoftGraphSubtotal/microsoft_graph_subtotal_request_builder"
require "./microsoftGraphSum/microsoft_graph_sum_request_builder"
require "./microsoftGraphSumif/microsoft_graph_sum_if_request_builder"
require "./microsoftGraphSumifs/microsoft_graph_sum_ifs_request_builder"
require "./microsoftGraphSumsq/microsoft_graph_sum_sq_request_builder"
require "./microsoftGraphSyd/microsoft_graph_syd_request_builder"
require "./microsoftGraphT/microsoft_graph_t_request_builder"
require "./microsoftGraphT_dist/microsoft_graph_t_dist_request_builder"
require "./microsoftGraphT_dist_2t/microsoft_graph_t_dist2_t_request_builder"
require "./microsoftGraphT_dist_rt/microsoft_graph_t_dist_r_t_request_builder"
require "./microsoftGraphT_inv/microsoft_graph_t_inv_request_builder"
require "./microsoftGraphT_inv_2t/microsoft_graph_t_inv2_t_request_builder"
require "./microsoftGraphTan/microsoft_graph_tan_request_builder"
require "./microsoftGraphTanh/microsoft_graph_tanh_request_builder"
require "./microsoftGraphTbilleq/microsoft_graph_tbill_eq_request_builder"
require "./microsoftGraphTbillprice/microsoft_graph_tbill_price_request_builder"
require "./microsoftGraphTbillyield/microsoft_graph_tbill_yield_request_builder"
require "./microsoftGraphText/microsoft_graph_text_request_builder"
require "./microsoftGraphTime/microsoft_graph_time_request_builder"
require "./microsoftGraphTimevalue/microsoft_graph_timevalue_request_builder"
require "./microsoftGraphToday/microsoft_graph_today_request_builder"
require "./microsoftGraphTrim/microsoft_graph_trim_request_builder"
require "./microsoftGraphTrimmean/microsoft_graph_trim_mean_request_builder"
require "./microsoftGraphTrue/microsoft_graph_true_request_builder"
require "./microsoftGraphTrunc/microsoft_graph_trunc_request_builder"
require "./microsoftGraphType/microsoft_graph_type_request_builder"
require "./microsoftGraphUnichar/microsoft_graph_unichar_request_builder"
require "./microsoftGraphUnicode/microsoft_graph_unicode_request_builder"
require "./microsoftGraphUpper/microsoft_graph_upper_request_builder"
require "./microsoftGraphUsdollar/microsoft_graph_usdollar_request_builder"
require "./microsoftGraphValue/microsoft_graph_value_request_builder"
require "./microsoftGraphVara/microsoft_graph_var_a_request_builder"
require "./microsoftGraphVar_p/microsoft_graph_var_p_request_builder"
require "./microsoftGraphVarpa/microsoft_graph_var_p_a_request_builder"
require "./microsoftGraphVar_s/microsoft_graph_var_s_request_builder"
require "./microsoftGraphVdb/microsoft_graph_vdb_request_builder"
require "./microsoftGraphVlookup/microsoft_graph_vlookup_request_builder"
require "./microsoftGraphWeeknum/microsoft_graph_week_num_request_builder"
require "./microsoftGraphWeekday/microsoft_graph_weekday_request_builder"
require "./microsoftGraphWeibull_dist/microsoft_graph_weibull_dist_request_builder"
require "./microsoftGraphWorkday/microsoft_graph_work_day_request_builder"
require "./microsoftGraphWorkday_intl/microsoft_graph_work_day_intl_request_builder"
require "./microsoftGraphXirr/microsoft_graph_xirr_request_builder"
require "./microsoftGraphXnpv/microsoft_graph_xnpv_request_builder"
require "./microsoftGraphXor/microsoft_graph_xor_request_builder"
require "./microsoftGraphYear/microsoft_graph_year_request_builder"
require "./microsoftGraphYearfrac/microsoft_graph_year_frac_request_builder"
require "./microsoftGraphYield/microsoft_graph_yield_request_builder"
require "./microsoftGraphYielddisc/microsoft_graph_yield_disc_request_builder"
require "./microsoftGraphYieldmat/microsoft_graph_yield_mat_request_builder"
require "./microsoftGraphZ_test/microsoft_graph_z_test_request_builder"


class FunctionsRequestBuilder < BaseRequestBuilder
  def microsoft_graph_abs
    MicrosoftGraphAbsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_accr_int
    MicrosoftGraphAccrIntRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_accr_int_m
    MicrosoftGraphAccrIntMRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_acos
    MicrosoftGraphAcosRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_acosh
    MicrosoftGraphAcoshRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_acot
    MicrosoftGraphAcotRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_acoth
    MicrosoftGraphAcothRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_amor_degrc
    MicrosoftGraphAmorDegrcRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_amor_linc
    MicrosoftGraphAmorLincRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_and
    MicrosoftGraphAndRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_arabic
    MicrosoftGraphArabicRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_areas
    MicrosoftGraphAreasRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_asc
    MicrosoftGraphAscRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_asin
    MicrosoftGraphAsinRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_asinh
    MicrosoftGraphAsinhRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_atan
    MicrosoftGraphAtanRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_atan2
    MicrosoftGraphAtan2RequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_atanh
    MicrosoftGraphAtanhRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_ave_dev
    MicrosoftGraphAveDevRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_average
    MicrosoftGraphAverageRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_average_a
    MicrosoftGraphAverageARequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_average_if
    MicrosoftGraphAverageIfRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_average_ifs
    MicrosoftGraphAverageIfsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_baht_text
    MicrosoftGraphBahtTextRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_base
    MicrosoftGraphBaseRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_bessel_i
    MicrosoftGraphBesselIRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_bessel_j
    MicrosoftGraphBesselJRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_bessel_k
    MicrosoftGraphBesselKRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_bessel_y
    MicrosoftGraphBesselYRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_beta_dist
    MicrosoftGraphBetaDistRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_beta_inv
    MicrosoftGraphBetaInvRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_bin2_dec
    MicrosoftGraphBin2DecRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_bin2_hex
    MicrosoftGraphBin2HexRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_bin2_oct
    MicrosoftGraphBin2OctRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_binom_dist
    MicrosoftGraphBinomDistRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_binom_dist_range
    MicrosoftGraphBinomDistRangeRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_binom_inv
    MicrosoftGraphBinomInvRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_bitand
    MicrosoftGraphBitandRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_bitlshift
    MicrosoftGraphBitlshiftRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_bitor
    MicrosoftGraphBitorRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_bitrshift
    MicrosoftGraphBitrshiftRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_bitxor
    MicrosoftGraphBitxorRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_ceiling_math
    MicrosoftGraphCeilingMathRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_ceiling_precise
    MicrosoftGraphCeilingPreciseRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_char
    MicrosoftGraphCharRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_chi_sq_dist
    MicrosoftGraphChiSqDistRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_chi_sq_dist_rt
    MicrosoftGraphChiSqDistRTRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_chi_sq_inv
    MicrosoftGraphChiSqInvRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_chi_sq_inv_rt
    MicrosoftGraphChiSqInvRTRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_choose
    MicrosoftGraphChooseRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_clean
    MicrosoftGraphCleanRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_code
    MicrosoftGraphCodeRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_columns
    MicrosoftGraphColumnsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_combin
    MicrosoftGraphCombinRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_combina
    MicrosoftGraphCombinaRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_complex
    MicrosoftGraphComplexRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_concatenate
    MicrosoftGraphConcatenateRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_confidence_norm
    MicrosoftGraphConfidenceNormRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_confidence_t
    MicrosoftGraphConfidenceTRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_convert
    MicrosoftGraphConvertRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_cos
    MicrosoftGraphCosRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_cosh
    MicrosoftGraphCoshRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_cot
    MicrosoftGraphCotRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_coth
    MicrosoftGraphCothRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_count
    MicrosoftGraphCountRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_count_a
    MicrosoftGraphCountARequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_count_blank
    MicrosoftGraphCountBlankRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_count_if
    MicrosoftGraphCountIfRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_count_ifs
    MicrosoftGraphCountIfsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_coup_day_bs
    MicrosoftGraphCoupDayBsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_coup_days
    MicrosoftGraphCoupDaysRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_coup_days_nc
    MicrosoftGraphCoupDaysNcRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_coup_ncd
    MicrosoftGraphCoupNcdRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_coup_num
    MicrosoftGraphCoupNumRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_coup_pcd
    MicrosoftGraphCoupPcdRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_csc
    MicrosoftGraphCscRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_csch
    MicrosoftGraphCschRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_cum_princ
    MicrosoftGraphCumPrincRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_cumi_pmt
    MicrosoftGraphCumIPmtRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_date
    MicrosoftGraphDateRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_datevalue
    MicrosoftGraphDatevalueRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_daverage
    MicrosoftGraphDaverageRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_day
    MicrosoftGraphDayRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_days
    MicrosoftGraphDaysRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_days360
    MicrosoftGraphDays360RequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_db
    MicrosoftGraphDbRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_dbcs
    MicrosoftGraphDbcsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_dcount
    MicrosoftGraphDcountRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_dcount_a
    MicrosoftGraphDcountARequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_ddb
    MicrosoftGraphDdbRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_dec2_bin
    MicrosoftGraphDec2BinRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_dec2_hex
    MicrosoftGraphDec2HexRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_dec2_oct
    MicrosoftGraphDec2OctRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_decimal
    MicrosoftGraphDecimalRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_degrees
    MicrosoftGraphDegreesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_delta
    MicrosoftGraphDeltaRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_dev_sq
    MicrosoftGraphDevSqRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_dget
    MicrosoftGraphDgetRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_disc
    MicrosoftGraphDiscRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_dmax
    MicrosoftGraphDmaxRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_dmin
    MicrosoftGraphDminRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_dollar
    MicrosoftGraphDollarRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_dollar_de
    MicrosoftGraphDollarDeRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_dollar_fr
    MicrosoftGraphDollarFrRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_dproduct
    MicrosoftGraphDproductRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_dst_dev
    MicrosoftGraphDstDevRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_dst_dev_p
    MicrosoftGraphDstDevPRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_dsum
    MicrosoftGraphDsumRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_duration
    MicrosoftGraphDurationRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_dvar
    MicrosoftGraphDvarRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_dvar_p
    MicrosoftGraphDvarPRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_ecma_ceiling
    MicrosoftGraphEcmaCeilingRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_edate
    MicrosoftGraphEdateRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_effect
    MicrosoftGraphEffectRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_eo_month
    MicrosoftGraphEoMonthRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_erf
    MicrosoftGraphErfRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_erf_c
    MicrosoftGraphErfCRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_erf_c_precise
    MicrosoftGraphErfCPreciseRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_erf_precise
    MicrosoftGraphErfPreciseRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_error_type
    MicrosoftGraphErrorTypeRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_even
    MicrosoftGraphEvenRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_exact
    MicrosoftGraphExactRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_exp
    MicrosoftGraphExpRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_expon_dist
    MicrosoftGraphExponDistRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_f_dist
    MicrosoftGraphFDistRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_f_dist_rt
    MicrosoftGraphFDistRTRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_f_inv
    MicrosoftGraphFInvRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_f_inv_rt
    MicrosoftGraphFInvRTRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_fact
    MicrosoftGraphFactRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_fact_double
    MicrosoftGraphFactDoubleRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_false
    MicrosoftGraphFalseRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_find
    MicrosoftGraphFindRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_find_b
    MicrosoftGraphFindBRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_fisher
    MicrosoftGraphFisherRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_fisher_inv
    MicrosoftGraphFisherInvRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_fixed
    MicrosoftGraphFixedRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_floor_math
    MicrosoftGraphFloorMathRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_floor_precise
    MicrosoftGraphFloorPreciseRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_fv
    MicrosoftGraphFvRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_fvschedule
    MicrosoftGraphFvscheduleRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_gamma
    MicrosoftGraphGammaRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_gamma_dist
    MicrosoftGraphGammaDistRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_gamma_inv
    MicrosoftGraphGammaInvRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_gamma_ln
    MicrosoftGraphGammaLnRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_gamma_ln_precise
    MicrosoftGraphGammaLnPreciseRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_gauss
    MicrosoftGraphGaussRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_gcd
    MicrosoftGraphGcdRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_ge_step
    MicrosoftGraphGeStepRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_geo_mean
    MicrosoftGraphGeoMeanRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_har_mean
    MicrosoftGraphHarMeanRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_hex2_bin
    MicrosoftGraphHex2BinRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_hex2_dec
    MicrosoftGraphHex2DecRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_hex2_oct
    MicrosoftGraphHex2OctRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_hlookup
    MicrosoftGraphHlookupRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_hour
    MicrosoftGraphHourRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_hyp_geom_dist
    MicrosoftGraphHypGeomDistRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_hyperlink
    MicrosoftGraphHyperlinkRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_if
    MicrosoftGraphIfRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_im_abs
    MicrosoftGraphImAbsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_im_argument
    MicrosoftGraphImArgumentRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_im_conjugate
    MicrosoftGraphImConjugateRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_im_cos
    MicrosoftGraphImCosRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_im_cosh
    MicrosoftGraphImCoshRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_im_cot
    MicrosoftGraphImCotRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_im_csc
    MicrosoftGraphImCscRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_im_csch
    MicrosoftGraphImCschRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_im_div
    MicrosoftGraphImDivRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_im_exp
    MicrosoftGraphImExpRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_im_ln
    MicrosoftGraphImLnRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_im_log10
    MicrosoftGraphImLog10RequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_im_log2
    MicrosoftGraphImLog2RequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_im_power
    MicrosoftGraphImPowerRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_im_product
    MicrosoftGraphImProductRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_im_real
    MicrosoftGraphImRealRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_im_sec
    MicrosoftGraphImSecRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_im_sech
    MicrosoftGraphImSechRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_im_sin
    MicrosoftGraphImSinRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_im_sinh
    MicrosoftGraphImSinhRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_im_sqrt
    MicrosoftGraphImSqrtRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_im_sub
    MicrosoftGraphImSubRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_im_sum
    MicrosoftGraphImSumRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_im_tan
    MicrosoftGraphImTanRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_imaginary
    MicrosoftGraphImaginaryRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_int
    MicrosoftGraphIntRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_int_rate
    MicrosoftGraphIntRateRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_ipmt
    MicrosoftGraphIpmtRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_irr
    MicrosoftGraphIrrRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_is_err
    MicrosoftGraphIsErrRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_is_error
    MicrosoftGraphIsErrorRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_is_even
    MicrosoftGraphIsEvenRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_is_formula
    MicrosoftGraphIsFormulaRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_is_logical
    MicrosoftGraphIsLogicalRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_is_na
    MicrosoftGraphIsNARequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_is_non_text
    MicrosoftGraphIsNonTextRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_is_number
    MicrosoftGraphIsNumberRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_is_odd
    MicrosoftGraphIsOddRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_is_text
    MicrosoftGraphIsTextRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_iso_ceiling
    MicrosoftGraphIsoCeilingRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_iso_week_num
    MicrosoftGraphIsoWeekNumRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_ispmt
    MicrosoftGraphIspmtRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_isref
    MicrosoftGraphIsrefRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_kurt
    MicrosoftGraphKurtRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_large
    MicrosoftGraphLargeRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_lcm
    MicrosoftGraphLcmRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_left
    MicrosoftGraphLeftRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_leftb
    MicrosoftGraphLeftbRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_len
    MicrosoftGraphLenRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_lenb
    MicrosoftGraphLenbRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_ln
    MicrosoftGraphLnRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_log
    MicrosoftGraphLogRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_log10
    MicrosoftGraphLog10RequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_log_norm_dist
    MicrosoftGraphLogNormDistRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_log_norm_inv
    MicrosoftGraphLogNormInvRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_lookup
    MicrosoftGraphLookupRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_lower
    MicrosoftGraphLowerRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_match
    MicrosoftGraphMatchRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_max
    MicrosoftGraphMaxRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_max_a
    MicrosoftGraphMaxARequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_mduration
    MicrosoftGraphMdurationRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_median
    MicrosoftGraphMedianRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_mid
    MicrosoftGraphMidRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_midb
    MicrosoftGraphMidbRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_min
    MicrosoftGraphMinRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_min_a
    MicrosoftGraphMinARequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_minute
    MicrosoftGraphMinuteRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_mirr
    MicrosoftGraphMirrRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_mod
    MicrosoftGraphModRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_month
    MicrosoftGraphMonthRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_mround
    MicrosoftGraphMroundRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_multi_nomial
    MicrosoftGraphMultiNomialRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_n
    MicrosoftGraphNRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_na
    MicrosoftGraphNaRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_neg_binom_dist
    MicrosoftGraphNegBinomDistRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_network_days
    MicrosoftGraphNetworkDaysRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_network_days_intl
    MicrosoftGraphNetworkDaysIntlRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_nominal
    MicrosoftGraphNominalRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_norm_dist
    MicrosoftGraphNormDistRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_norm_inv
    MicrosoftGraphNormInvRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_norm_s_dist
    MicrosoftGraphNormSDistRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_norm_s_inv
    MicrosoftGraphNormSInvRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_not
    MicrosoftGraphNotRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_now
    MicrosoftGraphNowRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_nper
    MicrosoftGraphNperRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_npv
    MicrosoftGraphNpvRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_number_value
    MicrosoftGraphNumberValueRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_oct2_bin
    MicrosoftGraphOct2BinRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_oct2_dec
    MicrosoftGraphOct2DecRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_oct2_hex
    MicrosoftGraphOct2HexRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_odd
    MicrosoftGraphOddRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_oddf_price
    MicrosoftGraphOddFPriceRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_oddf_yield
    MicrosoftGraphOddFYieldRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_oddl_price
    MicrosoftGraphOddLPriceRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_oddl_yield
    MicrosoftGraphOddLYieldRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_or
    MicrosoftGraphOrRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_pduration
    MicrosoftGraphPdurationRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_percent_rank_exc
    MicrosoftGraphPercentRankExcRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_percent_rank_inc
    MicrosoftGraphPercentRankIncRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_percentile_exc
    MicrosoftGraphPercentileExcRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_percentile_inc
    MicrosoftGraphPercentileIncRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_permut
    MicrosoftGraphPermutRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_permutationa
    MicrosoftGraphPermutationaRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_phi
    MicrosoftGraphPhiRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_pi
    MicrosoftGraphPiRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_pmt
    MicrosoftGraphPmtRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_poisson_dist
    MicrosoftGraphPoissonDistRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_power
    MicrosoftGraphPowerRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_ppmt
    MicrosoftGraphPpmtRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_price
    MicrosoftGraphPriceRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_price_disc
    MicrosoftGraphPriceDiscRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_price_mat
    MicrosoftGraphPriceMatRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_product
    MicrosoftGraphProductRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_proper
    MicrosoftGraphProperRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_pv
    MicrosoftGraphPvRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_quartile_exc
    MicrosoftGraphQuartileExcRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_quartile_inc
    MicrosoftGraphQuartileIncRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_quotient
    MicrosoftGraphQuotientRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_radians
    MicrosoftGraphRadiansRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_rand
    MicrosoftGraphRandRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_rand_between
    MicrosoftGraphRandBetweenRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_rank_avg
    MicrosoftGraphRankAvgRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_rank_eq
    MicrosoftGraphRankEqRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_rate
    MicrosoftGraphRateRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_received
    MicrosoftGraphReceivedRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_replace
    MicrosoftGraphReplaceRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_replace_b
    MicrosoftGraphReplaceBRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_rept
    MicrosoftGraphReptRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_right
    MicrosoftGraphRightRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_rightb
    MicrosoftGraphRightbRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_roman
    MicrosoftGraphRomanRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_round
    MicrosoftGraphRoundRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_round_down
    MicrosoftGraphRoundDownRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_round_up
    MicrosoftGraphRoundUpRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_rows
    MicrosoftGraphRowsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_rri
    MicrosoftGraphRriRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_sec
    MicrosoftGraphSecRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_sech
    MicrosoftGraphSechRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_second
    MicrosoftGraphSecondRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_series_sum
    MicrosoftGraphSeriesSumRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_sheet
    MicrosoftGraphSheetRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_sheets
    MicrosoftGraphSheetsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_sign
    MicrosoftGraphSignRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_sin
    MicrosoftGraphSinRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_sinh
    MicrosoftGraphSinhRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_skew
    MicrosoftGraphSkewRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_skew_p
    MicrosoftGraphSkewPRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_sln
    MicrosoftGraphSlnRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_small
    MicrosoftGraphSmallRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_sqrt
    MicrosoftGraphSqrtRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_sqrt_pi
    MicrosoftGraphSqrtPiRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_st_dev_a
    MicrosoftGraphStDevARequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_st_dev_p
    MicrosoftGraphStDevPRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_st_dev_pa
    MicrosoftGraphStDevPARequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_st_dev_s
    MicrosoftGraphStDevSRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_standardize
    MicrosoftGraphStandardizeRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_substitute
    MicrosoftGraphSubstituteRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_subtotal
    MicrosoftGraphSubtotalRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_sum
    MicrosoftGraphSumRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_sum_if
    MicrosoftGraphSumIfRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_sum_ifs
    MicrosoftGraphSumIfsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_sum_sq
    MicrosoftGraphSumSqRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_syd
    MicrosoftGraphSydRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_t
    MicrosoftGraphTRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_t_dist
    MicrosoftGraphTDistRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_t_dist_2_t
    MicrosoftGraphTDist2TRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_t_dist_rt
    MicrosoftGraphTDistRTRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_t_inv
    MicrosoftGraphTInvRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_t_inv_2_t
    MicrosoftGraphTInv2TRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_tan
    MicrosoftGraphTanRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_tanh
    MicrosoftGraphTanhRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_tbill_eq
    MicrosoftGraphTbillEqRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_tbill_price
    MicrosoftGraphTbillPriceRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_tbill_yield
    MicrosoftGraphTbillYieldRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_text
    MicrosoftGraphTextRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_time
    MicrosoftGraphTimeRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_timevalue
    MicrosoftGraphTimevalueRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_today
    MicrosoftGraphTodayRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_trim
    MicrosoftGraphTrimRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_trim_mean
    MicrosoftGraphTrimMeanRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_true
    MicrosoftGraphTrueRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_trunc
    MicrosoftGraphTruncRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_type
    MicrosoftGraphTypeRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_unichar
    MicrosoftGraphUnicharRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_unicode
    MicrosoftGraphUnicodeRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_upper
    MicrosoftGraphUpperRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_usdollar
    MicrosoftGraphUsdollarRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_value
    MicrosoftGraphValueRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_var_a
    MicrosoftGraphVarARequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_var_p
    MicrosoftGraphVarPRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_var_pa
    MicrosoftGraphVarPARequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_var_s
    MicrosoftGraphVarSRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_vdb
    MicrosoftGraphVdbRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_vlookup
    MicrosoftGraphVlookupRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_week_num
    MicrosoftGraphWeekNumRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_weekday
    MicrosoftGraphWeekdayRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_weibull_dist
    MicrosoftGraphWeibullDistRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_work_day
    MicrosoftGraphWorkDayRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_work_day_intl
    MicrosoftGraphWorkDayIntlRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_xirr
    MicrosoftGraphXirrRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_xnpv
    MicrosoftGraphXnpvRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_xor
    MicrosoftGraphXorRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_year
    MicrosoftGraphYearRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_year_frac
    MicrosoftGraphYearFracRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_yield
    MicrosoftGraphYieldRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_yield_disc
    MicrosoftGraphYieldDiscRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_yield_mat
    MicrosoftGraphYieldMatRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_z_test
    MicrosoftGraphZTestRequestBuilder.new(@path_parameters, @request_adapter)
  end
  getter url_template : String = "{+baseurl}/drives/{drive%2Did}/items/{driveItem%2Did}/workbook/functions{?%24expand,%24select}"
  def initialize(path_parameters : Hash(String, String), request_adapter : RequestAdapter)
    super(path_parameters, request_adapter)
  end
  def delete(request_configuration : RequestConfiguration? = nil) : Channel(Nil)
    request_info = to_delete_request_information(request_configuration)
    @request_adapter.send_no_content(request_info)
  end

  private def to_delete_request_information(request_configuration : RequestConfiguration?) : RequestInfo
    request_info = RequestInfo.new(
      http_method: "DELETE",
      url_template: @url_template,
      path_parameters: @path_parameters
    )
    request_info.add_header("Accept", "application/json")
    request_info.query_parameters = request_configuration.try(&.query_parameters)
    request_info
  end
  def get(request_configuration : RequestConfiguration? = nil) : Channel(WorkbookFunctions)
    request_info = to_get_request_information(request_configuration)
    @request_adapter.send(request_info, WorkbookFunctions)
  end

  private def to_get_request_information(request_configuration : RequestConfiguration?) : RequestInfo
    request_info = RequestInfo.new(
      http_method: "GET",
      url_template: @url_template,
      path_parameters: @path_parameters
    )
    request_info.add_header("Accept", "application/json")
    request_info.query_parameters = request_configuration.try(&.query_parameters)
    request_info
  end
  def patch(body : WorkbookFunctions, request_configuration : RequestConfiguration? = nil) : Channel(WorkbookFunctions)
    raise ArgumentError.new("body cannot be nil") if body.nil?
    request_info = to_patch_request_information(body, request_configuration)
    @request_adapter.send(request_info, WorkbookFunctions)
  end

  private def to_patch_request_information(body : WorkbookFunctions, request_configuration : RequestConfiguration?) : RequestInfo
    request_info = RequestInfo.new(
      http_method: "PATCH",
      url_template: @url_template,
      path_parameters: @path_parameters
    )
    request_info.add_header("Content-Type", "application/json")
    request_info.body = body.to_json.to_slice
    request_info.add_header("Accept", "application/json")
    request_info.query_parameters = request_configuration.try(&.query_parameters)
    request_info
  end
  def with_url(raw_url : String)
    raise ArgumentError.new("raw_url cannot be nil") if raw_url.nil?
    FunctionsRequestBuilder.new(raw_url, @request_adapter)
  end
end
