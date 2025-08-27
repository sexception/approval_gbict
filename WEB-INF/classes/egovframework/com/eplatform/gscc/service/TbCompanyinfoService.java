package egovframework.com.eplatform.gscc.service;

import java.math.BigDecimal;
import java.util.List;

import egovframework.com.eplatform.gscc.service.TbCompanyinfoDefaultVO;
import egovframework.com.eplatform.gscc.service.TbCompanyinfoVO;

/**
 * @Class Name : TbCompanyinfoService.java
 * @Description : TbCompanyinfo Business class
 * @Modification Information
 *
 * @author 이영목
 * @since 20160615
 * @version 1.0
 * @see
 *  
 *  Copyright (C)  All right reserved.
 */
public interface TbCompanyinfoService {
	
	/**
	 * tb_companyinfo을 등록한다.
	 * @param vo - 등록할 정보가 담긴 TbCompanyinfoVO
	 * @return 등록 결과
	 * @exception Exception
	 */
    String insertTbCompanyinfo(TbCompanyinfoVO vo) throws Exception;
    
    /**
	 * tb_companyinfo을 수정한다.
	 * @param vo - 수정할 정보가 담긴 TbCompanyinfoVO
	 * @return void형
	 * @exception Exception
	 */
    void updateTbCompanyinfo(TbCompanyinfoVO vo) throws Exception;
    
    /**
	 * tb_companyinfo을 삭제한다.
	 * @param vo - 삭제할 정보가 담긴 TbCompanyinfoVO
	 * @return void형 
	 * @exception Exception
	 */
    void deleteTbCompanyinfo(TbCompanyinfoVO vo) throws Exception;
    
    /**
	 * tb_companyinfo을 조회한다.
	 * @param vo - 조회할 정보가 담긴 TbCompanyinfoVO
	 * @return 조회한 tb_companyinfo
	 * @exception Exception
	 */
    TbCompanyinfoVO selectTbCompanyinfo(TbCompanyinfoVO vo) throws Exception;
    
    /**
	 * tb_companyinfo 목록을 조회한다.
	 * @param searchVO - 조회할 정보가 담긴 VO
	 * @return tb_companyinfo 목록
	 * @exception Exception
	 */
    List selectTbCompanyinfoList(TbCompanyinfoDefaultVO searchVO) throws Exception;
    
    /**
	 * tb_companyinfo 총 갯수를 조회한다.
	 * @param searchVO - 조회할 정보가 담긴 VO
	 * @return tb_companyinfo 총 갯수
	 * @exception
	 */
    int selectTbCompanyinfoListTotCnt(TbCompanyinfoDefaultVO searchVO);
    
    long selectTbCompanyinfoID(); 
    
}
