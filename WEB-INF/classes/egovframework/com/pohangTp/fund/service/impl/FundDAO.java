package egovframework.com.pohangTp.fund.service.impl;

import java.util.List;

import org.springframework.stereotype.Repository;

import egovframework.com.cmm.service.impl.EgovComMssqlDAO;
import egovframework.com.pohangTp.fund.service.FundVO;

//@Repository("fundDAO")
public class FundDAO extends EgovComMssqlDAO {

	public List selectNotApproFundList(FundVO fundVO) throws Exception {
		// TODO Auto-generated method stub
		return list("fundDAO.selectNotApproFundList", fundVO);
	}
	
	public int selectNotApproFundListCnt(FundVO fundVO) throws Exception {
		// TODO Auto-generated method stub
		return (int) select("fundDAO.selectNotApproFundListCnt", fundVO);
	}
	
	public List selectFundDetail(FundVO fundVO) throws Exception {
		// TODO Auto-generated method stub
		return list("fundDAO.selectFundDetail", fundVO);
	}
	public void updateNotApproFund(FundVO fundVO) throws Exception{
		update("fundDAO.updateNotApproFund",fundVO);
	}
	public void updateInNotApproFund(FundVO fundVO) throws Exception{
		update("fundDAO.updateInNotApproFund",fundVO);
	}
	public FundVO selectNotApproFund(FundVO fundVO) throws Exception{
		return (FundVO) select("fundDAO.selectNotApproFund",fundVO);
	}
	
}
