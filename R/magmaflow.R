set_magmaflow_path <- function(path) {
  if (!file.exists(path)) {
    stop("MagmaFlow path does not exist: ", path)
  }
  options(magmaflow.path = path)
  message("MagmaFlow path set to: ", path)
}

get_magmaflow_path <- function() {
  getOption("magmaflow.path")
}

check_java <- function() {
  result <- system("java -version", ignore.stderr = TRUE, ignore.stdout = TRUE)
  
  if (result == 0) {
    version_output <- system("java -version", intern = TRUE, ignore.stderr = FALSE)
    message("Java is installed:")
    message(paste(version_output, collapse = "\n"))
    return(TRUE)
  } else {
    message("Java is NOT installed or not in PATH")
    message("\nDownload from: https://www.oracle.com/java/technologies/downloads/")
    return(FALSE)
  }
}

mag_landragem <- function(results, 
                          magmaflow_path = getOption("magmaflow.path"),
                          output_file = tempfile(fileext = ".csv")) {
  
  if (inherits(results, "DESeqResults")) {
    export_data <- data.frame(
      gene = rownames(results),
      logFC = results$log2FoldChange,
      pvalue = results$pvalue,
      padj = results$padj,
      baseMean = results$baseMean,
      stringsAsFactors = FALSE
    )
  } else if (is.data.frame(results)) {
    export_data <- results
  } else {
    stop("results must be a DESeqResults object or data.frame")
  }
  
  export_data <- na.omit(export_data)
  write.csv(export_data, output_file, row.names = FALSE)
  message("Data exported to: ", output_file)
  message("Genes exported: ", nrow(export_data))
  
  if (is.null(magmaflow_path)) {
    stop("MagmaFlow path not set. Use set_magmaflow_path()")
  }
  
  launch_magmaflow(magmaflow_path, output_file)
  invisible(output_file)
}

export_and_visualize <- function(results, 
                                  magmaflow_path = getOption("magmaflow.path"),
                                  output_file = tempfile(fileext = ".csv")) {
  mag_landragem(results, magmaflow_path, output_file)
}

launch_magmaflow <- function(magmaflow_path, data_file) {
  magmaflow_path <- normalizePath(magmaflow_path, mustWork = TRUE)
  data_file <- normalizePath(data_file, mustWork = TRUE)
  os <- Sys.info()["sysname"]
  
  message("Launching MagmaFlow on ", os, "...")
  
  if (os == "Windows") {
    if (grepl("\\.jar$", magmaflow_path, ignore.case = TRUE)) {
      cmd <- sprintf('java -jar "%s" --volcano "%s"', magmaflow_path, data_file)
    } else {
      cmd <- sprintf('"%s" --volcano "%s"', magmaflow_path, data_file)
    }
    shell(cmd, wait = FALSE)
  } else if (os == "Darwin") {
    if (grepl("\\.app/?$", magmaflow_path)) {
      cmd <- sprintf('open -a "%s" --args --volcano "%s"', magmaflow_path, data_file)
    } else if (grepl("\\.jar$", magmaflow_path, ignore.case = TRUE)) {
      cmd <- sprintf('java -jar "%s" --volcano "%s"', magmaflow_path, data_file)
    } else {
      Sys.chmod(magmaflow_path, mode = "0755")
      cmd <- sprintf('"%s" --volcano "%s"', magmaflow_path, data_file)
    }
    system(cmd, wait = FALSE)
  } else {
    if (grepl("\\.jar$", magmaflow_path, ignore.case = TRUE)) {
      cmd <- sprintf('java -jar "%s" --volcano "%s"', magmaflow_path, data_file)
    } else {
      Sys.chmod(magmaflow_path, mode = "0755")
      cmd <- sprintf('"%s" --volcano "%s"', magmaflow_path, data_file)
    }
    system(cmd, wait = FALSE)
  }
  
  message("MagmaFlow launched!")
}