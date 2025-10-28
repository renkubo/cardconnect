package com.cardconnect.config;

import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.security.config.annotation.web.builders.HttpSecurity;
import org.springframework.security.config.annotation.web.configuration.EnableWebSecurity;
import org.springframework.security.web.SecurityFilterChain;

@Configuration
@EnableWebSecurity
public class SecurityConfig {

	@Bean
	public SecurityFilterChain securityFilterChain(HttpSecurity http) throws Exception {

		http
				// アクセス制御設定
				.authorizeHttpRequests(auth -> auth
						.requestMatchers("/", "/login", "/error", "/css/**", "/js/**", "/images/**").permitAll()
						.anyRequest().authenticated())

				// OAuth2 ログイン設定
				.oauth2Login(oauth2 -> oauth2
						.loginPage("/login") // カスタムログインページ
						.defaultSuccessUrl("/dashboard", true) // 認証成功後のリダイレクト先
						.failureUrl("/login?error=true") // 認証失敗時
				)

				// ログアウト設定
				.logout(logout -> logout
						.logoutUrl("/logout")
						.logoutSuccessUrl("/login?logout=true")
						.invalidateHttpSession(true)
						.clearAuthentication(true)
						.deleteCookies("JSESSIONID"))

				// CSRF対策（フォーム投稿やREST連携を考慮）
				.csrf(csrf -> csrf.ignoringRequestMatchers("/api/**"));

		return http.build();
	}
}
