package egovframework.com.pohangTp.company.service.impl;

import java.util.List;

import javax.annotation.Resource;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Service;

import egovframework.com.cmm.LoginVO;
import egovframework.com.pohangTp.TbSpmg.service.TbCpnyCommentVO;
import egovframework.com.pohangTp.company.service.ComtnentrprsmberDefaultVO;
import egovframework.com.pohangTp.company.service.ComtnentrprsmberService;
import egovframework.com.pohangTp.company.service.ComtnentrprsmberVO;
import egovframework.com.utl.sim.service.EgovFileScrty;
import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.fdl.idgnr.EgovIdGnrService;

/**
 * @Class Name : ComtnentrprsmberServiceImpl.java
 * @Description : Comtnentrprsmber Business Implement class
 * @Modification Information
 *
 * @author 이영목
 * @since 20160822
 * @version 1.0
 * @see
 *  
 *  Copyright (C)  All right reserved.
 */



@Service("comtnentrprsmberService")
public class ComtnentrprsmberServiceImpl extends EgovAbstractServiceImpl implements
        ComtnentrprsmberService {
        
    private static final Logger LOGGER = LoggerFactory.getLogger(ComtnentrprsmberServiceImpl.class);

    @Resource(name="comtnentrprsmberDAO")
    private ComtnentrprsmberDAO comtnentrprsmberDAO;
    
    
    /** egovUsrCnfrmIdGnrService */
    @Resource(name="egovUsrCnfrmIdGnrService")
    private EgovIdGnrService idgenService;
    /** ID Generation */
    //@Resource(name="{egovComtnentrprsmberIdGnrService}")    
    //private EgovIdGnrService egovIdGnrService;


    /**
	 * comtnentrprsmber을 수정한다.
	 * @param vo - 수정할 정보가 담긴 ComtnentrprsmberVO
	 * @return void형
	 * @exception Exception
	 */
    public void updateComtnentrprsmber(ComtnentrprsmberVO vo) throws Exception {
        //패스워드 암호화
//    	if(vo.getEntrprsMberPassword().isEmpty())
//    		comtnentrprsmberDAO.updateNoPassComtnentrprsmber(vo);
//    	else{
    	if(!vo.getEntrprsMberPassword().isEmpty())
    	{
    		String pass = EgovFileScrty.encryptPassword(vo.getEntrprsMberPassword(), vo.getEntrprsMberId());
    		vo.setEntrprsMberPassword(pass);
    	}
        	
        comtnentrprsmberDAO.updateComtnentrprsmber(vo);	
        comtnentrprsmberDAO.updateEntInfo(vo);
        
//    	}
    }

    /**
	 * comtnentrprsmber을 삭제한다.
	 * @param vo - 삭제할 정보가 담긴 ComtnentrprsmberVO
	 * @return void형 
	 * @exception Exception
	 */
    public void deleteComtnentrprsmber(ComtnentrprsmberVO vo) throws Exception {
        comtnentrprsmberDAO.deleteComtnentrprsmber(vo);
    }

    /**
	 * comtnentrprsmber을 조회한다.
	 * @param vo - 조회할 정보가 담긴 ComtnentrprsmberVO
	 * @return 조회한 comtnentrprsmber
	 * @exception Exception
	 */
    public ComtnentrprsmberVO selectComtnentrprsmber(LoginVO vo) throws Exception {
        ComtnentrprsmberVO resultVO = comtnentrprsmberDAO.selectComtnentrprsmber(vo);
        if (resultVO == null)
            throw processException("info.nodata.msg");
        return resultVO;
    }

    /**
	 * comtnentrprsmber 목록을 조회한다.
	 * @param searchVO - 조회할 정보가 담긴 VO
	 * @return comtnentrprsmber 목록
	 * @exception Exception
	 */
    public List<?> selectComtnentrprsmberList(ComtnentrprsmberDefaultVO searchVO) throws Exception {
        return comtnentrprsmberDAO.selectComtnentrprsmberList(searchVO);
    }

    /**
	 * comtnentrprsmber 총 갯수를 조회한다.
	 * @param searchVO - 조회할 정보가 담긴 VO
	 * @return comtnentrprsmber 총 갯수
	 * @exception
	 */
    public int selectComtnentrprsmberListTotCnt(ComtnentrprsmberDefaultVO searchVO) throws Exception {
		return comtnentrprsmberDAO.selectComtnentrprsmberListTotCnt(searchVO);
	}

	@Override
	public int selectDuplicateID(String entrprsMberId) throws Exception {
		// TODO Auto-generated method stub
		return comtnentrprsmberDAO.selectDuplicateID(entrprsMberId);
	}

	@Override
	public int selectDuplicateBizrNo(String bizrno) throws Exception {
		// TODO Auto-generated method stub
		return comtnentrprsmberDAO.selectDuplicateBizrNo(bizrno);
	}
	
	@Override
	public int selectDuplicatePhone(String mbtlnum) throws Exception {
		// TODO Auto-generated method stub
		return comtnentrprsmberDAO.selectDuplicatePhone(mbtlnum);
	}
	
	@Override
	public int selectDuplicateEmail(String applcntEmailAdres) throws Exception {
		// TODO Auto-generated method stub
		return comtnentrprsmberDAO.selectDuplicateEmail(applcntEmailAdres);
	}

	@Override
	public void insertCompanymemberInsert(ComtnentrprsmberVO comtnentrprsmberVO) throws Exception {
		// TODO Auto-generated method stub
		//고유아이디 셋팅
    	String uniqId = idgenService.getNextStringId();
    	comtnentrprsmberVO.setEsntlId(uniqId);
    	comtnentrprsmberVO.setFirstEsntlId(uniqId);
        //패스워드 암호화
		String pass = EgovFileScrty.encryptPassword(comtnentrprsmberVO.getEntrprsMberPassword(), comtnentrprsmberVO.getEntrprsMberId());
		comtnentrprsmberVO.setEntrprsMberPassword(pass);
		
		comtnentrprsmberDAO.insertCompanymemberInsert(comtnentrprsmberVO);

	}

	@Override
	public String selectComtnentrprsmber_mberId(String entrprsMberId) throws Exception {
		// TODO Auto-generated method stub
		return comtnentrprsmberDAO.selectComtnentrprsmber_mberId(entrprsMberId);
	}

	@Override
	public ComtnentrprsmberVO selectEntrprsESNTL_ID(ComtnentrprsmberVO comtnentrprsmberVO) {
		// TODO Auto-generated method stub
		return comtnentrprsmberDAO.selectEntrprsESNTL_ID(comtnentrprsmberVO);
	}

	@Override
	public void updatePassword(ComtnentrprsmberVO comtnentrprsmberVO) throws Exception {
		// TODO Auto-generated method stub
		comtnentrprsmberDAO.updatePassword(comtnentrprsmberVO);
	}

	@Override
	public List<?> selectCompMberMngList(ComtnentrprsmberVO comtnentrprsmberVO) {
		return comtnentrprsmberDAO.selectCompMberMngList(comtnentrprsmberVO);
	}

	@Override
	public void insertMemberMng(ComtnentrprsmberVO comtnentrprsmberVO) throws Exception {
		//고유아이디 셋팅
    	String uniqId = idgenService.getNextStringId();
    	comtnentrprsmberVO.setEsntlId(uniqId);
        //패스워드 암호화
		String pass = EgovFileScrty.encryptPassword(comtnentrprsmberVO.getEntrprsMberPassword(), comtnentrprsmberVO.getEntrprsMberId());
		comtnentrprsmberVO.setEntrprsMberPassword(pass);
		
		comtnentrprsmberDAO.insertMemberMng(comtnentrprsmberVO);
	}

	@Override
	public void updateMemberMng(ComtnentrprsmberVO vo) throws Exception {
		if(!vo.getEntrprsMberPassword().isEmpty())
    	{
    		String pass = EgovFileScrty.encryptPassword(vo.getEntrprsMberPassword(), vo.getEntrprsMberId());
    		vo.setEntrprsMberPassword(pass);
    	}
        	
        comtnentrprsmberDAO.updateMemberMng(vo);	
		
	}

	@Override
	public void modifyUseAt(ComtnentrprsmberVO comtnentrprsmberVO) {
		comtnentrprsmberDAO.modifyUseAt(comtnentrprsmberVO);
	}

	@Override
	public int selectInsertUseAtChk(ComtnentrprsmberVO comtnentrprsmberVO) {
		return comtnentrprsmberDAO.selectInsertUseAtChk(comtnentrprsmberVO);
	}

	@Override
	public void insertCpnyComment(TbCpnyCommentVO tbCpnyCommentVO) {
		comtnentrprsmberDAO.insertCpnyComment(tbCpnyCommentVO);
		
	}

	@Override
	public void deleteCpnyComment(TbCpnyCommentVO tbCpnyCommentVO) {
		comtnentrprsmberDAO.deleteCpnyComment(tbCpnyCommentVO);
		
	}

	@Override
	public void updateCpnyComment(TbCpnyCommentVO tbCpnyCommentVO) {
		comtnentrprsmberDAO.updateCpnyComment(tbCpnyCommentVO);
		
	}

	@Override
	public List<?> selectCpnyComment(LoginVO vo) {
		
		return comtnentrprsmberDAO.selectCpnyComment(vo);
	}
}
