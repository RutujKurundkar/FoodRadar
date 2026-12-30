package com.cdac.controller;

import java.time.Duration;

import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseCookie;
import org.springframework.security.authentication.AuthenticationManager;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.AuthenticationException;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseStatus;

import com.cdac.config.SecurityConfig;
import com.cdac.dto.RegisterRequest;
import com.cdac.service.AccountService;
import com.cdac.service.CustomUserDetailsService.AccountPrincipal;
import com.cdac.service.InputRules;
import com.cdac.service.JwtService;
import com.cdac.service.PasswordRules;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.validation.Valid;

@Controller
public class HomeController {
    private final AccountService accounts;
    private final AuthenticationManager authenticationManager;
    private final JwtService jwtService;

    public HomeController(
            AccountService accounts,
            AuthenticationManager authenticationManager,
            JwtService jwtService) {

        this.accounts = accounts;
        this.authenticationManager = authenticationManager;
        this.jwtService = jwtService;
    }
    
    @GetMapping("/")
    public String home() { return "home"; }

    @GetMapping("/login")
    public String login(Authentication auth) {
        return auth == null ? "auth/login" : "redirect:" + SecurityConfig.startPage(auth);
    }
    
    @PostMapping("/login")
    public String loginPost(
            @RequestParam String username,
            @RequestParam String password,
            HttpServletRequest request,
            jakarta.servlet.http.HttpServletResponse response) {

        try {
            Authentication authentication = authenticationManager.authenticate(
                    new UsernamePasswordAuthenticationToken(username, password)
            );

            AccountPrincipal account =
                    (AccountPrincipal) authentication.getPrincipal();

            String role = authentication.getAuthorities()
                    .stream()
                    .map(authority -> authority.getAuthority())
                    .filter(authority -> authority.startsWith("ROLE_"))
                    .map(authority -> authority.substring(5))
                    .findFirst()
                    .orElseThrow(() ->
                            new IllegalStateException("User role not found"));

            String token = jwtService.generateToken(account, role);

            ResponseCookie cookie = ResponseCookie.from("FOODRADAR_TOKEN", token)
                    .httpOnly(true)
                    .secure(request.isSecure())
                    .sameSite("Lax")
                    .path("/")
                    .maxAge(Duration.ofHours(8))
                    .build();

            response.addHeader("Set-Cookie", cookie.toString());

            return "redirect:" + SecurityConfig.startPage(authentication);

        } catch (AuthenticationException ex) {
            return "redirect:/login?error";
        }
    }

    @GetMapping("/register")
    public String register(Model model, Authentication auth) {
        if (auth != null) return "redirect:" + SecurityConfig.startPage(auth);
        model.addAttribute("registerRequest", new RegisterRequest());
        return "auth/register";
    }

    @PostMapping("/register")
    public String registerPost(@Valid @ModelAttribute RegisterRequest request, BindingResult result,
                               Authentication auth) {
        if (auth != null) return "redirect:" + SecurityConfig.startPage(auth);
        if (result.hasErrors()) return "auth/register";
        try {
            accounts.register(request);
            return "redirect:/login?registered";
        } catch (IllegalArgumentException ex) {
            String field = switch (ex.getMessage()) {
                case InputRules.NAME_ERROR -> "name";
                case InputRules.EMAIL_ERROR, InputRules.DUPLICATE -> "email";
                case PasswordRules.MESSAGE -> "password";
                default -> "confirmPassword";
            };
            result.rejectValue(field, "invalid", ex.getMessage());
            return "auth/register";
        }
    }

    @GetMapping("/access-denied")
    @ResponseStatus(HttpStatus.FORBIDDEN)
    public String denied() { return "errors/access-denied"; }
}
