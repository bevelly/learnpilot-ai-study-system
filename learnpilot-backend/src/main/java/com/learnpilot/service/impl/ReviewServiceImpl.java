package com.learnpilot.service.impl;

import com.learnpilot.common.UserContext;
import com.learnpilot.dto.ReviewDTO;
import com.learnpilot.entity.ReviewRecord;
import com.learnpilot.mapper.ProblemMapper;
import com.learnpilot.mapper.ReviewMapper;
import com.learnpilot.service.ReviewService;
import com.learnpilot.vo.ReviewVO;
import lombok.RequiredArgsConstructor;
import org.springframework.beans.BeanUtils;
import org.springframework.stereotype.Service;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Service
@RequiredArgsConstructor
public class ReviewServiceImpl implements ReviewService {

    private final ReviewMapper reviewMapper;
    private final ProblemMapper problemMapper;


    @Override
    public ReviewVO create(ReviewDTO reviewDTO) {
        Long userId = UserContext.getUserId();

        if (problemMapper.selectById(reviewDTO.getProblemId(), userId) == null) {
            throw new RuntimeException("题目不存在，不能创建复盘记录");
        }
        Integer count=reviewMapper.countUnfinishedByProblemId(userId,reviewDTO.getProblemId());
        if(count!=null && count>0){
            throw new RuntimeException("该题已有带完成复盘,请先完成后再创建新的复盘");
        }

        ReviewRecord reviewRecord = new ReviewRecord();
        BeanUtils.copyProperties(reviewDTO, reviewRecord);

        reviewRecord.setUserId(userId);

        if (reviewRecord.getMasteryLevel() == null) {
            reviewRecord.setMasteryLevel(1);
        }

        if (reviewRecord.getReviewCount() == null) {
            reviewRecord.setReviewCount(0);
        }

        if (reviewRecord.getStatus() == null) {
            reviewRecord.setStatus(0);
        }

        if (reviewRecord.getNextReviewTime() == null) {
            reviewRecord.setNextReviewTime(LocalDateTime.now().plusDays(1));
        }

        reviewMapper.insert(reviewRecord);

        problemMapper.updateStatusByIdAndUserId(
                reviewDTO.getProblemId(),
                userId,
                2  // 2 = 需要复盘
        );

        ReviewRecord saved = reviewMapper.selectById(reviewRecord.getId(), userId);

        return toVO(saved);
    }

    @Override
    public Map<String,Object> list(Integer page, Integer pageSize) {

        Long userId = UserContext.getUserId();
        Integer offset = (page - 1) * pageSize;
        List<ReviewVO> records=reviewMapper.selectPage(userId,offset,pageSize);
        Long total=reviewMapper.count(userId);
        Map<String,Object> result=new HashMap<>();
        result.put("records",records);
        result.put("total",total);
        return result;

    }

    @Override
    public List<ReviewVO> today() {
        Long userId = UserContext.getUserId();


        return reviewMapper.selectDueReviews(userId, LocalDate.now());
    }

    @Override
    public ReviewVO getById(Long id) {
        Long userId = UserContext.getUserId();

        ReviewRecord reviewRecord = reviewMapper.selectById(id, userId);

        if (reviewRecord == null) {
            throw new RuntimeException("复盘记录不存在");
        }

        return toVO(reviewRecord);
    }

    @Override
    public ReviewVO update(Long id, ReviewDTO reviewDTO) {
        Long userId = UserContext.getUserId();

        ReviewRecord oldRecord = reviewMapper.selectById(id, userId);

        if (oldRecord == null) {
            throw new RuntimeException("复盘记录不存在");
        }

        if (problemMapper.selectById(reviewDTO.getProblemId(), userId) == null) {
            throw new RuntimeException("题目不存在，不能修改复盘记录");
        }

        ReviewRecord reviewRecord = new ReviewRecord();
        BeanUtils.copyProperties(reviewDTO, reviewRecord);

        reviewRecord.setId(id);
        reviewRecord.setUserId(userId);

        if (reviewRecord.getMasteryLevel() == null) {
            reviewRecord.setMasteryLevel(oldRecord.getMasteryLevel());
        }

        if (reviewRecord.getNextReviewTime() == null) {
            reviewRecord.setNextReviewTime(oldRecord.getNextReviewTime());
        }

        if (reviewRecord.getStatus() == null) {
            reviewRecord.setStatus(oldRecord.getStatus());
        }

        reviewMapper.updateById(reviewRecord);

        ReviewRecord updated = reviewMapper.selectById(id, userId);

        return toVO(updated);
    }

    @Override
    public ReviewVO finish(Long id, ReviewDTO reviewDTO) {
        Long userId = UserContext.getUserId();

        ReviewRecord oldRecord = reviewMapper.selectById(id, userId);

        if (oldRecord == null) {
            throw new RuntimeException("复盘记录不存在");
        }

        ReviewRecord reviewRecord = new ReviewRecord();
        BeanUtils.copyProperties(reviewDTO, reviewRecord);

        reviewRecord.setId(id);
        reviewRecord.setUserId(userId);

        if (reviewRecord.getReviewContent() == null) {
            reviewRecord.setReviewContent(oldRecord.getReviewContent());
        }

        if (reviewRecord.getMasteryLevel() == null) {
            reviewRecord.setMasteryLevel(oldRecord.getMasteryLevel());
        }

        if (reviewRecord.getNextReviewTime() == null) {
            reviewRecord.setNextReviewTime(calculateNextReviewTime(reviewRecord.getMasteryLevel()));
        }

        reviewRecord.setStatus(1);

        reviewMapper.finishReview(reviewRecord);

        Integer masteryLevel = reviewRecord.getMasteryLevel();
        Integer problemStatus = masteryLevel >= 4 ? 1 : 2;
        problemMapper.updateStatusByIdAndUserId(
                oldRecord.getProblemId(),
                userId,
                problemStatus
        );

        ReviewRecord updated = reviewMapper.selectById(id, userId);

        return toVO(updated);
    }

    @Override
    public void delete(Long id) {
        Long userId = UserContext.getUserId();

        ReviewRecord reviewRecord = reviewMapper.selectById(id, userId);

        if (reviewRecord == null) {
            throw new RuntimeException("复盘记录不存在");
        }

        reviewMapper.deleteById(id, userId);
    }

    private LocalDateTime calculateNextReviewTime(Integer masteryLevel) {
        if (masteryLevel == null) {
            return LocalDateTime.now().plusDays(1);
        }

        return switch (masteryLevel) {
            case 1 -> LocalDateTime.now().plusDays(1);
            case 2 -> LocalDateTime.now().plusDays(2);
            case 3 -> LocalDateTime.now().plusDays(4);
            case 4 -> LocalDateTime.now().plusDays(7);
            case 5 -> LocalDateTime.now().plusDays(14);
            default -> LocalDateTime.now().plusDays(1);
        };
    }

    private ReviewVO toVO(ReviewRecord reviewRecord) {
        if (reviewRecord == null) {
            return null;
        }

        ReviewVO reviewVO = new ReviewVO();
        BeanUtils.copyProperties(reviewRecord, reviewVO);
        return reviewVO;
    }


}
