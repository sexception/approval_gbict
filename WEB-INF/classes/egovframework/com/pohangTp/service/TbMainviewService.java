package egovframework.com.pohangTp.service;

import java.util.List;

/**
 * @Class Name : TbMainviewService.java
 * @Description : TbMainview Business class
 * @Modification Information
 *
 * @author 이영목
 * @since 20160908
 * @version 1.0
 * @see
 *  
 *  Copyright (C)  All right reserved.
 */
public interface TbMainviewService {
	
	/**
	 * tb_mainview을 등록한다.
	 * @param vo - 등록할 정보가 담긴 TbMainviewVO
	 * @return 등록 결과
	 * @exception Exception
	 */
    String insertTbMainview(TbMainviewVO vo) throws Exception;
    
    /**
	 * tb_mainview을 수정한다.
	 * @param vo - 수정할 정보가 담긴 TbMainviewVO
	 * @return void형
	 * @exception Exception
	 */
    void updateTbMainview(TbMainviewVO vo) throws Exception;
    
    void updateTbMainviewIndex(TbMainviewVO vo) throws Exception;
    
    void updateTbMainviewCollapse(TbMainviewVO vo) throws Exception;
    
    void updateTbMainviewleftHidden(TbMainviewVO vo) throws Exception;
    
    void updateTbMainviewrightHidden(TbMainviewVO vo) throws Exception;
    
    /**
	 * tb_mainview을 삭제한다.
	 * @param vo - 삭제할 정보가 담긴 TbMainviewVO
	 * @return void형 
	 * @exception Exception
	 */
    void deleteTbMainview(TbMainviewVO vo) throws Exception;
    
    /**
	 * tb_mainview을 조회한다.
	 * @param vo - 조회할 정보가 담긴 TbMainviewVO
	 * @return 조회한 tb_mainview
	 * @exception Exception
	 */
    TbMainviewVO selectTbMainview(TbMainviewVO vo) throws Exception;
    
    /**
	 * tb_mainview 목록을 조회한다.
	 * @param searchVO - 조회할 정보가 담긴 VO
	 * @return tb_mainview 목록
	 * @exception Exception
	 */
    List selectTbMainviewList(TbMainviewVO searchVO) throws Exception;
    
    /**
	 * tb_mainview 총 갯수를 조회한다.
	 * @param searchVO - 조회할 정보가 담긴 VO
	 * @return tb_mainview 총 갯수
	 * @exception
	 */
    int selectTbMainviewListTotCnt(TbMainviewVO searchVO);
    
}
