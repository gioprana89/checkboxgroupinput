

#library(webr)


#library(plyr)
library(readxl)
#library(openxlsx)
#library(data.table)
library(shiny)
#library(shinyAce)
#source("chooser.R")

#library(lavaan)

#library(mnormt)
#library(curl)
#library(plspm)
library(shinycssloaders)
library(shiny)


library(DT)
library(data.table)

#library(leaflet)
#library(sf)


########################################
########UI (User Interface)#############
########################################

modul_peta_ui <- function(id) {
  
  
  
  ns <- NS(id)
  
  fluidPage(
  
    
    h3("TRIK-TRIK R-SHINY: checkboxGroupInput",
       style="color:red; text-align:center"),
    
    br(),
    br(),
    br(),
    
    
    
    
    
    
    
    
    sidebarLayout(
      
      sidebarPanel(width = 2,
                   
                   textAreaInput(ns("get_variabel"), "Input Variable(s)", value = "Jenis Kelamin\nPendidikan\nUsia Orang Tua", height = 350, width = 260)
                   
                   
      ), #Akhir sidebarPanel
      
      
      
      
      mainPanel(width = 10,
                
                
                uiOutput(ns("pemilihan_variabel_checkboxGroupInput")),
                
                br(),
                
                
                verbatimTextOutput(ns("cetak_variabel")),
                
                
                #verbatimTextOutput("tes"),
                
                
      ) #Akhir mainpanel
      
      
      
    ), #Akhir sidebar layout
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    br()
    
  ) #Akhir Fluidpage
  
  
} #Akhir dari modul_peta_ui

#Akhir dari modul_peta_ui
#Akhir dari modul_peta_ui
#Akhir dari modul_peta_ui
#Akhir dari modul_peta_ui











































































########################################
################Server##################
########################################



modul_peta_server <- function(input, output, session) {
  
  
  
  
  
  
  
  
  output$tes <- renderPrint({  
    
    
    #get_variabel <- read.csv(text=input$get_variabel, header = FALSE, sep="", na.strings=c("","NA","."))
    #get_variabel = unlist(get_variabel)
    
    get_variabel = input$get_variabel
    get_variabel = strsplit(get_variabel, "\n")
    get_variabel = unlist(get_variabel)
    
    
    print(get_variabel)
    
    
  })
  
  
  
  
  kirim_nama <- function()
  {
    
    get_variabel = input$get_variabel
    get_variabel = strsplit(get_variabel, "\n")
    get_variabel = unlist(get_variabel)
    
    
    return(get_variabel)
    
  }
  
  
  
  output$pemilihan_variabel_checkboxGroupInput <- renderUI({
    
    
    
    checkboxGroupInput(session$ns("terpilih_checkboxGroupInput"), label="Pilih yang Anda Input:", choices = c( kirim_nama()), selected=c())
    
    
    
    
  })
  
  
  
  
  
  
  
  
  
  output$cetak_variabel <- renderPrint({  
    
    
    
    
    get_variabel = input$terpilih_checkboxGroupInput
    get_variabel = unlist(get_variabel)
    
    
    print(get_variabel)
    
    
  })
  
  
  
  
  
  
  
  
  
  
  
  
  
  
} #akhir dari modul_peta_server

#akhir dari modul_peta_server
#akhir dari modul_peta_server
#akhir dari modul_peta_server

















































































ui <- fluidPage(
  
  
  #includeHTML("intro_home.html"),
  
  
  uiOutput("modul_peta"),
  
  
  br()
  
) #Akhir dari UI











server <- function(input, output) {
  
  
  
  
  
  output$modul_peta <- renderUI({
    
    
    
    #source("module//modul_peta.R")
    callModule(module = modul_peta_server, id = "modul_peta")
    modul_peta_ui(id = "modul_peta")
    
    
    
  })
  
  
  
  
  
  
  
  
  
  
  
} #Akhir dari server










shinyApp(ui, server)














