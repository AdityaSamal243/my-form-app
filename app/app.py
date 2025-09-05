from flask import Flask, render_template, request

app = Flask(__name__)

@app.route('/')
def form():
    return render_template('index.html')

@app.route('/submit', methods=['POST'])
def submit():
    name = request.form['name']
    email = request.form['email']
    return f'Hello {name} ({email})! Thank you for submitting the form.'

if __name__ == '__main__':
    app.run(debug=True, host='0.0.0.0', port=5000)
