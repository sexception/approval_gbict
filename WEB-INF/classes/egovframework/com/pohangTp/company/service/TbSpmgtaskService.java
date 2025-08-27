package egovframework.com.pohangTp.company.service;

import java.util.List;
// Vo 객체에 대한 import 구문
// import (vo package).TbSpmgtaskDefaultVO;
// import (vo package).TbSpmgtaskVO;

/**
 * @Class Name : TbSpmgtaskService.java
 * @Description : TbSpmgtask Business class
 * @Modification Information
 *
 * @author 이영목
 * @since 20160828
 * @version 1.0
 * @see
 *  
 *  Copyright (C)  All right reserved.
 */
public interface TbSpmgtaskService {
	
	/**
	 * tb_spmgtask을 등록한다.
	 * @param vo - 등록할 정보가 담긴 TbSpmgtaskVO
	 * @return 등록 결과
	 * @exception Exception
	 */
    String insertTbSpmgtask(TbSpmgtaskVO vo) throws Exception;
    
    /**
	 * tb_spmgtask을 수정한다.
	 * @param vo - 수정할 정보가 담긴 TbSpmgtaskVO
	 * @return void형
	 * @exception Exception
	 */
    void updateTbSpmgtask(TbSpmgtaskVO vo) throws Exception;
    /**
	 * tb_spmgtask을 수정한다.
	 * @param vo - 수정할 정보가 담긴 TbSpmgtaskVO
	 * @return void형
	 * @exception Exception
	 */
    void updateTbSpmgtaskApply(TbSpmgtaskVO vo) throws Exception;
    /**
	 * tb_spmgtask을 수정한다.
	 * @param vo - 수정할 정보가 담긴 TbSpmgtaskVO
	 * @return void형
	 * @exception Exception
	 */
    void updateTbSpmgtaskChange(TbSpmgtaskVO vo) throws Exception;
  
    /**
	 * tb_spmgtask을 삭제한다.
	 * @param vo - 삭제할 정보가 담긴 TbSpmgtaskVO
	 * @return void형 
	 * @exception Exception
	 */
    void deleteTbSpmgtask(TbSpmgtaskVO vo) throws Exception;
    
    /**
	 * tb_spmgtask을 조회한다.
	 * @param vo - 조회할 정보가 담긴 TbSpmgtaskVO
	 * @return 조회한 tb_spmgtask
	 * @exception Exception
	 */
    TbSpmgtaskVO selectTbSpmgtask(TbSpmgcomlistVO vo) throws Exception;
    
    /**
	 * tb_spmgtask 목록을 조회한다.
	 * @param searchVO - 조회할 정보가 담긴 VO
	 * @return tb_spmgtask 목록
	 * @exception Exception
	 */
    List selectTbSpmgtaskList(TbSpmgtaskDefaultVO searchVO) throws Exception;
    
    /**
	 * tb_spmgtask 총 갯수를 조회한다.
	 * @param searchVO - 조회할 정보가 담긴 VO
	 * @return tb_spmgtask 총 갯수
	 * @exception
	 */
    int selectTbSpmgtaskListTotCnt(TbSpmgtaskDefaultVO searchVO);
    
    /**
   	 * tb_spmgtask 목록을 조회한다.
   	 * @param searchVO - 조회할 정보가 담긴 VO
   	 * @return tb_spmgtask 목록
   	 * @exception Exception
   	 */
       List<?> selectTbSpmgTask_ProgessiveList(TbSpmgtaskVO tbSpmgtaskVO) throws Exception;
       
       /**
   	 * tb_spmgtask 총 갯수를 조회한다.
   	 * @param searchVO - 조회할 정보가 담긴 VO
   	 * @return tb_spmgtask 총 갯수
   	 * @exception
   	 */
       int selectTbSpmgTask_ProgessiveList_cnt(TbSpmgtaskVO tbSpmgtaskVO);
       
   /**
  	 * tb_spmgtask 목록을 조회한다.
  	 * @param searchVO - 조회할 정보가 담긴 VO
  	 * @return tb_spmgtask 목록
  	 * @exception Exception
  	 */
      List<?> selectTbSpmgtask_ReceptList(TbSpmgtaskVO tbSpmgtaskVO) throws Exception;
      
      /**
  	 * tb_spmgtask 총 갯수를 조회한다.
  	 * @param searchVO - 조회할 정보가 담긴 VO
  	 * @return tb_spmgtask 총 갯수
  	 * @exception
  	 */
      int selectTbSpmgtask_ReceptList_Cnt(TbSpmgtaskVO tbSpmgtaskVO);
      
      /**
	 * 사업완료의 과제 리스트 조회한다.
	 * @param tbSpmgtaskVO - 조회할 정보가 담긴 VO
	 * @return TbSpmgtaskVO 리스트
	 * @exception
	 */
      List<?> selectTbSpmgTaskCompleteList(TbSpmgtaskVO tbSpmgtaskVO) throws Exception;
      /**
	 * 사업완료의 과제 리스트 총 갯수를 조회한다.
	 * @param tbSpmgtaskVO - 조회할 정보가 담긴 VO
	 * @return TbSpmgtaskVO 총 갯수
	 * @exception
	 */
      int selectTbSpmgTaskCompleteList_cnt(TbSpmgtaskVO tbSpmgtaskVO) throws Exception;
      
   
       
}
