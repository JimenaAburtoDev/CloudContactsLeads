from flask import Flask, render_template, request, redirect
import pymysql
from config import *

app = Flask(__name__)

def get_connection():
    return pymysql.connect(
        host="cloudcontacts.clwj4x4mzhnj.us-east-1.rds.amazonaws.com",
        user="admin",
        password="jimena241025",
        database="cloudcontacts"
    )
@app.route('/')
def inicio():
    return render_template('index.html')

@app.route('/guardar', methods=['POST'])
def guardar():

    nombre = request.form['nombre']
    correo = request.form['correo']
    telefono = request.form['telefono']
    interes = request.form['interes']

    conexion = get_connection()

    cursor = conexion.cursor()

    sql = """
    INSERT INTO leads
    (nombre, correo, telefono, interes)
    VALUES (%s,%s,%s,%s)
    """

    cursor.execute(
        sql,
        (nombre, correo, telefono, interes)
    )

    conexion.commit()

    cursor.close()
    conexion.close()

    return redirect('/')

if __name__ == '__main__':
    app.run(
        host='0.0.0.0',
        port=5000,
        debug=True
    )