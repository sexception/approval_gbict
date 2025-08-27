package egovframework.com.sppartners.efd.service.impl;

import org.springframework.stereotype.Repository;

import egovframework.com.cmm.service.impl.EgovComAbstractDAO;
import egovframework.com.pohangTp.TbDti.service.TbDtiVO;
import egovframework.com.pohangTp.TbSdrs.service.TbSdrsPblancVO;
import egovframework.com.pohangTp.TbSpmg.service.BsnspblancVO;
import egovframework.com.pohangTp.fund.service.TbLocalfundVO;
import egovframework.com.sppartners.efd.service.CnsulVO;
import egovframework.com.sppartners.efd.service.Vcatnuse;

/**
 * 전자결재 중 발생하는 연계 처리에 대한 Dao Class 구현
 * 
 * @author 임종호
 * @since 2016. 9. 2.
 * @version 1.0
 * @see
 * <pre>
 * << 개정이력(Modification Information) >>
 *
 *   수정일      수정자           수정내용
 *  -------    --------    ---------------------------
 * 2016. 9. 2.  임종호         최초 생성
 *
 * </pre>
 */
@Repository("ApprovalOtherDao")
public class ApprovalOtherDao extends EgovComAbstractDAO{
	
	/**
	 * 휴가사용정보를 등록한다.
	 * @param vcatnuse 휴가사용정보가 담긴 객체
	 * @throws Exception
	 */
	public void insertVcatnuse(Vcatnuse vcatnuse) throws Exception {
		insert("ApprovalOtherDAO.insertVcatnuse", vcatnuse);
	}

	/**
	 * 전표관리 데이터 조회
	 * @param vo
	 * @return 
	 * @throws Exception
	 */
	public String selectFund(CnsulVO cnsulVO) throws Exception {
		return (String) select("ApprovalOtherDAO.selectFund", cnsulVO);
	}

	/**
	 * 전표관리 상태값 변경
	 * @param vo
	 * @throws Exception
	 */
	public void updateFund(TbLocalfundVO localfundVO) throws Exception {
		update("ApprovalOtherDAO.updateFund", localfundVO);
	}

	/**
	 * 전표관리 데이터 삭제 (반려시 localFund 테이블 데이터 삭제)
	 * @param vo
	 * @throws Exception
	 */
	public void deleteFund(TbLocalfundVO localfundVO) throws Exception {
		update("ApprovalOtherDAO.deleteFund", localfundVO);
	}

	/**
	 * 공고정보 상태값 변경
	 * @param vo
	 * @throws Exception
	 */
	public void updateTbSdrsPblanc(TbSdrsPblancVO vo) throws Exception {
		update("ApprovalOtherDAO.updateTbSdrsPblanc", vo);
	}
	
	/**
	 * 사업공고정보 상태값 변경
	 * @param vo
	 * @throws Exception
	 */
	public void updateBsnspblanc(BsnspblancVO vo) throws Exception {
		update("ApprovalOtherDAO.updateBsnspblanc", vo);
	}
	
	/**
	 * 수요조사정보 상태값 변경
	 * @param vo
	 * @throws Exception
	 */
	public void updateTbDti(TbDtiVO vo) throws Exception {
		update("ApprovalOtherDAO.updateTbDti", vo);
	}
	
	
	
}
