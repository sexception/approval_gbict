package egovframework.com.pohangTp.fund.service;

import java.util.List;

public interface FundService {

	FundVO selectNotApproFund(FundVO fundVO) throws Exception;
	
	List selectNotApproFundList(FundVO fundVO) throws Exception;
	
	int selectNotApproFundListCnt(FundVO fundVO) throws Exception;

	List selectFundDetail(FundVO fundVO) throws Exception;
	
	void updateNotApproFund(FundVO fundVO) throws Exception;
}
