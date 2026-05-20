# EVALUACIÓN MÓDULO 2

La evaluación del Módulo 2 consta de dos ejercicios cuyo objetivo es evaluar las competencias adquiridas por cada alumna:

* Dominar las queries básicas: SELECT; UPDATE; DELETE; INSERT 
* Dominar las funciones groupby, where y `having``
* Dominar el uso de joins (incluyendo union y `union all``)*
* Apis 
* Python + MySQL 
* Dominar el uso de subconsultas

## EJERCICIO 1

#### Objetivo: extraer datos de películas utilizando una API, almacenarlos en un DataFrame y finalmente crear una base de datos con la estructura adecuada. 

Empezaremos instalando todas las bibliotecas necesarias:

```bash
import requests
import pandas as pd
import mysql.connector 
from mysql.connector import Error
import numpy as np
import json
```
Usamos la API de la siguiente manera
```bash
url = "https://beta.adalab.es/resources/apis/pelis/pelis.json"


datos = requests.get(url)
print(datos.status_code)
print(datos.content)

datos_films = datos.json()
print(datos_films)
```


Para ver la información en formato dataframe:



```bash

```bash
df_datos_films = pd.DataFrame(datos_films)
df_datos_films
```


## Usage

```python
import foobar

# returns 'words'
foobar.pluralize('word')

# returns 'geese'
foobar.pluralize('goose')

# returns 'phenomenon'
foobar.singularize('phenomena')
```

## Contributing

Pull requests are welcome. For major changes, please open an issue first
to discuss what you would like to change.

Please make sure to update tests as appropriate.

## License