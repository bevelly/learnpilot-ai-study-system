package com.learnpilot.service;

import com.learnpilot.dto.ProblemDTO;
import com.learnpilot.vo.ProblemVO;

import java.util.List;
import java.util.Map;

public interface ProblemService {
    ProblemVO create(ProblemDTO problemDTO);
    Map<String,Object> list(Integer page, Integer pageSize, String difficulty, String algorithmTag, Integer status, String keyword);
    ProblemVO getById(Long id);
    ProblemVO update(Long id,ProblemDTO problemDTO);
    void delete(Long id);
    ProblemVO toggleFavorite(Long id);
}
