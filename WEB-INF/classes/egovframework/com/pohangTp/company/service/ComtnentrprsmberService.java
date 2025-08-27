package egovframework.com.pohangTp.company.service;

import java.util.List;

import egovframework.com.cmm.LoginVO;
import egovframework.com.pohangTp.TbSpmg.service.TbCpnyCommentVO;

/**
 * @Class Name : ComtnentrprsmberService.java
 * @Description : Comtnentrprsmber Business class
 * @Modification Information
 *
 * @author 이영목
 * @since 20160822
 * @version 1.0
 * @see
 *  
 *  Copyright (C)  All right reserved.
 */
public interface ComtnentrprsmberService {
	
    
    /**
	 * comtnentrprsmber을 수정한다.
	 * @param vo - 수정할 정보가 담긴 ComtnentrprsmberVO
	 * @return void형
	 * @exception Exception
	 */
    void updateComtnentrprsmber(ComtnentrprsmberVO vo) throws Exception;
    
    /**
	 * comtnentrprsmber을 삭제한다.
	 * @param vo - 삭제할 정보가 담긴 ComtnentrprsmberVO
	 * @return void형 
	 * @exception Exception
	 */
    void deleteComtnentrprsmber(ComtnentrprsmberVO vo) throws Exception;
    
    /**
	 * comtnentrprsmber을 조회한다.
	 * @param vo - 조회할 정보가 담긴 ComtnentrprsmberVO
	 * @return 조회한 comtnentrprsmber
	 * @exception Exception
	 */
    ComtnentrprsmberVO selectComtnentrprsmber(LoginVO vo) throws Exception;
    
    /**
	 * comtnentrprsmber 목록을 조회한다.
	 * @param searchVO - 조회할 정보가 담긴 VO
	 * @return comtnentrprsmber 목록
	 * @exception Exception
	 */
    List selectComtnentrprsmberList(ComtnentrprsmberDefaultVO searchVO) throws Exception;
    
    /**
	 * comtnentrprsmber 총 갯수를 조회한다.
	 * @param searchVO - 조회할 정보가 담긴 VO
	 * @return comtnentrprsmber 총 갯수
	 * @exception
	 */
    int selectComtnentrprsmberListTotCnt(ComtnentrprsmberDefaultVO searchVO) throws Exception;
    
    int selectDuplicateID(String entrprsMberId) throws Exception;
    
    int selectDuplicateBizrNo(String bizrno) throws Exception;
    
    int selectDuplicatePhone(String bizrno) throws Exception;
    
    int selectDuplicateEmail(String bizrno) throws Exception;
    
    void insertCompanymemberInsert(ComtnentrprsmberVO comtnentrprsmberVO) throws Exception;
    
    String selectComtnentrprsmber_mberId(String entrprsMberId) throws Exception;

	ComtnentrprsmberVO selectEntrprsESNTL_ID(ComtnentrprsmberVO comtnentrprsmberVO);
	
	void updatePassword(ComtnentrprsmberVO comtnentrprsmberVO) throws Exception;

	
	
	/**
	 * 기업관리 > 소속 회원 목록
	 * @param 
	 * @return 
	 * @exception
	 */
	List<?> selectCompMberMngList(ComtnentrprsmberVO comtnentrprsmberVO);

	/**
	 * 기업관리 > 소속 회원 등록
	 * @param 
	 * @return 
	 * @exception
	 */
	void insertMemberMng(ComtnentrprsmberVO comtnentrprsmberVO) throws Exception;

	/**
	 * 기업관리 > 소속 회원 수정
	 * @param 
	 * @return 
	 * @exception
	 */
	void updateMemberMng(ComtnentrprsmberVO comtnentrprsmberVO) throws Exception;

	/**
	 * 기업관리 > 회원 이용정지(해제) 수정
	 * @param 
	 * @return 
	 * @exception
	 */
	void modifyUseAt(ComtnentrprsmberVO comtnentrprsmberVO);

	int selectInsertUseAtChk(ComtnentrprsmberVO comtnentrprsmberVO);
	
	public void insertCpnyComment(TbCpnyCommentVO tbCpnyCommentVO);
	
	public void deleteCpnyComment(TbCpnyCommentVO tbCpnyCommentVO);
	
	public void updateCpnyComment(TbCpnyCommentVO tbCpnyCommentVO);
	
	public List<?> selectCpnyComment(LoginVO vo);
}
