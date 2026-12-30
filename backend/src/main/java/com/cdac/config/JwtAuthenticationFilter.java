package com.cdac.config;

import io.jsonwebtoken.JwtException;	
import jakarta.servlet.FilterChain;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.Cookie;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.security.core.userdetails.UsernameNotFoundException;
import org.springframework.web.filter.OncePerRequestFilter;

import com.cdac.service.CustomUserDetailsService;
import com.cdac.service.JwtService;

import java.io.IOException;

public class JwtAuthenticationFilter extends OncePerRequestFilter {

	private static final String JWT_COOKIE_NAME = "FOODRADAR_TOKEN";

	private final JwtService tokens;
	private final CustomUserDetailsService users;

	public JwtAuthenticationFilter(JwtService tokens, CustomUserDetailsService users) {
		this.tokens = tokens;
		this.users = users;
	}

	@Override
	protected void doFilterInternal(HttpServletRequest request, HttpServletResponse response, FilterChain chain)
			throws ServletException, IOException {
		String token = extractToken(request);

		if (token != null && !token.isBlank()) {

			try {
				var claims = tokens.read(token);

				var user = users.loadUserByUsername(claims.getSubject());

				boolean validAccount = user.isEnabled()
						&& user.getAccountVersion().equals(claims.get("account", String.class));
				if (validAccount) {

					var authentication = UsernamePasswordAuthenticationToken.authenticated(user, null,
							user.getAuthorities());

					SecurityContextHolder.getContext().setAuthentication(authentication);
				}

			} catch (JwtException | IllegalArgumentException | UsernameNotFoundException ex) {

				SecurityContextHolder.clearContext();
			}
		}

		chain.doFilter(request, response);
	}
	
	 private String extractToken(HttpServletRequest request) {

	        // 1. First check Authorization: Bearer header.
	        String header = request.getHeader("Authorization");

	        if (header != null && header.startsWith("Bearer ")) {
	            return header.substring(7).trim();
	        }

	        // 2. If Bearer token is absent, check browser cookie.
	        Cookie[] cookies = request.getCookies();

	        if (cookies != null) {

	            for (Cookie cookie : cookies) {

	                if (JWT_COOKIE_NAME.equals(cookie.getName())) {
	                    return cookie.getValue();
	                }
	            }
	        }

	        return null;
	    }
//
//
//	String header = request.getHeader("Authorization");if(header!=null&&header.startsWith("Bearer "))
//	{
//		try {
//			var claims = tokens.read(header.substring(7));
//			var user = users.loadUserByUsername(claims.getSubject());
//			if (user.isEnabled() && user.getAccountVersion().equals(claims.get("account", String.class))) {
//				var auth = UsernamePasswordAuthenticationToken.authenticated(user, null, user.getAuthorities());
//				SecurityContextHolder.getContext().setAuthentication(auth);
//			}
//		} catch (JwtException | IllegalArgumentException | UsernameNotFoundException ex) {
//			SecurityContextHolder.clearContext();
//		}
//	}chain.doFilter(request,response);
}
