package egovframework.com.pohangTp.company.service.impl;

import java.util.List;

import org.springframework.stereotype.Repository;

import egovframework.com.cmm.LoginVO;
import egovframework.com.cmm.service.impl.EgovComAbstractDAO;
import egovframework.com.pohangTp.TbSpmg.service.TbCpnyCommentVO;
import egovframework.com.pohangTp.company.service.ComtnentrprsmberDefaultVO;
import egovframework.com.pohangTp.company.service.ComtnentrprsmberVO;

/**
 * @Class Name : ComtnentrprsmberDAO.java
 * @Description : Comtnentrprsmber DAO Class
 * @Modification Information
 *
 * @author 이영목
 * @since 20160822
 * @version 1.0
 * @see
 *  
 *  Copyright (C)  All right reserved.
 */

@Repository("comtnentrprsmberDAO")
public class ComtnentrprsmberDAO extends EgovComAbstractDAO {

    /**
	 * comtnentrprsmber을 수정한다.
	 * @param vo - 수정할 정보가 담긴 ComtnentrprsmberVO
	 * @return void형
	 * @exception Exception
	 */
    public void updateComtnentrprsmber(ComtnentrprsmberVO vo) throws Exception {
   		update("comtnentrprsmberDAO.updateComtnentrprsmber_S", vo);
    }

    
    /**
	 * comtnentrprsmber을 수정한다.
	 * @param vo - 수정할 정보가 담긴 ComtnentrprsmberVO 패스워드 제외
	 * @return void형
	 * @exception Exception
	 */
    public void updateNoPassComtnentrprsmber(ComtnentrprsmberVO vo) throws Exception {
   		update("comtnentrprsmberDAO.updateNoPassComtnentrprsmber", vo);
    }
    
    /**
	 * comtnentrprsmber을 삭제한다.
	 * @param vo - 삭제할 정보가 담긴 ComtnentrprsmberVO
	 * @return void형 
	 * @exception Exception
	 */
    public void deleteComtnentrprsmber(ComtnentrprsmberVO vo) throws Exception {
        delete("comtnentrprsmberDAO.deleteComtnentrprsmber_S", vo);
    }

    /**
	 * comtnentrprsmber을 조회한다.
	 * @param vo - 조회할 정보가 담긴 ComtnentrprsmberVO
	 * @return 조회한 comtnentrprsmber
	 * @exception Exception
	 */
    public ComtnentrprsmberVO selectComtnentrprsmber(LoginVO vo) throws Exception {
        return (ComtnentrprsmberVO) select("comtnentrprsmberDAO.selectComtnentrprsmber_S", vo);
    }

    /**
	 * comtnentrprsmber 목록을 조회한다.
	 * @param searchMap - 조회할 정보가 담긴 Map
	 * @return comtnentrprsmber 목록
	 * @exception Exception
	 */
    public List<?> selectComtnentrprsmberList(ComtnentrprsmberDefaultVO searchVO) throws Exception {
        return list("comtnentrprsmberDAO.selectComtnentrprsmberList_D", searchVO);
    }

    /**
	 * comtnentrprsmber 총 갯수를 조회한다.
	 * @param searchMap - 조회할 정보가 담긴 Map
	 * @return comtnentrprsmber 총 갯수
	 * @exception
	 */
    public int selectComtnentrprsmberListTotCnt(ComtnentrprsmberDefaultVO searchVO) {
        return (Integer)select("comtnentrprsmberDAO.selectComtnentrprsmberListTotCnt_S", searchVO);
    }
    
    /**
	 * 중복아이디  갯수를 조회한다.
	 * @exception
	 */
    public int selectDuplicateID(String entrprsMberId) {
        return (Integer)select("comtnentrprsmberDAO.selectDuplicateID", entrprsMberId);
    }

