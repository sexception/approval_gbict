package egovframework.com.pohangTp.company.service;

import java.util.List;
import egovframework.com.pohangTp.company.service.TbSpmgsupbsnsrecsDefaultVO;
import egovframework.com.pohangTp.company.service.TbSpmgsupbsnsrecsVO;

/**
 * @Class Name : TbSpmgsupbsnsrecsService.java
 * @Description : TbSpmgsupbsnsrecs Business class
 * @Modification Information
 *
 * @author 이영목
 * @since 20160831
 * @version 1.0
 * @see
 *  
 *  Copyright (C)  All right reserved.
 */
public interface TbSpmgsupbsnsrecsService {
	
	/**
	 * tb_spmgsupbsnsrecs을 등록한다.
	 * @param vo - 등록할 정보가 담긴 TbSpmgsupbsnsrecsVO
	 * @return 등록 결과
	 * @exception Exception
	 */
    String insertTbSpmgsupbsnsrecs(TbSpmgsupbsnsrecsVO vo) throws Exception;
    
    /**
	 * tb_spmgsupbsnsrecs을 수정한다.
	 * @param vo - 수정할 정보가 담긴 TbSpmgsupbsnsrecsVO
	 * @return void형
	 * @exception Exception
	 */
    void updateTbSpmgsupbsnsrecs(TbSpmgsupbsnsrecsVO vo) throws Exception;
    
    /**
	 * tb_spmgsupbsnsrecs을 삭제한다.
	 * @param vo - 삭제할 정보가 담긴 TbSpmgsupbsnsrecsVO
	 * @return void형 
	 * @exception Exception
	 */
    void deleteTbSpmgsupbsnsrecs(TbSpmgsupbsnsrecsVO vo) throws Exception;
    
    /**
	 * tb_spmgsupbsnsrecs을 조회한다.
	 * @param vo - 조회할 정보가 담긴 TbSpmgsupbsnsrecsVO
	 * @return 조회한 tb_spmgsupbsnsrecs
	 * @exception Exception
	 */
    TbSpmgsupbsnsrecsVO selectTbSpmgsupbsnsrecs(TbSpmgsupbsnsrecsVO vo) throws Exception;
    
    /**
	 * tb_spmgsupbsnsrecs 목록을 조회한다.
	 * @param searchVO - 조회할 정보가 담긴 VO
	 * @return tb_spmgsupbsnsrecs 목록
	 * @exception Exception
	 */
    List selectTbSpmgsupbsnsrecsList(TbSpmgsupbsnsrecsVO searchVO) throws Exception;
    
    /**
	 * tb_spmgsupbsnsrecs 총 갯수를 조회한다.
	 * @param searchVO - 조회할 정보가 담긴 VO
	 * @return tb_spmgsupbsnsrecs 총 갯수
	 * @exception
	 */
    int selectTbSpmgsupbsnsrecsListTotCnt(TbSpmgsupbsnsrecsVO searchVO);
    
}
