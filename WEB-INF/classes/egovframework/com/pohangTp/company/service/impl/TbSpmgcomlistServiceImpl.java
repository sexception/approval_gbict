package egovframework.com.pohangTp.company.service.impl;

import java.util.List;

import javax.annotation.Resource;

import org.springframework.stereotype.Service;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.fdl.idgnr.EgovIdGnrService;
import egovframework.com.pohangTp.company.service.TbSpmgcomlistService;
import egovframework.com.pohangTp.company.service.TbSpmgcomlistDefaultVO;
import egovframework.com.pohangTp.company.service.TbSpmgcomlistVO;
import egovframework.com.pohangTp.company.service.impl.TbSpmgcomlistDAO;

/**
 * @Class Name : TbSpmgcomlistServiceImpl.java
 * @Description : TbSpmgcomlist Business Implement class
 * @Modification Information
 *
 * @author 이영목
 * @since 20160528
 * @version 1.0
 * @see
 *  
 *  Copyright (C)  All right reserved.
 */

@Service("tbSpmgcomlistService")
public class TbSpmgcomlistServiceImpl extends EgovAbstractServiceImpl implements
        TbSpmgcomlistService {
        
    private static final Logger LOGGER = LoggerFactory.getLogger(TbSpmgcomlistServiceImpl.class);

    @Resource(name="tbSpmgcomlistDAO")
    private TbSpmgcomlistDAO tbSpmgcomlistDAO;
    
    /** ID Generation */
    //@Resource(name="{egovTbSpmgcomlistIdGnrService}")    
    //private EgovIdGnrService egovIdGnrService;

	/**
	 * tb_spmgcomlist을 등록한다.
	 * @param vo - 등록할 정보가 담긴 TbSpmgcomlistVO
	 * @return 등록 결과
	 * @exception Exception
	 */
    public String insertTbSpmgcomlist(TbSpmgcomlistVO vo) throws Exception {
    	LOGGER.debug(vo.toString());
    	
    	/** ID Generation Service */
    	//TODO 해당 테이블 속성에 따라 ID 제너레이션 서비스 사용
    	//String id = egovIdGnrService.getNextStringId();
    	//vo.setId(id);
    	LOGGER.debug(vo.toString());
    	
    	tbSpmgcomlistDAO.insertTbSpmgcomlist(vo);
    	//TODO 해당 테이블 정보에 맞게 수정    	
        return null;
    }

    /**
	 * tb_spmgcomlist을 수정한다.
	 * @param vo - 수정할 정보가 담긴 TbSpmgcomlistVO
	 * @return void형
	 * @exception Exception
	 */
    public void updateTbSpmgcomlist(TbSpmgcomlistVO vo) throws Exception {
        tbSpmgcomlistDAO.updateTbSpmgcomlist(vo);
    }

    /**
	 * tb_spmgcomlist을 삭제한다.
	 * @param vo - 삭제할 정보가 담긴 TbSpmgcomlistVO
	 * @return void형 
	 * @exception Exception
	 */
    public void deleteTbSpmgcomlist(TbSpmgcomlistVO vo) throws Exception {
        tbSpmgcomlistDAO.deleteTbSpmgcomlist(vo);
    }

    /**
	 * tb_spmgcomlist을 조회한다.
	 * @param vo - 조회할 정보가 담긴 TbSpmgcomlistVO
	 * @return 조회한 tb_spmgcomlist
	 * @exception Exception
	 */
    public TbSpmgcomlistVO selectTbSpmgcomlist(TbSpmgcomlistVO vo) throws Exception {
        TbSpmgcomlistVO resultVO = tbSpmgcomlistDAO.selectTbSpmgcomlist(vo);
        return resultVO;
    }

    /**
	 * tb_spmgcomlist 목록을 조회한다.
	 * @param searchVO - 조회할 정보가 담긴 VO
	 * @return tb_spmgcomlist 목록
	 * @exception Exception
	 */
    public List<?> selectTbSpmgcomlistList(TbSpmgcomlistVO searchVO) throws Exception {
        return tbSpmgcomlistDAO.selectTbSpmgcomlistList(searchVO);
    }

    /**
	 * tb_spmgcomlist 총 갯수를 조회한다.
	 * @param searchVO - 조회할 정보가 담긴 VO
	 * @return tb_spmgcomlist 총 갯수
	 * @exception
	 */
    public int selectTbSpmgcomlistListTotCnt(TbSpmgcomlistVO searchVO) {
		return tbSpmgcomlistDAO.selectTbSpmgcomlistListTotCnt(searchVO);
	}
    
}