    /**
	 * 중복사업자번호  갯수를 조회한다.
	 * @exception
	 */
    public int selectDuplicateBizrNo(String bizrno) {
		// TODO Auto-generated method stub
    	return (Integer)select("comtnentrprsmberDAO.selectDuplicateBizrNo",bizrno);
	}
    
    /**
	 * 중복 휴대전화번호  갯수를 조회한다.
	 * @exception
	 */
    public int selectDuplicatePhone(String mbtlnum) {
		// TODO Auto-generated method stub
    	return (Integer)select("comtnentrprsmberDAO.selectDuplicatePhone",mbtlnum);
	}
    
    /**
	 * 중복 이메일 갯수를 조회한다.
	 * @exception
	 */
    public int selectDuplicateEmail(String applcntEmailAdres) {
		// TODO Auto-generated method stub
    	return (Integer)select("comtnentrprsmberDAO.selectDuplicateEmail",applcntEmailAdres);
	}
    
    public void insertCompanymemberInsert(ComtnentrprsmberVO comtnentrprsmberVO) {
		// TODO Auto-generated method stub
    	insert("comtnentrprsmberDAO.insertCompanymemberInsert",comtnentrprsmberVO);
	}


	public String selectComtnentrprsmber_mberId(String entrprsMberId) {
		// TODO Auto-generated method stub
		return (String) select("comtnentrprsmberDAO.selectComtnentrprsmber_mberId",entrprsMberId);
	}


	public ComtnentrprsmberVO selectEntrprsESNTL_ID(ComtnentrprsmberVO comtnentrprsmberVO) {
		// TODO Auto-generated method stub
		return (ComtnentrprsmberVO) select("comtnentrprsmberDAO.selectEntrprsESNTL_ID",comtnentrprsmberVO);
	}									   


	public void updatePassword(ComtnentrprsmberVO comtnentrprsmberVO) {
		// TODO Auto-generated method stub
	    update("comtnentrprsmberDAO.updatePassword",comtnentrprsmberVO);
	}


	public List<?> selectCompMberMngList(ComtnentrprsmberVO comtnentrprsmberVO) {
		// TODO Auto-generated method stub
		return list("comtnentrprsmberDAO.selectCompMberMngList", comtnentrprsmberVO);
	}


	public void insertMemberMng(ComtnentrprsmberVO comtnentrprsmberVO) {
		insert("comtnentrprsmberDAO.insertMemberMng",comtnentrprsmberVO);
		
	}


	public void updateMemberMng(ComtnentrprsmberVO vo) {
		update("comtnentrprsmberDAO.updateMemberMng", vo);
	}


	public void modifyUseAt(ComtnentrprsmberVO comtnentrprsmberVO) {
		update("comtnentrprsmberDAO.modifyUseAt", comtnentrprsmberVO);
	}


	public void updateEntInfo(ComtnentrprsmberVO vo) {
		update("comtnentrprsmberDAO.updateEntInfo", vo);
		
	}

	public int selectInsertUseAtChk(ComtnentrprsmberVO comtnentrprsmberVO) {
		return (int) select("comtnentrprsmberDAO.selectInsertUseAtChk", comtnentrprsmberVO);
	}    
	
	public void insertCpnyComment(TbCpnyCommentVO tbCpnyCommentVO) {
		insert("comtnentrprsmberDAO.insertCpnyComment",tbCpnyCommentVO);
		
	}
	
	public void updateCpnyComment(TbCpnyCommentVO tbCpnyCommentVO) {
		update("comtnentrprsmberDAO.updateCpnyComment",tbCpnyCommentVO);
		
	}
	
	public void deleteCpnyComment(TbCpnyCommentVO tbCpnyCommentVO) {
		delete("comtnentrprsmberDAO.deleteCpnyComment",tbCpnyCommentVO);
		
	}
	
	public List<?> selectCpnyComment(LoginVO vo) {
		return list("comtnentrprsmberDAO.selectCpnyComment",vo);
		
	}
	
}
