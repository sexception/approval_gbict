package egovframework.com.pohangTp.TbSpmg.service;

import java.math.BigDecimal;
import java.util.List;

public class TbBsnsProgressCmtVO {
	private BigDecimal bsnsPblanc;
	
	private String bsnsName;
	
	private String year;
	
	private String month;
	
	private String comment;

	private List<TbBsnsProgressCmtVO> tbBsnsProgressCmtVOList;


	public BigDecimal getBsnsPblanc() {
		return bsnsPblanc;
	}

	public void setBsnsPblanc(BigDecimal bsnsPblanc) {
		this.bsnsPblanc = bsnsPblanc;
	}

	public String getBsnsName() {
		return bsnsName;
	}

	public void setBsnsName(String bsnsName) {
		this.bsnsName = bsnsName;
	}

	public String getYear() {
		return year;
	}

	public void setYear(String year) {
		this.year = year;
	}

	public String getMonth() {
		return month;
	}

	public void setMonth(String month) {
		this.month = month;
	}

	public String getComment() {
		return comment;
	}

	public void setComment(String comment) {
		this.comment = comment;
	}

	public List<TbBsnsProgressCmtVO> getTbBsnsProgressCmtVOList() {
		return tbBsnsProgressCmtVOList;
	}

	public void setTbBsnsProgressCmtVOList(
			List<TbBsnsProgressCmtVO> tbBsnsProgressCmtVOList) {
		this.tbBsnsProgressCmtVOList = tbBsnsProgressCmtVOList;
	}


	
	
	
	
}
