package egovframework.com.pohangTp.fund.service.impl;

import java.util.List;

import javax.annotation.Resource;

import org.springframework.stereotype.Service;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.fdl.idgnr.EgovIdGnrService;
import egovframework.com.pohangTp.fund.service.FundVO;
import egovframework.com.pohangTp.fund.service.TbLocalfundService;
import egovframework.com.pohangTp.fund.service.TbLocalfundDefaultVO;
import egovframework.com.pohangTp.fund.service.TbLocalfundVO;
import egovframework.com.pohangTp.fund.service.impl.TbLocalfundDAO;

/**
 * @Class Name : TbLocalfundServiceImpl.java
 * @Description : TbLocalfund Business Implement class
 * @Modification Information
 *
 * @author 이영목
 * @since 20170328
 * @version 1.0
 * @see
 *  
 *  Copyright (C)  All right reserved.
 */

@Service("tbLocalfundService")
public class TbLocalfundServiceImpl extends EgovAbstractServiceImpl implements
        TbLocalfundService {
        
    private static final Logger LOGGER = LoggerFactory.getLogger(TbLocalfundServiceImpl.class);

    @Resource(name="tbLocalfundDAO")
    private TbLocalfundDAO tbLocalfundDAO;
    
    /** ID Generation */
    //@Resource(name="{egovTbLocalfundIdGnrService}")    
    //private EgovIdGnrService egovIdGnrService;

	/**
	 * tb_localfund을 등록한다.
	 * @param vo - 등록할 정보가 담긴 TbLocalfundVO
	 * @return 등록 결과
	 * @exception Exception
	 */
    public String insertTbLocalfund(TbLocalfundVO vo) throws Exception {
    	LOGGER.debug(vo.toString());
    	
    	/** ID Generation Service */
    	//TODO 해당 테이블 속성에 따라 ID 제너레이션 서비스 사용
    	//String id = egovIdGnrService.getNextStringId();
    	//vo.setId(id);
    	LOGGER.debug(vo.toString());
    	
    	tbLocalfundDAO.insertTbLocalfund(vo);
    	//TODO 해당 테이블 정보에 맞게 수정    	
        return null;
    }

    /**
	 * tb_localfund을 수정한다.
	 * @param vo - 수정할 정보가 담긴 TbLocalfundVO
	 * @return void형
	 * @exception Exception
	 */
    public void updateTbLocalfund(TbLocalfundVO vo) throws Exception {
        tbLocalfundDAO.updateTbLocalfund(vo);
    }

    /**
	 * tb_localfund을 삭제한다.
	 * @param vo - 삭제할 정보가 담긴 TbLocalfundVO
	 * @return void형 
	 * @exception Exception
	 */
    public void deleteTbLocalfund(TbLocalfundVO vo) throws Exception {
        tbLocalfundDAO.deleteTbLocalfund(vo);
    }

    /**
	 * tb_localfund을 조회한다.
	 * @param vo - 조회할 정보가 담긴 TbLocalfundVO
	 * @return 조회한 tb_localfund
	 * @exception Exception
	 */
    public TbLocalfundVO selectTbLocalfund(TbLocalfundVO vo) throws Exception {
        TbLocalfundVO resultVO = tbLocalfundDAO.selectTbLocalfund(vo);
        if (resultVO == null)
            throw processException("info.nodata.msg");
        return resultVO;
    }

    /**
	 * tb_localfund 목록을 조회한다.
	 * @param searchVO - 조회할 정보가 담긴 VO
	 * @return tb_localfund 목록
	 * @exception Exception
	 */
    public List<?> selectTbLocalfundList(TbLocalfundVO searchVO) throws Exception {
        return tbLocalfundDAO.selectTbLocalfundList(searchVO);
    }

    /**
	 * tb_localfund 총 갯수를 조회한다.
	 * @param searchVO - 조회할 정보가 담긴 VO
	 * @return tb_localfund 총 갯수
	 * @exception
	 */
    public int selectTbLocalfundListTotCnt(TbLocalfundVO searchVO) {
		return tbLocalfundDAO.selectTbLocalfundListTotCnt(searchVO);
	}
    
    @Override
	public String selectMngNm(TbLocalfundVO tbLocalfundVO) throws Exception {
		// TODO Auto-generated method stub
		return tbLocalfundDAO.selectMngNm(tbLocalfundVO);
	}

	@Override
	public List<?> selectCodes() throws Exception {
		// TODO Auto-generated method stub
		return tbLocalfundDAO.selectCodes();
	}

	@Override
	public void insertTbLocalfund_S(TbLocalfundVO tbLocalfundVO)
			throws Exception {
		tbLocalfundDAO.insertTbLocalfund_S(tbLocalfundVO);
		
	}

	@Override
	public void updateTbLocalfund_atchFile(TbLocalfundVO tbLocalfundVO)
			throws Exception {
		tbLocalfundDAO.updateTbLocalfund_atchFile(tbLocalfundVO);
		
	}

	@Override
	public TbLocalfundVO selectTbLocalFund(TbLocalfundVO tbLocalfundVO)
			throws Exception {
		
		return tbLocalfundDAO.selectTbLocalFund(tbLocalfundVO);
	}

	/**
	 * tb_localfund appro_state 수정
	 */
	@Override
	public void updateTbLocalFund_approState(TbLocalfundVO tbLocalfundVO)
			throws Exception {
		tbLocalfundDAO.updateTbLocalFund_approState(tbLocalfundVO);
		
	}

	@Override
	public List<?> selectFindManager(TbLocalfundVO tbLocalfundVO) throws Exception {	
		return tbLocalfundDAO.selectFindManager(tbLocalfundVO);
	}

	@Override
	public List<?> selectCom108Codes() throws Exception {
		
		return tbLocalfundDAO.selectCom108Codes();
	}

	@Override
	public int selectFindManagerCnt(TbLocalfundVO tbLocalfundVO)throws Exception {
			
		return tbLocalfundDAO.selectFindManagerCnt(tbLocalfundVO);
	}

}
