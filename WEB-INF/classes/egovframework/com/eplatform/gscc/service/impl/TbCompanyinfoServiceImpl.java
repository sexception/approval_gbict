package egovframework.com.eplatform.gscc.service.impl;

import java.util.List;

import javax.annotation.Resource;

import org.springframework.stereotype.Service;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.fdl.idgnr.EgovIdGnrService;
import egovframework.com.eplatform.gscc.service.TbCompanyinfoService;
import egovframework.com.eplatform.gscc.service.TbCompanyinfoDefaultVO;
import egovframework.com.eplatform.gscc.service.TbCompanyinfoVO;
import egovframework.com.eplatform.gscc.service.impl.TbCompanyinfoDAO;

/**
 * @Class Name : TbCompanyinfoServiceImpl.java
 * @Description : TbCompanyinfo Business Implement class
 * @Modification Information
 *
 * @author 이영목
 * @since 20160615
 * @version 1.0
 * @see
 *  
 *  Copyright (C)  All right reserved.
 */

@Service("tbCompanyinfoService")
public class TbCompanyinfoServiceImpl extends EgovAbstractServiceImpl implements
        TbCompanyinfoService {
        
    private static final Logger LOGGER = LoggerFactory.getLogger(TbCompanyinfoServiceImpl.class);

    @Resource(name="tbCompanyinfoDAO")
    private TbCompanyinfoDAO tbCompanyinfoDAO;
    
    /** ID Generation */
    //@Resource(name="{egovTbCompanyinfoIdGnrService}")    
    //private EgovIdGnrService egovIdGnrService;

	/**
	 * tb_companyinfo을 등록한다.
	 * @param vo - 등록할 정보가 담긴 TbCompanyinfoVO
	 * @return 등록 결과
	 * @exception Exception
	 */
    public String insertTbCompanyinfo(TbCompanyinfoVO vo) throws Exception {
    	LOGGER.debug(vo.toString());
    	
    	/** ID Generation Service */
    	//TODO 해당 테이블 속성에 따라 ID 제너레이션 서비스 사용
    	//String id = egovIdGnrService.getNextStringId();
    	//vo.setId(id);
    	LOGGER.debug(vo.toString());
    	
    	tbCompanyinfoDAO.insertTbCompanyinfo(vo);
    	//TODO 해당 테이블 정보에 맞게 수정    	
        return null;
    }

    /**
	 * tb_companyinfo을 수정한다.
	 * @param vo - 수정할 정보가 담긴 TbCompanyinfoVO
	 * @return void형
	 * @exception Exception
	 */
    public void updateTbCompanyinfo(TbCompanyinfoVO vo) throws Exception {
        tbCompanyinfoDAO.updateTbCompanyinfo(vo);
    }

    /**
	 * tb_companyinfo을 삭제한다.
	 * @param vo - 삭제할 정보가 담긴 TbCompanyinfoVO
	 * @return void형 
	 * @exception Exception
	 */
    public void deleteTbCompanyinfo(TbCompanyinfoVO vo) throws Exception {
        tbCompanyinfoDAO.deleteTbCompanyinfo(vo);
    }

    /**
	 * tb_companyinfo을 조회한다.
	 * @param vo - 조회할 정보가 담긴 TbCompanyinfoVO
	 * @return 조회한 tb_companyinfo
	 * @exception Exception
	 */
    public TbCompanyinfoVO selectTbCompanyinfo(TbCompanyinfoVO vo) throws Exception {
        TbCompanyinfoVO resultVO = tbCompanyinfoDAO.selectTbCompanyinfo(vo);
        if (resultVO == null)
            throw processException("info.nodata.msg");
        return resultVO;
    }

    /**
	 * tb_companyinfo 목록을 조회한다.
	 * @param searchVO - 조회할 정보가 담긴 VO
	 * @return tb_companyinfo 목록
	 * @exception Exception
	 */
    public List<?> selectTbCompanyinfoList(TbCompanyinfoDefaultVO searchVO) throws Exception {
        return tbCompanyinfoDAO.selectTbCompanyinfoList(searchVO);
    }

    /**
	 * tb_companyinfo 총 갯수를 조회한다.
	 * @param searchVO - 조회할 정보가 담긴 VO
	 * @return tb_companyinfo 총 갯수
	 * @exception
	 */
    public int selectTbCompanyinfoListTotCnt(TbCompanyinfoDefaultVO searchVO) {
		return tbCompanyinfoDAO.selectTbCompanyinfoListTotCnt(searchVO);
	}

	@Override
	public long selectTbCompanyinfoID() {
		// TODO Auto-generated method stub
		return tbCompanyinfoDAO.selectTbCompanyinfoID();
	}
    
}
