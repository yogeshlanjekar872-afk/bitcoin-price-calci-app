from bottle import * 
import requests

application = Bottle()



@application.route("/", method = ["POST", "GET"])
def home():
	if request.method == "POST":
		try :
			noc = float(request.POST.get("noc"))
		except ValueError:
			msg  = "noc shud be in number only"
			return template("home.tpl", msg = msg)
		curr = request.POST.get("curr")
		try  :
			url ="https://api.coingecko.com/api/v3/simple/price?ids=bitcoin&vs_currencies=" + curr 	
			res = requests.get(url)
			if res.status_code == 200:
				date = res.json()
				rate = date ["bitcoin"][curr]
				famt = noc * rate
				msg = "amount to be paid " + str(round(famt,2))
				return template("home.tpl", msg = msg)
			else :
				msg =  "check status code "+ str(round(res.status_code))
				return template("home.tpl", msg = msg)
		except Exception as e :
			msg  = "issue"	+ str(e)
			return template("home.tpl", msg = msg)

	
	else :
		return template("home.tpl", msg = "")


