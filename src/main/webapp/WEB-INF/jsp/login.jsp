<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <title>Login</title>
    
<script src="https://cdn.tailwindcss.com"></script>
</head>
<body>
<div class="min-h-screen bg-gray-100 flex flex-col items-center border-blue-200  justify-center">
<h2 class="text-2xl font-bold text-center text-gray-800 mb-6">
        Login
    </h2>


    <c:if test="${not empty error}">
        <div class="mb-4 rounded-md bg-red-100 text-red-700 px-4 py-2 text-sm">
            ${error}
        </div>
    </c:if>
    

<form action="validateLogin" method="post" class="space-y-4">
    	<div>
            <label class="block text-sm font-medium text-gray-600">Login ID</label>
            <input type="text" name="loginId" required class="mt-1 w-full rounded-md border border-gray-300 px-3 py-2"/>
        </div>
        
    
    
	    <div>
			<label class="block text-sm font-medium text-gray-600">Password</label>
			<input type="password" name="password" required class="mt-1 w-full rounded-md border border-gray-300 px-3 py-2"/>
	    </div>
    
    
        <button type="submit" class="w-full bg-blue-600 hover:bg-blue-700 text-white font-semibold py-2">
            Login
        </button>
</form>


<a href="register">Register</a>

</div>
</body>
</html>
