# /////////////////////////////////////////////////////////////////////////////
# Resume: ---------------------------------------------------------------------
# Proyecto:  Trial DD+
# Script:    Data_cleansing.R
# Propósito: Importación, limpieza y consolidación de las bases de datos
# Responsable: David Niño
# /////////////////////////////////////////////////////////////////////////////

# /////////////////////////////////////////////////////////////////////////////
# Entorno y librerías  --------------------------------------------------------
# - Limpiar el entorno de trabajo
# - Cargar y listar las librerías necesarias
# /////////////////////////////////////////////////////////////////////////////

rm(list = ls())

# Librerías utilizadas:
library(tidyverse)
library(Hmisc)

# /////////////////////////////////////////////////////////////////////////////
# Carga y depuración basica de datos ------------------------------------------
# - Cargar archivos de datos .CSV y .xlsx
# - 
# - 
# - 
# /////////////////////////////////////////////////////////////////////////////

## Importar datos -------------------------------------------------------------
data_bond <- read.csv('BL-6FUP/DATA/CentroNIHREnSaludGlo_DATA_2026-07-04_0002.csv')

## Filtrar por tipo de participante y participante aleatorizado ----------------
data_bond <- data_bond |> filter(redcap_event_name %in% 
                         c("lnea_base_arm_1", 
                           "seguimiento_6_mese_arm_1"))
data_bond <- data_bond |> filter(tipo_participante == 1)
data_bond <- data_bond |> filter(!is.na(randomization_group))

## Seleccionar las variables de interes para el analisis ----------------------
data_bond <- data_bond |> select(
  # Cover Page
  -tipo_registro,
  -tipo_participante,
  -comunicacion_espanol,
  -residencia,
  -criterio_exclusion,
  -tratamiento_ambulatorio,
  
  # Sociodemográfico (líderes/apply_evaldores)
  -status_civil_lidaplic,
  -estudios_lidaplic,
  -ocupacion_lidaplic_otros,
  -ocupacion_lidaplic___1,
  -ocupacion_lidaplic___2,
  -ocupacion_lidaplic___3,
  -ocupacion_lidaplic___4,
  -ocupacion_lidaplic___5,
  -ocupacion_lidaplic___6,
  -ocupacion_lidaplic___7,
  -ocupacion_lidaplic___8,
  -ocupacion_lidaplic___9,
  -ocupacion_lidaplic___10,
  -ocupacion_lidaplic___11,
  -ocupacion_lidaplic___12,
  -ocupacion_lidaplic___13,
  -residente_lidaplic,
  -ocupacion_lidaplic_otro,
  -experiencia_lidaplic_m,
  -experiencia_lidaplic_a,
  -grupo_social_lidaplic___1,
  -grupo_social_lidaplic___2,
  -grupo_social_lidaplic___3,
  -grupo_social_lidaplic___4,
  -grupo_social_lidaplic___5,
  -grupo_social_lidaplic___6,
  -grupo_social_lidaplic___7,
  -grupo_social_lidaplic___8,
  -grupo_social_lidaplic___9,
  -grupo_social_lidaplic_otro,
  -pueblo_originario_otro,
  -sociodemogrfico_lderesapply_evaldores_complete,
  
  # AIM/IAM/FIM apply_evaldores
  -aim_1_lidaplic,
  -aim_2_lidaplic,
  -aim_3_lidaplic,
  -aim_4_lidaplic,
  -iam_1_lidaplic,
  -iam_2_lidaplic,
  -iam_3_lidaplic,
  -iam_4_lidaplic,
  -fim_1_lidaplic,
  -fim_2_lidaplic, 
  -fim_3_lidaplic,
  -fim_4_lidaplic,
  -aimiamfim_3fff_complete,
  
  # Evento adverso
  -investigador_principal_ea,
  -dx_ea,
  -investigador_ea,
  -fecha1_ea,
  -descripcion_ea,
  -causalidad_ea,
  -eas_ea,
  -investigador_ea_2,
  -fecha1_ea_2,
  -tipo_reporte_ea,
  -fecha_ingreso_sujeto_ea,
  -status_sujeto_ea,
  -edad_ea,
  -sexo_ea,
  -ant_patologico_ea,
  -ant_medicamento_ea,
  -nombre_ea,
  -cie10_ea,
  -fecha_conocmiento_ea,
  -fecha_ini_ea,
  -fecha_fin_ea,
  -sistema_afectado_ea,
  -criterio_seriedad,
  -clasificaci_n_ctcae,
  -suspension_intervencion_ea,
  -retiro_sujeto_ea,
  -medicamento_eas_ea,
  -desenlace_ea,
  -descripcion_manual_ea,
  -evento_interes_ea,
  -eas_relacion1_ea,
  -eas_realacion2_ea,
  -ruptura_ciego_ea,
  -descripcion_eas_ea,
  -paraclinico_eas_ea,
  -producto_ea,
  -dosis_ea,
  -lasagna_naranjo_ea,
  -dosis_ea_2,
  -firma_ip_ea,
  -evento_adverso_no_serio_complete
)

