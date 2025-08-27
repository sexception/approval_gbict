package egovframework.com.eplatform.gscc.service.impl;

import java.util.List;

import javax.annotation.Resource;

import org.springframework.stereotype.Service;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.fdl.idgnr.EgovIdGnrService;
import egovframework.com.eplatform.gscc.service.TbBusinessNoticeBoardVO;
import egovframework.com.eplatform.gscc.service.TbBusinessNoticeService;
import egovframework.com.eplatform.gscc.service.TbBusinessNoticeBoard;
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

@Service("TbBusinessNoticeService")
public class TbBusinessNoticeServiceImpl extends EgovAbstractServiceImpl implements TbBusinessNoticeService {
        
    private static final Logger LOGGER = LoggerFactory.getLogger(TbBusinessNoticeServiceImpl.class);

    @Resource(name="TbBusinessNoticeServiceDAO")
    private TbBusinessNoticeServiceDAO tbBusinessNoticeServiceDAO;
    
    /** ID Generation */
    //@Resource(name="{egovTbCompanyinfoIdGnrService}")    
    //private EgovIdGnrService egovIdGnrService;

	/**
	 * tb_companyinfo을 등록한다.
	 * @param vo - 등록할 정보가 담긴 TbCompanyinfoVO
	 * @return 등록 결과
	 * @exception Exception
	 */
    public void insertBusinessNotice(TbBusinessNoticeBoard vo) throws Exception {
    	tbBusinessNoticeServiceDAO.insertBusinessNotice(vo);
    }

    /**
	 * tb_companyinfo을 수정한다.
	 * @param vo - 수정할 정보가 담긴 TbCompanyinfoVO
	 * @return void형
	 * @exception Exception
	 */
    public void updateBusinessNotice(TbBusinessNoticeBoard vo) throws Exception {
    	tbBusinessNoticeServiceDAO.updateBusinessNotice(vo);
    }

    /**
	 * tb_companyinfo을 삭제한다.
	 * @param vo - 삭제할 정보가 담긴 TbCompanyinfoVO
	 * @return void형 
	 * @exception Exception
	 */
    public void deleteBusinessNotice(TbBusinessNoticeBoard vo) throws Exception {
    	tbBusinessNoticeServiceDAO.deleteBusinessNotice(vo);
    }

    /**
	 * tb_companyinfo을 조회한다.
	 * @param vo - 조회할 정보가 담긴 TbCompanyinfoVO
	 * @return 조회한 tb_companyinfo
	 * @exception Exception
	 */
    public TbBusinessNoticeBoardVO selectBusinessNotice(TbBusinessNoticeBoardVO vo) throws Exception {
    	TbBusinessNoticeBoardVO resultVO = tbBusinessNoticeServiceDAO.selectBusinessNotice(vo);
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
    public List<?> selectBusinessNoticeList(TbBusinessNoticeBoardVO vo) throws Exception {
        return tbBusinessNoticeServiceDAO.selectBusinessNoticeList(vo);
    }

    /**
	 * tb_companyinfo 총 갯수를 조회한다.
	 * @param searchVO - 조회할 정보가 담긴 VO
	 * @return tb_companyinfo 총 갯수
	 * @exception
	 */
    public int selectBusinessNoticeListTotCnt(TbBusinessNoticeBoardVO vo) throws Exception {
		return tbBusinessNoticeServiceDAO.selectBusinessNoticeListTotCnt(vo);
	}

//	@Override
//	public long selectTbCompanyinfoID() {
//		// TODO Auto-generated method stub
//		return tbCompanyinfoDAO.selectTbCompanyinfoID();
//	}
    
}
