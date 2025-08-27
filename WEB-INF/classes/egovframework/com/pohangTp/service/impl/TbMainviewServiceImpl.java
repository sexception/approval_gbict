package egovframework.com.pohangTp.service.impl;

import java.util.List;

import javax.annotation.Resource;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Service;

import egovframework.com.pohangTp.service.TbMainviewService;
import egovframework.com.pohangTp.service.TbMainviewVO;
import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;

/**
 * @Class Name : TbMainviewServiceImpl.java
 * @Description : TbMainview Business Implement class
 * @Modification Information
 *
 * @author 이영목
 * @since 20160908
 * @version 1.0
 * @see
 *  
 *  Copyright (C)  All right reserved.
 */

@Service("tbMainviewService")
public class TbMainviewServiceImpl extends EgovAbstractServiceImpl implements
        TbMainviewService {
        
    private static final Logger LOGGER = LoggerFactory.getLogger(TbMainviewServiceImpl.class);

    @Resource(name="tbMainviewDAO")
    private TbMainviewDAO tbMainviewDAO;
    
    /** ID Generation */
    //@Resource(name="{egovTbMainviewIdGnrService}")    
    //private EgovIdGnrService egovIdGnrService;

	/**
	 * tb_mainview을 등록한다.
	 * @param vo - 등록할 정보가 담긴 TbMainviewVO
	 * @return 등록 결과
	 * @exception Exception
	 */
    public String insertTbMainview(TbMainviewVO vo) throws Exception {
    	LOGGER.debug(vo.toString());
    	
    	/** ID Generation Service */
    	//TODO 해당 테이블 속성에 따라 ID 제너레이션 서비스 사용
    	//String id = egovIdGnrService.getNextStringId();
    	//vo.setId(id);
    	LOGGER.debug(vo.toString());
    	
    	tbMainviewDAO.insertTbMainview(vo);
    	//TODO 해당 테이블 정보에 맞게 수정    	
        return null;
    }

    /**
	 * tb_mainview을 수정한다.
	 * @param vo - 수정할 정보가 담긴 TbMainviewVO
	 * @return void형
	 * @exception Exception
	 */
    public void updateTbMainview(TbMainviewVO vo) throws Exception {
        tbMainviewDAO.updateTbMainview(vo);
    }

    public void updateTbMainviewIndex(TbMainviewVO vo) throws Exception {
        tbMainviewDAO.updateTbMainviewIndex(vo);
    }
    
    public void updateTbMainviewCollapse(TbMainviewVO vo) throws Exception {
        tbMainviewDAO.updateTbMainviewCollapse(vo);
    }
    
    /**
	 * tb_mainview을 삭제한다.
	 * @param vo - 삭제할 정보가 담긴 TbMainviewVO
	 * @return void형 
	 * @exception Exception
	 */
    public void deleteTbMainview(TbMainviewVO vo) throws Exception {
        tbMainviewDAO.deleteTbMainview(vo);
    }

    /**
	 * tb_mainview을 조회한다.
	 * @param vo - 조회할 정보가 담긴 TbMainviewVO
	 * @return 조회한 tb_mainview
	 * @exception Exception
	 */
    public TbMainviewVO selectTbMainview(TbMainviewVO vo) throws Exception {
        TbMainviewVO resultVO = tbMainviewDAO.selectTbMainview(vo);
        if (resultVO == null)
            throw processException("info.nodata.msg");
        return resultVO;
    }

    /**
	 * tb_mainview 목록을 조회한다.
	 * @param searchVO - 조회할 정보가 담긴 VO
	 * @return tb_mainview 목록
	 * @exception Exception
	 */
    public List<?> selectTbMainviewList(TbMainviewVO searchVO) throws Exception {
        return tbMainviewDAO.selectTbMainviewList(searchVO);
    }

    /**
	 * tb_mainview 총 갯수를 조회한다.
	 * @param searchVO - 조회할 정보가 담긴 VO
	 * @return tb_mainview 총 갯수
	 * @exception
	 */
    public int selectTbMainviewListTotCnt(TbMainviewVO searchVO) {
		return tbMainviewDAO.selectTbMainviewListTotCnt(searchVO);
	}

	@Override
	public void updateTbMainviewleftHidden(TbMainviewVO vo) throws Exception {
		// TODO Auto-generated method stub
		tbMainviewDAO.updateTbMainviewleftHidden(vo);
	}
    
	public void updateTbMainviewrightHidden(TbMainviewVO vo) throws Exception {
		// TODO Auto-generated method stub
		tbMainviewDAO.updateTbMainviewrightHidden(vo);
	}
	
}