# /////////////////////////////////////////////////////////////////////////////
# Verificación de "Show the field ONLY if" (branching logic) en REDCap --------
# /////////////////////////////////////////////////////////////////////////////

## Lista manual de variables y sus conditiones --------------------------------
# Cada grupo reúne los campos que comparten la misma condición.
# Usa los nombres de columnas tal como aparecen en la base exportada de REDCap.

rules_show_if <- list(
  
  # 'as.character(tipo_participante) == "1"' = c(
  #   "id_centro_salud", "comunicacion_espanol", "residencia",
  #   "criterio_exclusion", "tratamiento_ambulatorio"
  # ),
  
  'as.character(sexo) == "3"' = "sexo_otro",
  
  'as.character(redcap_event_name) != "lnea_base_arm_1"' = c(
    "fecha_evaluacion_fw", "id_entrevistador_fw"
  ),
  
  'as.character(redcap_event_name) == "lnea_base_arm_1"' = c(
    "numerador_mansa", "denominador_mansa", "puntaje_mansa",
    "mansa_categorizado", "mansa_results", "phq_8_score",
    "phq_8_threshold", "phq_8_results", "diagnostico_depresion",
    "gad_7_score", "gad_7_threshold", "gad_7_results",
    "diagnostico_ansiedad", "auditc_score", "auditc_threshold",
    "auditc_results", "diagnostico_alcohol", "diagnostico_diabetes",
    "hba1c_results", "diagnostico_hipertension", "hta_results",
    "diagnostico_obesidad", "obesidad_results"
  ),
  
  'as.character(toma_hba1c) == "0"' = c(
    "fecha_hba1c_hist", "meses_hba1c_hist", "valor_hba1c_hist"
  ),
  
  'as.character(tipo_area) == "5"' = "tipo_area_otro",
  
  'as.character(grupo_social___9) == "1"' = "grupo_social_otro",
  'as.character(grupo_social___3) == "1"' = "pueblo_originario",
  'as.character(vivienda___7) == "1"' = "vivienda_otro",
  
  'as.character(e_diabetes) == "1"' = c("e_diabe_d", "e_diabe_m", "e_diabe_a"),
  'as.character(e_obesidad) == "1"' = c("e_obesi_d", "e_obesi_m", "e_obesi_a"),
  'as.character(e_hipert) == "1"' = c("e_hipert_d", "e_hipert_m", "e_hipert_a"),
  'as.character(e_colest) == "1"' = c("e_colest_d", "e_colest_m", "e_colest_a"),
  'as.character(e_asma) == "1"' = c("e_asma_d", "e_asma_m", "e_asma_a"),
  'as.character(e_epoc) == "1"' = c("e_epoc_d", "e_epoc_m", "e_epoc_a"),
  'as.character(e_tuber) == "1"' = c("e_tuber_d", "e_tuber_m", "e_tuber_a"),
  'as.character(e_hepat) == "1"' = c("e_hepat_d", "e_hepat_m", "e_hepat_a"),
  'as.character(e_cancer) == "1"' = c("e_cancer_d", "e_cancer_m", "e_cancer_a"),
  'as.character(e_msdent) == "1"' = c("e_msdent_d", "e_msdent_m", "e_msdent_a"),
  'as.character(e_cbalcoh) == "1"' = c("e_cbalcoh_d", "e_cbalcoh_m", "e_cbalcoh_a"),
  'as.character(e_ansiedad) == "1"' = c("e_ansiedad_d", "e_ansiedad_m", "e_ansiedad_a"),
  'as.character(e_depresion) == "1"' = c("e_depresion_d", "e_depresion_m", "e_depresion_a"),
  'as.character(e_tras_bip) == "1"' = c("e_tras_bip_d", "e_tras_bip_m", "e_tras_bip_a"),
  
  'as.character(e_otra) == "1"' = c("e_otra_n", "e_otra_d", "e_otra_m", "e_otra_a"),
  'as.character(e_otra2) == "1"' = c("e_otra2_n", "e_otra2_d", "e_otra2_m", "e_otra2_a"),
  'as.character(e_otra3) == "1"' = c("e_otra3_n", "e_otra3_d", "e_otra3_m", "e_otra3_a"),
  'as.character(e_otra4) == "1"' = c("e_otra4_n", "e_otra4_d", "e_otra4_m", "e_otra4_a"),
  
  'as.character(educacion) == "8"' = "educacion_otro",
  'as.character(ocupacion_principal) == "5"' = "ocupacion_principal_otro",
  
  # 'as.character(estudios_lidaplic) == "7"' = "ocupacion_lidaplic_otros",
  # 'as.character(ocupacion_lidaplic___12) == "1"' = "residente_lidaplic",
  # 'as.character(ocupacion_lidaplic___13) == "1"' = "ocupacion_lidaplic_otro",
  # 'as.character(grupo_social_lidaplic___9) == "1"' = "grupo_social_lidaplic_otro",
  # 'as.character(grupo_social_lidaplic___3) == "1"' = "pueblo_originario_otro",
  
  'suppressWarnings(as.numeric(csri_eve_pb_psiq)) > 0' = "csri_pago_psiq",
  'suppressWarnings(as.numeric(csri_eve_pb_mg)) > 0' = "csri_pago_mg",
  'suppressWarnings(as.numeric(csri_eve_pb_mi)) > 0' = "csri_pago_mi",
  'suppressWarnings(as.numeric(csri_eve_pb_mf)) > 0' = "csri_pago_mf",
  'suppressWarnings(as.numeric(csri_eve_pb_card)) > 0' = "csri_pago_card",
  'suppressWarnings(as.numeric(csri_eve_pb_nefr)) > 0' = "csri_pago_nefr",
  'suppressWarnings(as.numeric(csri_eve_pb_cg)) > 0' = "csri_pago_cg",
  'suppressWarnings(as.numeric(csri_eve_pb_endo)) > 0' = "csri_pago_endo",
  'suppressWarnings(as.numeric(csri_eve_pb_enf)) > 0' = "csri_pago_enf",
  'suppressWarnings(as.numeric(csri_eve_pb_ts)) > 0' = "csri_pago_ts",
  'suppressWarnings(as.numeric(csri_eve_pb_nut)) > 0' = "csri_pago_nut",
  'suppressWarnings(as.numeric(csri_eve_pb_psic)) > 0' = "csri_pago_psic",
  'suppressWarnings(as.numeric(csri_eve_pb_mt)) > 0' = "csri_pago_mt",
  'suppressWarnings(as.numeric(csri_eve_pb_odo)) > 0' = "csri_pago_odo",
  'suppressWarnings(as.numeric(csri_eve_pb_opt)) > 0' = "csri_pago_opt",
  'suppressWarnings(as.numeric(csri_eve_pb_otr1)) > 0' = "csri_pago_otr1",
  'suppressWarnings(as.numeric(csri_eve_pb_otr2)) > 0' = "csri_pago_otr2",
  'suppressWarnings(as.numeric(csri_eve_pb_otr3)) > 0' = "csri_pago_otr3",
  'suppressWarnings(as.numeric(csri_eve_pb_otr4)) > 0' = "csri_pago_otr4",
  'suppressWarnings(as.numeric(csri_eve_pb_otr5)) > 0' = "csri_pago_otr5"
)


