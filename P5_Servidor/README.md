\# Práctica 5 - Servidor con Flask (IROOM)



\## Grupo

\- <Juan Carlos Wan>



\*\*Titulación:\*\* <Grado en Ingeniería Telemática>



\*\*Horario de laboratorio:\*\* <Jueves a las 8:00>



\## Cómo arrancarlo

1\. Emulador: `python emulador/emuiroom.py` (puerto 8000)

2\. Sensores a la base de datos: `python iroom/sensor2dbs.py`

3\. Web: dentro de `iroom/`, `gunicorn -k gevent -w 4 -b 0.0.0.0:5000 iroom:app` (puerto 5000)



La tabla del recortador de URL se crea con `mysql -u adroom -p iroom < iroom/urls.sql`.

