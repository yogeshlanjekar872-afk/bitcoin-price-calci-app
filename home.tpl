<html>
	<head>
		<title>
			bitcoin  app
		</title>
		<style>
			*{
				
				font-size : 40px;
				text-align : center;
				font-family : Cambria; 
				}
			body {
					background-color : lightblue;

				}
			.fc{
				border : solid;
				padding: 1%;
				width : 70%;
				margin : auto ;
				border-radius : 30px;
				background-color : white;
				}
			input[type = radio]{

				height : 20px;
				width : 2%;			
	}
	
		</style>
	</head>
	<body>
		<h1>
			bitcoin app
		</h1>
		<div class= "fc">
			<form method = "POST">
				<label>number of coins </label>
				<br/>
				<input type = "number"
						step = 0.01
						name = "noc"
						placeholder = "enter number of coin"
						required 
						min = "0"
						/>
				<br/><br/>
				<label>select one </label>
				<br/>
				<input type = "radio"
						name = "curr"
						value = "inr"
						checked = true/>INR
				<input type = "radio"
						name = "curr"
						value = "usd"
						/>USD
				<input type = "radio"
						name = "curr"
						value = "gbp"
						/>GBP

				<br/><br/>
				<input type = "submit"
							value = "find amount" />
			</form>
		</div>
		<h2> {{ msg }}</h2> 
	</body>
</html>