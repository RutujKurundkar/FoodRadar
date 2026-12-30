package com.cdac.config;

import java.io.IOException;

import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.core.annotation.Order;
import org.springframework.http.HttpMethod;
import org.springframework.security.authentication.AuthenticationManager;
import org.springframework.security.authentication.BadCredentialsException;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.authentication.dao.DaoAuthenticationProvider;
import org.springframework.security.config.annotation.authentication.configuration.AuthenticationConfiguration;
import org.springframework.security.config.annotation.web.builders.HttpSecurity;
import org.springframework.security.config.annotation.web.configurers.AbstractHttpConfigurer;
import org.springframework.security.config.http.SessionCreationPolicy;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.security.web.SecurityFilterChain;
import org.springframework.security.web.authentication.UsernamePasswordAuthenticationFilter;
import org.springframework.web.filter.OncePerRequestFilter;

import com.cdac.service.CustomUserDetailsService;
import com.cdac.service.CustomUserDetailsService.AccountPrincipal;
import com.cdac.service.InputRules;
import com.cdac.service.JwtService;

import jakarta.servlet.DispatcherType;
import jakarta.servlet.FilterChain;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@Configuration
public class SecurityConfig {
	public static String startPage(Authentication auth) {
		return auth.getAuthorities().stream().anyMatch(role -> role.getAuthority().equals("ROLE_ADMIN"))
				? "/admin/dashboard"
				: "/user/search";
	}

	@Bean
	PasswordEncoder passwordEncoder() {
		return new BCryptPasswordEncoder();
	}

	@Bean
	DaoAuthenticationProvider authenticationProvider(CustomUserDetailsService users, PasswordEncoder encoder) {
		DaoAuthenticationProvider provider = new DaoAuthenticationProvider(encoder) {
			@Override
			protected void additionalAuthenticationChecks(
					UserDetails user,
					UsernamePasswordAuthenticationToken authentication)
					throws org.springframework.security.core.AuthenticationException {
				if (!InputRules.validLoginEmail(authentication.getName())) {
					throw new BadCredentialsException(
							"Enter an email address that starts with a letter.");
				}
				super.additionalAuthenticationChecks(user, authentication);
			}
		};
		provider.setUserDetailsService(users);
		return provider;
	}

	@Bean
	AuthenticationManager authenticationManager(AuthenticationConfiguration config) throws Exception {
		return config.getAuthenticationManager();
	}

	@Bean
	@Order(1)
	SecurityFilterChain apiSecurity(HttpSecurity http, JwtService tokens, CustomUserDetailsService users)
			throws Exception {
		// API authority.
		http.securityMatcher("/api/**").csrf(AbstractHttpConfigurer::disable)
				.requestCache(AbstractHttpConfigurer::disable)
				
				.sessionManagement(session -> session.sessionCreationPolicy(SessionCreationPolicy.STATELESS))
				
				.addFilterBefore(new JwtAuthenticationFilter(tokens, users), UsernamePasswordAuthenticationFilter.class)
				
				.authorizeHttpRequests(auth -> auth.requestMatchers(HttpMethod.POST, "/api/auth/login").permitAll()
						
						.requestMatchers("/api/admin/**").hasRole("ADMIN")
						.requestMatchers(HttpMethod.POST, "/api/guides", "/api/guides/**").hasRole("ADMIN")
						.requestMatchers(HttpMethod.PUT, "/api/guides/**").hasRole("ADMIN")
						.requestMatchers(HttpMethod.DELETE, "/api/guides/**").hasRole("ADMIN")
						.anyRequest()
						.authenticated())
				
				.exceptionHandling(ex -> ex.authenticationEntryPoint((req, res, error) -> res.sendError(401))
						.accessDeniedHandler((req, res, error) -> res.sendError(403)));
		
		return http.build();
	}

	@Bean
	SecurityFilterChain webSecurity(HttpSecurity http, CustomUserDetailsService users, JwtService tokens)
			throws Exception {

		http.requestCache(AbstractHttpConfigurer::disable)

				// Authenticate browser requests using the JWT cookie.
				.addFilterBefore(new JwtAuthenticationFilter(tokens, users), UsernamePasswordAuthenticationFilter.class)

				// Validate the raw email before login processing.
				.addFilterBefore(new OncePerRequestFilter() {
					@Override
					protected void doFilterInternal(HttpServletRequest request,
							HttpServletResponse response, FilterChain chain)
							throws IOException, ServletException {

						if ("POST".equals(request.getMethod()) && "/login".equals(request.getServletPath())
								&& !InputRules.validLoginEmail(request.getParameter("username"))) {

							response.sendRedirect(request.getContextPath() + "/login?invalidEmail");
							return;
						}

						chain.doFilter(request, response);
					}
				}, UsernamePasswordAuthenticationFilter.class)

				.authorizeHttpRequests(
						auth -> auth.dispatcherTypeMatchers(DispatcherType.FORWARD, DispatcherType.ERROR).permitAll()

								.requestMatchers("/", "/login", "/register", "/css/**", "/js/**", "/images/**",
										"/vendor/**", "/error", "/access-denied")
								.permitAll()

								.requestMatchers("/admin/**").hasRole("ADMIN").requestMatchers("/user/**")
								.hasRole("USER").anyRequest().authenticated())

				// HomeController handles POST /login.
				.logout(logout -> logout.deleteCookies("FOODRADAR_TOKEN", "FOODRADAR_SESSION")
						.logoutSuccessUrl("/login?logout"))

				.exceptionHandling(ex -> ex.authenticationEntryPoint((req, res, error) -> {
					res.sendRedirect(req.getContextPath() + "/login?expired");
					
				}).accessDeniedHandler((req, res, error) -> {
					var auth = SecurityContextHolder.getContext().getAuthentication();

					boolean signedIn = auth != null && auth.getPrincipal() instanceof AccountPrincipal;

					if (!signedIn && !req.getServletPath().equals("/login")
							&& !req.getServletPath().equals("/register")) {

						res.sendRedirect(req.getContextPath() + "/login?expired");

					} else {
						res.setStatus(403);
						req.getRequestDispatcher("/WEB-INF/views/errors/access-denied.jsp").forward(req, res);
					}
				}));

		return http.build();
	}
}
