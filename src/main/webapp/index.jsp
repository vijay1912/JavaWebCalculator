<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Calculator</title>
</head>
<body>
<h1 style="text-align:center">Calculator</h1>
      <form action="firstHomePage" method="get">
<label>first number:</label>
<input type="number" name="n1" step="1" required />
<br />
<label>Second number : </label>
<input type="number" name="n2" step="1" required />
<br />
 <div>
<label>
<input type="radio" name="operation" value="add" required />addition
<br />
</label>
<label>
<input type="radio" name="operation" value="sub" />subtraction
<br />
</label>
<label>
<input type="radio" name="operation" value="mul" />product
<br />
</label>

 
</div>
<input type="submit" value="submit" />
</form>
</body>
</html>
