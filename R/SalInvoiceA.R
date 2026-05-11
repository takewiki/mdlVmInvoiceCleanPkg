
#' 查询SalInvoiceA
#'
#' @param token

#' @param token
#'
#' @param FStartDate
#' @param FEndDate
#' @param FInvoice
#'
#' @return 无返回值
#' @export
#'
#' @examples
#' SalInvoiceA_select()
SalInvoiceA_select<- function(erp_token,FInvoice,FStartDate,FEndDate) {

  sql=paste0("exec rds_proc_vm_SalInvoice_view  '",FInvoice,"','",FStartDate,"','",FEndDate,"'  ")

  res=tsda::sql_select2(token = erp_token,sql = sql)
  return(res)
}

#' 上传发票
#'
#' @param token

#' @param erp_token
#'
#' @return 无返回值
#' @export
#'
#' @examples
#' SalInvoiceA_upload()
SalInvoiceA_upload<- function(erp_token) {

  sql=paste0("
exec rds_proc_vm_SalInvoice_upload ")

  res=tsda::sql_update2(token = erp_token,sql_str = sql)
  return(res)
}

