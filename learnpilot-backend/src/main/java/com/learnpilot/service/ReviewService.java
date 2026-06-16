package com.learnpilot.service;

import com.learnpilot.dto.ReviewDTO;
import com.learnpilot.vo.ReviewVO;

import java.util.List;
import java.util.Map;

public interface ReviewService {
    ReviewVO create(ReviewDTO reviewDTO);
    List<ReviewVO> today();
    Map<String,Object> list(Integer page, Integer pageSize);
    ReviewVO getById(Long id);
    ReviewVO update(Long id,ReviewDTO reviewDTO);
    ReviewVO finish(Long id,ReviewDTO reviewDTO);
    void delete(Long id);


}
