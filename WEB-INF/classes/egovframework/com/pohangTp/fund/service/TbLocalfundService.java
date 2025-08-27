package egovframework.com.pohangTp.fund.service;

import java.util.List;

import egovframework.com.pohangTp.fund.service.TbLocalfundDefaultVO;
import egovframework.com.pohangTp.fund.service.TbLocalfundVO;

/**
 * @Class Name : TbLocalfundService.java
 * @Description : TbLocalfund Business class
 * @Modification Information
 *
 * @author 이영목
 * @since 20170328
 * @version 1.0
 * @see
 *  
 *  Copyright (C)  All right reserved.
 */
public interface TbLocalfundService {
	
	/**
	 * tb_localfund을 등록한다.
	 * @param vo - 등록할 정보가 담긴 TbLocalfundVO
	 * @return 등록 결과
	 * @exception Exception
	 */
    String insertTbLocalfund(TbLocalfundVO vo) throws Exception;
    
    /**
	 * tb_localfund을 수정한다.
	 * @param vo - 수정할 정보가 담긴 TbLocalfundVO
	 * @return void형
	 * @exception Exception
	 */
    void updateTbLocalfund(TbLocalfundVO vo) throws Exception;
    
    /**
	 * tb_localfund을 삭제한다.
	 * @param vo - 삭제할 정보가 담긴 TbLocalfundVO
	 * @return void형 
	 * @exception Exception
	 */
    void deleteTbLocalfund(TbLocalfundVO vo) throws Exception;
    
    /**
	 * tb_localfund을 조회한다.
	 * @param vo - 조회할 정보가 담긴 TbLocalfundVO
	 * @return 조회한 tb_localfund
	 * @exception Exception
	 */
    TbLocalfundVO selectTbLocalfund(TbLocalfundVO vo) throws Exception;
    
    /**
	 * tb_localfund 목록을 조회한다.
	 * @param searchVO - 조회할 정보가 담긴 VO
	 * @return tb_localfund 목록
	 * @exception Exception
	 */
    List selectTbLocalfundList(TbLocalfundVO searchVO) throws Exception;
    
    /**
	 * tb_localfund 총 갯수를 조회한다.
	 * @param searchVO - 조회할 정보가 담긴 VO
	 * @return tb_localfund 총 갯수
	 * @exception
	 */
    int selectTbLocalfundListTotCnt(TbLocalfundVO searchVO);
    
	String selectMngNm(TbLocalfundVO tbLocalfundVO) throws Exception;
	
	List<?> selectCodes() throws Exception;
	
	List<?> selectCom108Codes() throws Exception;
	
	List<?> selectFindManager(TbLocalfundVO tbLocalfundVO) throws Exception;
	int selectFindManagerCnt(TbLocalfundVO tbLocalfundVO) throws Exception;
 	
	void insertTbLocalfund_S(TbLocalfundVO tbLocalfundVO) throws Exception;
	
	
	void updateTbLocalfund_atchFile(TbLocalfundVO tbLocalfundVO) throws Exception;
	
	TbLocalfundVO selectTbLocalFund(TbLocalfundVO tbLocalfundVO) throws Exception;
	
	/**
	 * tb_localfund appro_state 수정
	 * @param tbLocalfundVO
	 * @throws Exception
	 */
	void updateTbLocalFund_approState(TbLocalfundVO tbLocalfundVO) throws Exception;
    
}
