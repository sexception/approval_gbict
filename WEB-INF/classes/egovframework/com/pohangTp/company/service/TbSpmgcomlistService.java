package egovframework.com.pohangTp.company.service;

import java.util.List;
import egovframework.com.pohangTp.company.service.TbSpmgcomlistDefaultVO;
import egovframework.com.pohangTp.company.service.TbSpmgcomlistVO;

/**
 * @Class Name : TbSpmgcomlistService.java
 * @Description : TbSpmgcomlist Business class
 * @Modification Information
 *
 * @author 이영목
 * @since 20160528
 * @version 1.0
 * @see
 *  
 *  Copyright (C)  All right reserved.
 */
public interface TbSpmgcomlistService {
	
	/**
	 * tb_spmgcomlist을 등록한다.
	 * @param vo - 등록할 정보가 담긴 TbSpmgcomlistVO
	 * @return 등록 결과
	 * @exception Exception
	 */
    String insertTbSpmgcomlist(TbSpmgcomlistVO vo) throws Exception;
    
    /**
	 * tb_spmgcomlist을 수정한다.
	 * @param vo - 수정할 정보가 담긴 TbSpmgcomlistVO
	 * @return void형
	 * @exception Exception
	 */
    void updateTbSpmgcomlist(TbSpmgcomlistVO vo) throws Exception;
    
    /**
	 * tb_spmgcomlist을 삭제한다.
	 * @param vo - 삭제할 정보가 담긴 TbSpmgcomlistVO
	 * @return void형 
	 * @exception Exception
	 */
    void deleteTbSpmgcomlist(TbSpmgcomlistVO vo) throws Exception;
    
    /**
	 * tb_spmgcomlist을 조회한다.
	 * @param vo - 조회할 정보가 담긴 TbSpmgcomlistVO
	 * @return 조회한 tb_spmgcomlist
	 * @exception Exception
	 */
    TbSpmgcomlistVO selectTbSpmgcomlist(TbSpmgcomlistVO vo) throws Exception;
    
    /**
	 * tb_spmgcomlist 목록을 조회한다.
	 * @param searchVO - 조회할 정보가 담긴 VO
	 * @return tb_spmgcomlist 목록
	 * @exception Exception
	 */
    List selectTbSpmgcomlistList(TbSpmgcomlistVO searchVO) throws Exception;
    
    /**
	 * tb_spmgcomlist 총 갯수를 조회한다.
	 * @param searchVO - 조회할 정보가 담긴 VO
	 * @return tb_spmgcomlist 총 갯수
	 * @exception
	 */
    int selectTbSpmgcomlistListTotCnt(TbSpmgcomlistVO searchVO);
    
}