## Función de revisión --------------------------------------------------------

show_if_check <- function(data, rules) {
  
  detail <- bind_rows(lapply(names(rules), function(condition) {
    
    # Evaluar la condición sobre todas las filas de la base
    apply_eval <- eval(parse(text = condition), envir = data)
    
    if (length(apply_eval) == 1) {
      apply_eval <- rep(apply_eval, nrow(data))
    }
    
    if (length(apply_eval) != nrow(data)) {
      stop(paste("La condición no se pudo evaluar correctamente:", condition))
    }
    
    bind_rows(lapply(rules[[condition]], function(variable) {
      
      if (!variable %in% names(data)) {
        stop(paste("No se encontró la variable:", variable))
      }
      
      value <- trimws(as.character(data[[variable]]))
      has_data <- !is.na(value) & value != ""
      
      tibble(
        record_id = data$record_id,
        variable = variable,
        condition_apply_eval = apply_eval,
        has_data = has_data,
        status = case_when(
          is.na(apply_eval) ~ "No evaluable",
          apply_eval & has_data ~ "OK: condición aplica y tiene datos",
          apply_eval & !has_data ~ "REVISAR: condición aplica y no tiene datos",
          !apply_eval & has_data ~ "REVISAR: condición no aplica y tiene datos",
          TRUE ~ "OK: condición no aplica y está vacío"
        )
      )
    }))
  }))
  
  summary_out <- detail |>
    group_by(variable) |>
    summarise(
      apply_eval_with_data = sum(condition_apply_eval & has_data, na.rm = TRUE),
      apply_eval_without_data = sum(condition_apply_eval & !has_data, na.rm = TRUE),
      no_apply_eval_with_data = sum(!condition_apply_eval & has_data, na.rm = TRUE),
      no_apply_eval_without_data = sum(!condition_apply_eval & !has_data, na.rm = TRUE),
      no_evaluable = sum(is.na(condition_apply_eval)),
      .groups = "drop"
    )
  
  revision <- detail |>
    filter(
      is.na(condition_apply_eval) |
        (condition_apply_eval & !has_data) |
        (!condition_apply_eval & has_data)
    )
  
  message("summary_out de verificación Show if:")
  print(summary_out)
  
  if (nrow(revision) == 0) {
    message("No se encontraron inconsistencias en las conditiones Show if.")
  } else {
    message("Registros que necesitan revisión:")
    print(revision)
  }
  
  invisible(list(
    summary_out = summary_out,
    detail = detail,
    revision = revision
  ))
}

## Ejecutar -------------------------------------------------------------------

reporte_show_if <- show_if_check(
  data = data_bond,
  rules = rules_show_if
)



