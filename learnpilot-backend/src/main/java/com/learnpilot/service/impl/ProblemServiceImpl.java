package com.learnpilot.service.impl;

import com.learnpilot.common.UserContext;
import com.learnpilot.dto.ProblemDTO;
import com.learnpilot.entity.ProblemRecord;
import com.learnpilot.mapper.ProblemMapper;
import com.learnpilot.service.ProblemService;
import com.learnpilot.vo.ProblemVO;
import org.springframework.beans.BeanUtils;
import org.springframework.stereotype.Service;

import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

@Service
public class ProblemServiceImpl implements ProblemService {

    private final ProblemMapper problemMapper;

    public ProblemServiceImpl(ProblemMapper problemMapper) {
        this.problemMapper = problemMapper;
    }

    @Override
    public ProblemVO create(ProblemDTO problemDTO) {
        Long userId= UserContext.getUserId();
        ProblemRecord problemRecord = new ProblemRecord();
        BeanUtils.copyProperties(problemDTO,problemRecord);
        problemRecord.setUserId(userId);
        if(problemRecord.getStatus()==null){
            problemRecord.setStatus(0);
        }
        if(problemRecord.getIsFavorite()==null){
            problemRecord.setIsFavorite(0);
        }
        problemMapper.insert(problemRecord);
        ProblemRecord saved=problemMapper.selectById(problemRecord.getId(),userId);
        return toVO(saved);
    }

    @Override
    public Map<String, Object> list(Integer page, Integer pageSize, String difficulty, String algorithmTag, Integer status, String keyword) {
        Long userId= UserContext.getUserId();
        Integer offset = (page-1)*pageSize;
        List<ProblemVO> records = problemMapper.selectPage(
                userId,       // 1. Long
                difficulty,   // 2. String
                algorithmTag,  // 3. String
                status,       // 4. Integer
                keyword,      // 5. String
                offset,       // 6. int
                pageSize      // 7. int
        );
        Long total=problemMapper.count(
                userId,
                difficulty,
                algorithmTag,
                status,
                keyword
        );
        Map<String,Object> result=new HashMap<>();
        result.put("total",total);
        result.put("records",records);
        return result;
    }

    @Override
    public ProblemVO getById(Long id) {
        Long userId= UserContext.getUserId();
        ProblemRecord problemRecord = problemMapper.selectById(id,userId);
        if(problemRecord==null){
            throw new RuntimeException("刷题记录不存在");
        }
        return toVO(problemRecord);
    }

    @Override
    public ProblemVO update(Long id, ProblemDTO problemDTO) {
        Long userId= UserContext.getUserId();
        ProblemRecord oldRecord = problemMapper.selectById(id,userId);
        if(oldRecord==null){
            throw new RuntimeException("刷题记录不存在");
        }
        ProblemRecord problemRecord = new ProblemRecord();
        BeanUtils.copyProperties(problemDTO,problemRecord);
        problemRecord.setUserId(userId);
        problemRecord.setId(id);
        if(problemRecord.getStatus()==null){
            problemRecord.setStatus(oldRecord.getStatus());
        }
        if(problemRecord.getIsFavorite()==null){
            problemRecord.setIsFavorite(oldRecord.getIsFavorite());
        }
        problemMapper.updateById(problemRecord);
        return toVO(problemRecord);
    }

    @Override
    public void delete(Long id) {
        Long userId= UserContext.getUserId();
        ProblemRecord problemRecord = problemMapper.selectById(id,userId);
        if(problemRecord==null){
            throw new RuntimeException("刷题记录不存在");
        }
        problemMapper.deleteById(id,userId);

    }

    @Override
    public ProblemVO toggleFavorite(Long id) {
        Long userId= UserContext.getUserId();
        ProblemRecord problemRecord = problemMapper.selectById(id,userId);
        if(problemRecord==null){
            throw new RuntimeException("刷题记录不存在");
        }
        Integer currentFavorite=problemRecord.getIsFavorite();
        Integer newFavorite=currentFavorite!=null&&currentFavorite==1?0:1;
        problemRecord.setIsFavorite(newFavorite);
        problemMapper.updateFavorite(id,userId,newFavorite);
        return toVO(problemRecord);

    }
    private ProblemVO toVO(ProblemRecord problemRecord) {
        if (problemRecord == null) {
            return null;
        }
        ProblemVO problemVO = new ProblemVO();
        BeanUtils.copyProperties(problemRecord, problemVO);
        return problemVO;
    }
}
