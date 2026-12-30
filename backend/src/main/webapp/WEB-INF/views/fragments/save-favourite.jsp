<%@ page pageEncoding="UTF-8" contentType="text/html; charset=UTF-8"%>
<%@ taglib prefix="fn" uri="jakarta.tags.functions"%>

<form method="post" action="${base}/user/favourites">
	<input type="hidden" name="${_csrf.parameterName}"
		value="${_csrf.token}"> <input type="hidden" name="placeId"
		value="${fn:escapeXml(place.id)}"> <input type="hidden"
		name="placeName" value="${fn:escapeXml(place.name)}">
	<button type="submit" class="secondary">Save to favourites</button>
</form>
