package egovframework.com.pohangTp.company.service.impl;

import java.util.List;

import javax.annotation.Resource;

import org.springframework.stereotype.Service;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.fdl.idgnr.EgovIdGnrService;
import egovframework.com.pohangTp.company.service.TbSpmgcomlistVO;
import egovframework.com.pohangTp.company.service.TbSpmgsuprealmtaskService;
import egovframework.com.pohangTp.company.service.TbSpmgsuprealmtaskVO;
import egovframework.com.pohangTp.company.service.impl.TbSpmgsuprealmtaskDAO;

/**
 * @Class Name : TbSpmgsuprealmtaskServiceImpl.java
 * @Description : TbSpmgsuprealmtask Business Implement class
 * @Modification Information
 *
 * @author 이영목
 * @since 20160826
 * @version 1.0
 * @see
 *  
 *  Copyright (C)  All right reserved.
 */

@Service("tbSpmgsuprealmtaskService")
public class TbSpmgsuprealmtaskServiceImpl extends EgovAbstractServiceImpl implements TbSpmgsuprealmtaskService {
        
    private static final Logger LOGGER = LoggerFactory.getLogger(TbSpmgsuprealmtaskServiceImpl.class);

    @Resource(name="tbSpmgsuprealmtaskDAO")
    private TbSpmgsuprealmtaskDAO tbSpmgsuprealmtaskDAO;
    
    /** ID Generation */
    //@Resource(name="{egovTbSpmgsuprealmtaskIdGnrService}")    
    //private EgovIdGnrService egovIdGnrService;

	/**
	 * tb_spmgsuprealmtask을 등록한다.
	 * @param vo - 등록할 정보가 담긴 TbSpmgsuprealmtaskVO
	 * @return 등록 결과
	 * @exception Exception
	 */
    public String insertTbSpmgsuprealmtask(TbSpmgsuprealmtaskVO vo) throws Exception {
    	LOGGER.debug(vo.toString());
    	
    	/** ID Generation Service */
    	//TODO 해당 테이블 속성에 따라 ID 제너레이션 서비스 사용
    	//String id = egovIdGnrService.getNextStringId();
    	//vo.setId(id);
    	LOGGER.debug(vo.toString());
    	
    	tbSpmgsuprealmtaskDAO.insertTbSpmgsuprealmtask(vo);
    	//TODO 해당 테이블 정보에 맞게 수정    	
        return null;
    }

    /**
	 * tb_spmgsuprealmtask을 수정한다.
	 * @param vo - 수정할 정보가 담긴 TbSpmgsuprealmtaskVO
	 * @return void형
	 * @exception Exception
	 */
    public void updateTbSpmgsuprealmtask(TbSpmgsuprealmtaskVO vo) throws Exception {
        tbSpmgsuprealmtaskDAO.updateTbSpmgsuprealmtask(vo);
    }

    /**
	 * tb_spmgsuprealmtask을 삭제한다.
	 * @param vo - 삭제할 정보가 담긴 TbSpmgsuprealmtaskVO
	 * @return void형 
	 * @exception Exception
	 */
    public void deleteTbSpmgsuprealmtask(TbSpmgsuprealmtaskVO vo) throws Exception {
        tbSpmgsuprealmtaskDAO.deleteTbSpmgsuprealmtask(vo);
    }

    /**
	 * tb_spmgsuprealmtask을 조회한다.
	 * @param vo - 조회할 정보가 담긴 TbSpmgsuprealmtaskVO
	 * @return 조회한 tb_spmgsuprealmtask
	 * @exception Exception
	 */
    public TbSpmgsuprealmtaskVO selectTbSpmgsuprealmtask(TbSpmgsuprealmtaskVO vo) throws Exception {
        TbSpmgsuprealmtaskVO resultVO = tbSpmgsuprealmtaskDAO.selectTbSpmgsuprealmtask(vo);
        if (resultVO == null)
            throw processException("info.nodata.msg");
        return resultVO;
    }

    public List<TbSpmgsuprealmtaskVO> selectTbSpmgsuprealmtaskList(TbSpmgcomlistVO vo) throws Exception {
        return tbSpmgsuprealmtaskDAO.selectTbSpmgsuprealmtaskList(vo);        
    }

	@Override
	public void deleteTbSpmgsuprealmtask_all(TbSpmgsuprealmtaskVO vo) throws Exception {
		// TODO Auto-generated method stub
		tbSpmgsuprealmtaskDAO.deleteTbSpmgsuprealmtask_all(vo); 
	}
    
}
