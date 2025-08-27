package egovframework.com.pohangTp.company.service;

import java.util.List;
import egovframework.com.pohangTp.company.service.TbSpmgsuprealmtaskVO;

/**
 * @Class Name : TbSpmgsuprealmtaskService.java
 * @Description : TbSpmgsuprealmtask Business class
 * @Modification Information
 *
 * @author 이영목
 * @since 20160826
 * @version 1.0
 * @see
 *  
 *  Copyright (C)  All right reserved.
 */
public interface TbSpmgsuprealmtaskService {
	
	/**
	 * tb_spmgsuprealmtask을 등록한다.
	 * @param vo - 등록할 정보가 담긴 TbSpmgsuprealmtaskVO
	 * @return 등록 결과
	 * @exception Exception
	 */
    String insertTbSpmgsuprealmtask(TbSpmgsuprealmtaskVO vo) throws Exception;
    
    /**
	 * tb_spmgsuprealmtask을 수정한다.
	 * @param vo - 수정할 정보가 담긴 TbSpmgsuprealmtaskVO
	 * @return void형
	 * @exception Exception
	 */
    void updateTbSpmgsuprealmtask(TbSpmgsuprealmtaskVO vo) throws Exception;
    
    /**
	 * tb_spmgsuprealmtask을 삭제한다.
	 * @param vo - 삭제할 정보가 담긴 TbSpmgsuprealmtaskVO
	 * @return void형 
	 * @exception Exception
	 */
    void deleteTbSpmgsuprealmtask(TbSpmgsuprealmtaskVO vo) throws Exception;
    
    /**
	 * tb_spmgsuprealmtask을 조회한다.
	 * @param vo - 조회할 정보가 담긴 TbSpmgsuprealmtaskVO
	 * @return 조회한 tb_spmgsuprealmtask
	 * @exception Exception
	 */
    
    List<TbSpmgsuprealmtaskVO> selectTbSpmgsuprealmtaskList(TbSpmgcomlistVO vo) throws Exception;
    
    /**
	 * tb_spmgsuprealmtask을 삭제한다.
	 * @param vo - 삭제할 정보가 담긴 TbSpmgsuprealmtaskVO
	 * @return void형 
	 * @exception Exception
	 */
    void deleteTbSpmgsuprealmtask_all(TbSpmgsuprealmtaskVO vo) throws Exception;
}
