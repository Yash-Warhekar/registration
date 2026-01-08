<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <title>Welcome</title>
     <script src="https://cdn.tailwindcss.com"></script>
</head>
<body>

<div class="min-h-screen bg-gray-100 p-6">


<div class="max-w-6xl mx-auto bg-white shadow-md rounded-lg p-6">

    <div class="flex justify-between items-center mb-6">
        <h2 class="text-2xl font-semibold text-gray-800">
            Welcome, ${userName}!
        </h2>

        <a href="logout"
           class="bg-red-500 text-white px-4 py-2 rounded-md text-sm">
            Logout
        </a>
    </div>

    <h3 class="text-xl font-medium text-gray-700 mb-4">
        Registered Employees
    </h3>


    <div class="overflow-x-auto">
        <table class="min-w-full border border-gray-200 rounded-lg overflow-hidden">
            <thead class="bg-gray-100">
                <tr class="text-left text-sm text-gray-700">
                    <th class="px-4 py-2 border">ID</th>
                    <th class="px-4 py-2 border">Name</th>
                    <th class="px-4 py-2 border">Gender</th>
                    <th class="px-4 py-2 border">City</th>
                    <th class="px-4 py-2 border">State</th>
                    <th class="px-4 py-2 border">Login ID</th>
                    <th class="px-4 py-2 border">Created</th>
                </tr>
            </thead>

            <tbody class="text-sm text-gray-600">
                <c:forEach var="emp" items="${employees}">
                    <tr class="hover:bg-gray-50">
                        <td class="px-4 py-2 border">${emp.empId}</td>
                        <td class="px-4 py-2 border">${emp.name}</td>
                        <td class="px-4 py-2 border">${emp.gender}</td>
                        <td class="px-4 py-2 border">${emp.city}</td>
                        <td class="px-4 py-2 border">${emp.state}</td>
                        <td class="px-4 py-2 border">${emp.loginId}</td>
                        <td class="px-4 py-2 border">${emp.createdAt}</td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </div>

</div>



</div>


</body>
</html>
