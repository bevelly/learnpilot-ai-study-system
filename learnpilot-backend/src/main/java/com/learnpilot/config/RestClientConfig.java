package com.learnpilot.config;

import com.learnpilot.service.AiService;
import lombok.RequiredArgsConstructor;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.web.client.RestClient;

@Configuration
@RequiredArgsConstructor
public class RestClientConfig {
    private final AiProperties aiProperties;

    @Bean
    public RestClient aiRestClient(){
        return RestClient.builder()
                .baseUrl(aiProperties.getBaseUrl())
                .build();
    }
}
