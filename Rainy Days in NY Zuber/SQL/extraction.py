import requests as rqst
from bs4 import BeautifulSoup
import pandas as pd

url = 'https://practicum-content.s3.us-west-1.amazonaws.com/data-analyst-eng/moved_chicago_weather_2017.html'

respuesta = rqst.get(url)
soup = BeautifulSoup(respuesta.text, "html.parser")
tabla = soup.find("table", attrs = {"id": "weather_records"})

ffilas = []
filas = tabla.find_all('tr')

#Encontrar todos los nombres de los titulos
titulo =[]
for tt in filas[0].find_all('th'):
        titulo.append(tt.text.strip())

#Encontrar los datos
for fila in filas[1:]:
    celdas = fila.find_all('td')
    datos_fila = []

    for celda in celdas:
        datos_fila.append(celda.text.strip())
    ffilas.append(datos_fila)

weather_records = pd.DataFrame(ffilas, columns = titulo)

#Aunque este comando hace más rapido el programa, lo haré con for para practicar la extracción de recursos en linea
#weather_records = pd.read_html(str(tabla))[0]

print(weather_records)
