package egovframework.com.pohangTp.company.service.impl;

import java.math.BigDecimal;
import java.util.List;

import javax.annotation.Resource;

import org.springframework.stereotype.Service;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.fdl.idgnr.EgovIdGnrService;
import egovframework.com.pohangTp.company.service.TbSpmgsupbsnsrecsService;
import egovframework.com.pohangTp.company.service.TbSpmgsupbsnsrecsDefaultVO;
import egovframework.com.pohangTp.company.service.TbSpmgsupbsnsrecsVO;
import egovframework.com.pohangTp.company.service.impl.TbSpmgsupbsnsrecsDAO;

/**
 * @Class Name : TbSpmgsupbsnsrecsServiceImpl.java
 * @Description : TbSpmgsupbsnsrecs Business Implement class
 * @Modification Information
 *
 * @author 이영목
 * @since 20160831
 * @version 1.0
 * @see
 *  
 *  Copyright (C)  All right reserved.
 */

@Service("tbSpmgsupbsnsrecsService")
public class TbSpmgsupbsnsrecsServiceImpl extends EgovAbstractServiceImpl implements
        TbSpmgsupbsnsrecsService {
        
    private static final Logger LOGGER = LoggerFactory.getLogger(TbSpmgsupbsnsrecsServiceImpl.class);

    @Resource(name="tbSpmgsupbsnsrecsDAO")
    private TbSpmgsupbsnsrecsDAO tbSpmgsupbsnsrecsDAO;
    
    /** ID Generation */
    @Resource(name="tbSpmgSupbsnsrecsIdGnrService")    
    private EgovIdGnrService tbSpmgSupbsnsrecsIdGnrService;

	/**
	 * tb_spmgsupbsnsrecs을 등록한다.
	 * @param vo - 등록할 정보가 담긴 TbSpmgsupbsnsrecsVO
	 * @return 등록 결과
	 * @exception Exception
	 */
    public String insertTbSpmgsupbsnsrecs(TbSpmgsupbsnsrecsVO vo) throws Exception {
    	LOGGER.debug(vo.toString());
    	
    	/** ID Generation Service */
    	//TODO 해당 테이블 속성에 따라 ID 제너레이션 서비스 사용
    	BigDecimal id = tbSpmgSupbsnsrecsIdGnrService.getNextBigDecimalId();
    	vo.setRecsSeq(id);
    	LOGGER.debug(vo.toString());
    	
    	tbSpmgsupbsnsrecsDAO.insertTbSpmgsupbsnsrecs(vo);
    	//TODO 해당 테이블 정보에 맞게 수정    	
        return null;
    }

    /**
	 * tb_spmgsupbsnsrecs을 수정한다.
	 * @param vo - 수정할 정보가 담긴 TbSpmgsupbsnsrecsVO
	 * @return void형
	 * @exception Exception
	 */
    public void updateTbSpmgsupbsnsrecs(TbSpmgsupbsnsrecsVO vo) throws Exception {
        tbSpmgsupbsnsrecsDAO.updateTbSpmgsupbsnsrecs(vo);
    }

    /**
	 * tb_spmgsupbsnsrecs을 삭제한다.
	 * @param vo - 삭제할 정보가 담긴 TbSpmgsupbsnsrecsVO
	 * @return void형 
	 * @exception Exception
	 */
    public void deleteTbSpmgsupbsnsrecs(TbSpmgsupbsnsrecsVO vo) throws Exception {
        tbSpmgsupbsnsrecsDAO.deleteTbSpmgsupbsnsrecs(vo);
    }

    /**
	 * tb_spmgsupbsnsrecs을 조회한다.
	 * @param vo - 조회할 정보가 담긴 TbSpmgsupbsnsrecsVO
	 * @return 조회한 tb_spmgsupbsnsrecs
	 * @exception Exception
	 */
    public TbSpmgsupbsnsrecsVO selectTbSpmgsupbsnsrecs(TbSpmgsupbsnsrecsVO vo) throws Exception {
    	if(vo.isPlusCount()){
    		tbSpmgsupbsnsrecsDAO.updateTbSpmgsupbsnsrecs_rdcntUp(vo);
    	}
    	TbSpmgsupbsnsrecsVO resultVO = tbSpmgsupbsnsrecsDAO.selectTbSpmgsupbsnsrecs(vo);
        if (resultVO == null)
            throw processException("info.nodata.msg");
        return resultVO;
    }

    /**
	 * tb_spmgsupbsnsrecs 목록을 조회한다.
	 * @param searchVO - 조회할 정보가 담긴 VO
	 * @return tb_spmgsupbsnsrecs 목록
	 * @exception Exception
	 */
    public List<?> selectTbSpmgsupbsnsrecsList(TbSpmgsupbsnsrecsVO searchVO) throws Exception {
        return tbSpmgsupbsnsrecsDAO.selectTbSpmgsupbsnsrecsList(searchVO);
    }

    /**
	 * tb_spmgsupbsnsrecs 총 갯수를 조회한다.
	 * @param searchVO - 조회할 정보가 담긴 VO
	 * @return tb_spmgsupbsnsrecs 총 갯수
	 * @exception
	 */
    public int selectTbSpmgsupbsnsrecsListTotCnt(TbSpmgsupbsnsrecsVO searchVO) {
		return tbSpmgsupbsnsrecsDAO.selectTbSpmgsupbsnsrecsListTotCnt(searchVO);
	}
    
}
