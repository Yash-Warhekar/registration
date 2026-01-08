<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <title>Employee Registration</title>
	<script src="https://cdn.tailwindcss.com"></script>
</head>
<body>
<div  class="min-h-screen bg-gray-100 flex  flex-col items-center justify-center ">
<h2 class="text-2xl font-bold text-center text-gray-800 mb-6">
        Employee Registration
    </h2>

<c:if test="${not empty message}">
	<div class="mb-4 rounded-md bg-green-100 text-green-700 px-4 py-2 text-sm">
		${message}
    </div>
</c:if>


<c:if test="${not empty error}">
	<div class="mb-4 rounded-md bg-red-100 text-red-700 px-4 py-2 text-sm">
		${error}
	</div>
</c:if>
    
    
<form action="saveEmployee" method="post" class="space-y-4">

	<div>
		<label class="block text-sm font-medium text-gray-600">Name</label>
		<input type="text" name="name" required class="mt-1 w-full rounded-md border border-gray-300 px-3 py-2"/>
	</div>

	<div>
		<label class="block text-sm font-medium text-gray-600">Date of Birth</label>
		<input type="date" name="dob" required class="mt-1 w-full rounded-md border border-gray-300 px-3 py-2"/>
	</div>

	<div>
		<label class="block text-sm font-medium text-gray-600">Gender</label>
		<select name="gender" required class="mt-1 w-full rounded-md border border-gray-300 px-3 py-2">
                <option>Other</option>
                <option>Male</option>
                <option>Female</option>
		</select>
	</div>

	<div>
		<label class="block text-sm font-medium text-gray-600">Address</label>
		<input type="text" name="address" required class="mt-1 w-full rounded-md border border-gray-300 px-3 py-2"/>
	</div>

	<div class="grid grid-cols-2 gap-4">
		<div>
			<label class="block text-sm font-medium text-gray-600">City</label>
			<input type="text" name="city" required class="mt-1 w-full rounded-md border border-gray-300 px-3 py-2"/>
		</div>
		<div>
			<label class="block text-sm font-medium text-gray-600">State</label>
            <input type="text" name="state" required class="mt-1 w-full rounded-md border border-gray-300 px-3 py-2"/>
        </div>
	</div>

	<div>
		<label class="block text-sm font-medium text-gray-600">Login ID</label>
		<input type="text" name="loginId" required class="mt-1 w-full rounded-md border border-gray-300 px-3 py-2"/>
	</div>

	<div>
		<label class="block text-sm font-medium text-gray-600">Password</label>
		<input type="password" name="password" required class="mt-1 w-full rounded-md border border-gray-300 px-3 py-2"/>
	</div>

	<button type="submit" class="w-full bg-blue-600 text-white font-semibold py-2 rounded-md">Register</button>

</form>


<p class="text-center text-sm text-gray-600 mb-6 mt-6">Already registered?<a href="login" class="text-blue-600"> Go to Login</a></p>

</div>
</body>



</html>
