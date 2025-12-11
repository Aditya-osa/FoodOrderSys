<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Error</title>
</head>
<body>
    <h2 style="color:red;">Something went wrong!</h2>
    <p>${requestScope.errorMessage}</p>
</body>
</html>
