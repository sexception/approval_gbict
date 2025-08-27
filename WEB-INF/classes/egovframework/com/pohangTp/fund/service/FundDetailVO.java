package egovframework.com.pohangTp.fund.service;

import java.io.Serializable;

import com.ibm.icu.math.BigDecimal;

public class FundDetailVO implements Serializable {
	private static final long serialVersionUID = 1L;
	
	private String subject;
	private String coCd;
	private String isuDt;
	private Long isuSq;
	private Long lnSq;
	private String drcrNm;
	private String drcrFg;
	private String acctGroupNm;
	private String acctGroupNmk;
	private String acctCd;
	private String acctNm;
	private String acctNmk;
	private String prtNm;
	private String prtNmk;
	private String trNm;
	private String trNmk;
	private String rmkDc;
	private String rmkDck;
	private Double drAm;
	private Double crAm;
	private String isuDoc;
	private String isuDock;
	private String deptCd;
	private String deptNm;
	private String deptNmk;	
	private String empCd;
	private String korNm;
	private String korNmk;
	private String attrCd;
	private String attrNm;
	private String attrNmk;
	private String trFg;
	private String trfgNm;
	private String divCd;	
	private String divNm;
	private String divNmk;	
	private Double acctAm;		
	private String regBaNb;
	private String admitId;
	private String admitNm;
	private String admitNmk;
	private String jiroCd;
	private String bankNm;
	private String bankNmk;
	private String ceoNm;
	private String ceoNmk;
	private String depositor;	
	private String jeonjaNm;
	private String paymentPt;
	private String isuNm;
	private String endorsNm;
	private String isuNmk;
	private String endorsNmk;
	private String billFg1;
	private String billFg2;
	private String deptcdTy;
	private String ctDept;
	private String ctDeptNm;
	private String ctDeptNmk;	
	private String pjtcdTy;
	private String pjtCd;
	private String pjtNm;
	private String pjtNmk;
	private String ctnbTy;
	private String ctNb;
	private String frdtTy;
	private String frDt;
	private String todtTy;
	private String toDt;
	private String qtTy;
	private Double ctQt;
	private String amTy;
	private Double vatCtAm;
	private Double ctAm;
	private Double orgCtAm;
	private String rtTy;
	private Double ctRt;
	private String dealTy;
	private String ctDeal;
	private String dealNm;
	private String dealNmk;
	private String exchCtDeal;
	private String exchDealNm;
	private String exchDealNmk;	
	private String user1Ty;
	private String ctUser1;
	private String user1Nm;
	private String user1Nmk;
	private String user2Ty;
	private String ctUser2;
	private String user2Nm;
	private String user2Nmk;
	
	public String getSubject() {
		return subject;
	}
	public void setSubject(String subject) {
		this.subject = subject;
	}
	public String getCoCd() {
		return coCd;
	}
	public void setCoCd(String coCd) {
		this.coCd = coCd;
	}
	public String getIsuDt() {
		return isuDt;
	}
	public void setIsuDt(String isuDt) {
		this.isuDt = isuDt;
	}

	public Long getIsuSq() {
		return isuSq;
	}
	public void setIsuSq(Long isuSq) {
		this.isuSq = isuSq;
	}

	public String getDrcrNm() {
		return drcrNm;
	}
	public void setDrcrNm(String drcrNm) {
		this.drcrNm = drcrNm;
	}
	public String getDrcrFg() {
		return drcrFg;
	}
	public void setDrcrFg(String drcrFg) {
		this.drcrFg = drcrFg;
	}
	public String getAcctGroupNm() {
		return acctGroupNm;
	}
	public void setAcctGroupNm(String acctGroupNm) {
		this.acctGroupNm = acctGroupNm;
	}
	public String getAcctGroupNmk() {
		return acctGroupNmk;
	}
	public void setAcctGroupNmk(String acctGroupNmk) {
		this.acctGroupNmk = acctGroupNmk;
	}
	public String getAcctCd() {
		return acctCd;
	}
	public void setAcctCd(String acctCd) {
		this.acctCd = acctCd;
	}
	public String getAcctNm() {
		return acctNm;
	}
	public void setAcctNm(String acctNm) {
		this.acctNm = acctNm;
	}
	public String getAcctNmk() {
		return acctNmk;
	}
	public void setAcctNmk(String acctNmk) {
		this.acctNmk = acctNmk;
	}
	public String getPrtNm() {
		return prtNm;
	}
	public void setPrtNm(String prtNm) {
		this.prtNm = prtNm;
	}
	public String getPrtNmk() {
		return prtNmk;
	}
	public void setPrtNmk(String prtNmk) {
		this.prtNmk = prtNmk;
	}
	public String getTrNm() {
		return trNm;
	}
	public void setTrNm(String trNm) {
		this.trNm = trNm;
	}
	public String getTrNmk() {
		return trNmk;
	}
	public void setTrNmk(String trNmk) {
		this.trNmk = trNmk;
	}
	public String getRmkDc() {
		return rmkDc;
	}
	public void setRmkDc(String rmkDc) {
		this.rmkDc = rmkDc;
	}
	public String getRmkDck() {
		return rmkDck;
	}
	public void setRmkDck(String rmkDck) {
		this.rmkDck = rmkDck;
	}

	public String getIsuDoc() {
		return isuDoc;
	}
	public void setIsuDoc(String isuDoc) {
		this.isuDoc = isuDoc;
	}
	public String getIsuDock() {
		return isuDock;
	}
	public void setIsuDock(String isuDock) {
		this.isuDock = isuDock;
	}
	public String getDeptCd() {
		return deptCd;
	}
	public void setDeptCd(String deptCd) {
		this.deptCd = deptCd;
	}
	public String getDeptNm() {
		return deptNm;
	}
	public void setDeptNm(String deptNm) {
		this.deptNm = deptNm;
	}
	public String getDeptNmk() {
		return deptNmk;
	}
	public void setDeptNmk(String deptNmk) {
		this.deptNmk = deptNmk;
	}
	public String getEmpCd() {
		return empCd;
	}
	public void setEmpCd(String empCd) {
		this.empCd = empCd;
	}
	public String getKorNm() {
		return korNm;
	}
	public void setKorNm(String korNm) {
		this.korNm = korNm;
	}
	public String getKorNmk() {
		return korNmk;
	}
	public void setKorNmk(String korNmk) {
		this.korNmk = korNmk;
	}
	public String getAttrCd() {
		return attrCd;
	}
	public void setAttrCd(String attrCd) {
		this.attrCd = attrCd;
	}
	public String getAttrNm() {
		return attrNm;
	}
	public void setAttrNm(String attrNm) {
		this.attrNm = attrNm;
	}
	public String getAttrNmk() {
		return attrNmk;
	}
	public void setAttrNmk(String attrNmk) {
		this.attrNmk = attrNmk;
	}
	public String getTrFg() {
		return trFg;
	}
	public void setTrFg(String trFg) {
		this.trFg = trFg;
	}
	public String getTrfgNm() {
		return trfgNm;
	}
	public void setTrfgNm(String trfgNm) {
		this.trfgNm = trfgNm;
	}
	public String getDivCd() {
		return divCd;
	}
	public void setDivCd(String divCd) {
		this.divCd = divCd;
	}
	public String getDivNm() {
		return divNm;
	}
	public void setDivNm(String divNm) {
		this.divNm = divNm;
	}
	public String getDivNmk() {
		return divNmk;
	}
	public void setDivNmk(String divNmk) {
		this.divNmk = divNmk;
	}

	public String getRegBaNb() {
		return regBaNb;
	}
	public void setRegBaNb(String regBaNb) {
		this.regBaNb = regBaNb;
	}
	public String getAdmitId() {
		return admitId;
	}
	public void setAdmitId(String admitId) {
		this.admitId = admitId;
	}
	public String getAdmitNm() {
		return admitNm;
	}
	public void setAdmitNm(String admitNm) {
		this.admitNm = admitNm;
	}
	public String getAdmitNmk() {
		return admitNmk;
	}
	public void setAdmitNmk(String admitNmk) {
		this.admitNmk = admitNmk;
	}
	public String getJiroCd() {
		return jiroCd;
	}
	public void setJiroCd(String jiroCd) {
		this.jiroCd = jiroCd;
	}
	public String getBankNm() {
		return bankNm;
	}
	public void setBankNm(String bankNm) {
		this.bankNm = bankNm;
	}
	public String getBankNmk() {
		return bankNmk;
	}
	public void setBankNmk(String bankNmk) {
		this.bankNmk = bankNmk;
	}
	public String getCeoNm() {
		return ceoNm;
	}
	public void setCeoNm(String ceoNm) {
		this.ceoNm = ceoNm;
	}
	public String getCeoNmk() {
		return ceoNmk;
	}
	public void setCeoNmk(String ceoNmk) {
		this.ceoNmk = ceoNmk;
	}
	public String getDepositor() {
		return depositor;
	}
	public void setDepositor(String depositor) {
		this.depositor = depositor;
	}
	public String getJeonjaNm() {
		return jeonjaNm;
	}
	public void setJeonjaNm(String jeonjaNm) {
		this.jeonjaNm = jeonjaNm;
	}
	public String getPaymentPt() {
		return paymentPt;
	}
	public void setPaymentPt(String paymentPt) {
		this.paymentPt = paymentPt;
	}
	public String getIsuNm() {
		return isuNm;
	}
	public void setIsuNm(String isuNm) {
		this.isuNm = isuNm;
	}
	public String getEndorsNm() {
		return endorsNm;
	}
	public void setEndorsNm(String endorsNm) {
		this.endorsNm = endorsNm;
	}
	public String getIsuNmk() {
		return isuNmk;
	}
	public void setIsuNmk(String isuNmk) {
		this.isuNmk = isuNmk;
	}
	public String getEndorsNmk() {
		return endorsNmk;
	}
	public void setEndorsNmk(String endorsNmk) {
		this.endorsNmk = endorsNmk;
	}
	public String getBillFg1() {
		return billFg1;
	}
	public void setBillFg1(String billFg1) {
		this.billFg1 = billFg1;
	}
	public String getBillFg2() {
		return billFg2;
	}
	public void setBillFg2(String billFg2) {
		this.billFg2 = billFg2;
	}
	public String getDeptcdTy() {
		return deptcdTy;
	}
	public void setDeptcdTy(String deptcdTy) {
		this.deptcdTy = deptcdTy;
	}
	public String getCtDept() {
		return ctDept;
	}
	public void setCtDept(String ctDept) {
		this.ctDept = ctDept;
	}

	public String getCtDeptNm() {
		return ctDeptNm;
	}
	public void setCtDeptNm(String ctDeptNm) {
		this.ctDeptNm = ctDeptNm;
	}
	public String getCtDeptNmk() {
		return ctDeptNmk;
	}
	public void setCtDeptNmk(String ctDeptNmk) {
		this.ctDeptNmk = ctDeptNmk;
	}
	public String getPjtcdTy() {
		return pjtcdTy;
	}
	public void setPjtcdTy(String pjtcdTy) {
		this.pjtcdTy = pjtcdTy;
	}
	public String getPjtCd() {
		return pjtCd;
	}
	public void setPjtCd(String pjtCd) {
		this.pjtCd = pjtCd;
	}
	public String getPjtNm() {
		return pjtNm;
	}
	public void setPjtNm(String pjtNm) {
		this.pjtNm = pjtNm;
	}
	public String getPjtNmk() {
		return pjtNmk;
	}
	public void setPjtNmk(String pjtNmk) {
		this.pjtNmk = pjtNmk;
	}
	public String getCtnbTy() {
		return ctnbTy;
	}
	public void setCtnbTy(String ctnbTy) {
		this.ctnbTy = ctnbTy;
	}
	public String getCtNb() {
		return ctNb;
	}
	public void setCtNb(String ctNb) {
		this.ctNb = ctNb;
	}
	public String getFrdtTy() {
		return frdtTy;
	}
	public void setFrdtTy(String frdtTy) {
		this.frdtTy = frdtTy;
	}
	public String getFrDt() {
		return frDt;
	}
	public void setFrDt(String frDt) {
		this.frDt = frDt;
	}
	public String getTodtTy() {
		return todtTy;
	}
	public void setTodtTy(String todtTy) {
		this.todtTy = todtTy;
	}
	public String getToDt() {
		return toDt;
	}
	public void setToDt(String toDt) {
		this.toDt = toDt;
	}
	public String getQtTy() {
		return qtTy;
	}
	public void setQtTy(String qtTy) {
		this.qtTy = qtTy;
	}

	public String getAmTy() {
		return amTy;
	}
	public void setAmTy(String amTy) {
		this.amTy = amTy;
	}
		
	public String getRtTy() {
		return rtTy;
	}
	public void setRtTy(String rtTy) {
		this.rtTy = rtTy;
	}

	public String getDealTy() {
		return dealTy;
	}
	public void setDealTy(String dealTy) {
		this.dealTy = dealTy;
	}
	public String getCtDeal() {
		return ctDeal;
	}
	public void setCtDeal(String ctDeal) {
		this.ctDeal = ctDeal;
	}
	public String getDealNm() {
		return dealNm;
	}
	public void setDealNm(String dealNm) {
		this.dealNm = dealNm;
	}
	public String getDealNmk() {
		return dealNmk;
	}
	public void setDealNmk(String dealNmk) {
		this.dealNmk = dealNmk;
	}
	public String getExchCtDeal() {
		return exchCtDeal;
	}
	public void setExchCtDeal(String exchCtDeal) {
		this.exchCtDeal = exchCtDeal;
	}
	public String getExchDealNm() {
		return exchDealNm;
	}
	public void setExchDealNm(String exchDealNm) {
		this.exchDealNm = exchDealNm;
	}
	public String getExchDealNmk() {
		return exchDealNmk;
	}
	public void setExchDealNmk(String exchDealNmk) {
		this.exchDealNmk = exchDealNmk;
	}
	public String getUser1Ty() {
		return user1Ty;
	}
	public void setUser1Ty(String user1Ty) {
		this.user1Ty = user1Ty;
	}
	public String getCtUser1() {
		return ctUser1;
	}
	public void setCtUser1(String ctUser1) {
		this.ctUser1 = ctUser1;
	}
	public String getUser1Nm() {
		return user1Nm;
	}
	public void setUser1Nm(String user1Nm) {
		this.user1Nm = user1Nm;
	}
	public String getUser1Nmk() {
		return user1Nmk;
	}
	public void setUser1Nmk(String user1Nmk) {
		this.user1Nmk = user1Nmk;
	}
	public String getUser2Ty() {
		return user2Ty;
	}
	public void setUser2Ty(String user2Ty) {
		this.user2Ty = user2Ty;
	}
	public String getCtUser2() {
		return ctUser2;
	}
	public void setCtUser2(String ctUser2) {
		this.ctUser2 = ctUser2;
	}
	public String getUser2Nm() {
		return user2Nm;
	}
	public void setUser2Nm(String user2Nm) {
		this.user2Nm = user2Nm;
	}
	public String getUser2Nmk() {
		return user2Nmk;
	}
	public void setUser2Nmk(String user2Nmk) {
		this.user2Nmk = user2Nmk;
	}
	public Long getLnSq() {
		return lnSq;
	}
	public void setLnSq(Long lnSq) {
		this.lnSq = lnSq;
	}
	public Double getDrAm() {
		return drAm;
	}
	public void setDrAm(Double drAm) {
		this.drAm = drAm;
	}
	public Double getCrAm() {
		return crAm;
	}
	public void setCrAm(Double crAm) {
		this.crAm = crAm;
	}
	public Double getAcctAm() {
		return acctAm;
	}
	public void setAcctAm(Double acctAm) {
		this.acctAm = acctAm;
	}
	public Double getCtQt() {
		return ctQt;
	}
	public void setCtQt(Double ctQt) {
		this.ctQt = ctQt;
	}
	public Double getVatCtAm() {
		return vatCtAm;
	}
	public void setVatCtAm(Double vatCtAm) {
		this.vatCtAm = vatCtAm;
	}
	public Double getCtAm() {
		return ctAm;
	}
	public void setCtAm(Double ctAm) {
		this.ctAm = ctAm;
	}
	public Double getOrgCtAm() {
		return orgCtAm;
	}
	public void setOrgCtAm(Double orgCtAm) {
		this.orgCtAm = orgCtAm;
	}
	public Double getCtRt() {
		return ctRt;
	}
	public void setCtRt(Double ctRt) {
		this.ctRt = ctRt;
	}
	@Override
	public String toString() {
		StringBuilder builder = new StringBuilder();
		builder.append("FundDetailVO [subject=").append(subject)
				.append(", coCd=").append(coCd).append(", isuDt=")
				.append(isuDt).append(", isuSq=").append(isuSq)
				.append(", lnSq=").append(lnSq).append(", drcrNm=")
				.append(drcrNm).append(", drcrFg=").append(drcrFg)
				.append(", acctGroupNm=").append(acctGroupNm)
				.append(", acctGroupNmk=").append(acctGroupNmk)
				.append(", acctCd=").append(acctCd).append(", acctNm=")
				.append(acctNm).append(", acctNmk=").append(acctNmk)
				.append(", prtNm=").append(prtNm).append(", prtNmk=")
				.append(prtNmk).append(", trNm=").append(trNm)
				.append(", trNmk=").append(trNmk).append(", rmkDc=")
				.append(rmkDc).append(", rmkDck=").append(rmkDck)
				.append(", drAm=").append(drAm).append(", crAm=").append(crAm)
				.append(", isuDoc=").append(isuDoc).append(", isuDock=")
				.append(isuDock).append(", deptCd=").append(deptCd)
				.append(", deptNm=").append(deptNm).append(", deptNmk=")
				.append(deptNmk).append(", empCd=").append(empCd)
				.append(", korNm=").append(korNm).append(", korNmk=")
				.append(korNmk).append(", attrCd=").append(attrCd)
				.append(", attrNm=").append(attrNm).append(", attrNmk=")
				.append(attrNmk).append(", trFg=").append(trFg)
				.append(", trfgNm=").append(trfgNm).append(", divCd=")
				.append(divCd).append(", divNm=").append(divNm)
				.append(", divNmk=").append(divNmk).append(", acctAm=")
				.append(acctAm).append(", regBaNb=").append(regBaNb)
				.append(", admitId=").append(admitId).append(", admitNm=")
				.append(admitNm).append(", admitNmk=").append(admitNmk)
				.append(", jiroCd=").append(jiroCd).append(", bankNm=")
				.append(bankNm).append(", bankNmk=").append(bankNmk)
				.append(", ceoNm=").append(ceoNm).append(", ceoNmk=")
				.append(ceoNmk).append(", depositor=").append(depositor)
				.append(", jeonjaNm=").append(jeonjaNm).append(", paymentPt=")
				.append(paymentPt).append(", isuNm=").append(isuNm)
				.append(", endorsNm=").append(endorsNm).append(", isuNmk=")
				.append(isuNmk).append(", endorsNmk=").append(endorsNmk)
				.append(", billFg1=").append(billFg1).append(", billFg2=")
				.append(billFg2).append(", deptcdTy=").append(deptcdTy)
				.append(", ctDept=").append(ctDept).append(", ctDeptNm=")
				.append(ctDeptNm).append(", ctDeptNmk=").append(ctDeptNmk)
				.append(", pjtcdTy=").append(pjtcdTy).append(", pjtCd=")
				.append(pjtCd).append(", pjtNm=").append(pjtNm)
				.append(", pjtNmk=").append(pjtNmk).append(", ctnbTy=")
				.append(ctnbTy).append(", ctNb=").append(ctNb)
				.append(", frdtTy=").append(frdtTy).append(", frDt=")
				.append(frDt).append(", todtTy=").append(todtTy)
				.append(", toDt=").append(toDt).append(", qtTy=").append(qtTy)
				.append(", ctQt=").append(ctQt).append(", amTy=").append(amTy)
				.append(", vatCtAm=").append(vatCtAm).append(", ctAm=")
				.append(ctAm).append(", orgCtAm=").append(orgCtAm)
				.append(", rtTy=").append(rtTy).append(", ctRt=").append(ctRt)
				.append(", dealTy=").append(dealTy).append(", ctDeal=")
				.append(ctDeal).append(", dealNm=").append(dealNm)
				.append(", dealNmk=").append(dealNmk).append(", exchCtDeal=")
				.append(exchCtDeal).append(", exchDealNm=").append(exchDealNm)
				.append(", exchDealNmk=").append(exchDealNmk)
				.append(", user1Ty=").append(user1Ty).append(", ctUser1=")
				.append(ctUser1).append(", user1Nm=").append(user1Nm)
				.append(", user1Nmk=").append(user1Nmk).append(", user2Ty=")
				.append(user2Ty).append(", ctUser2=").append(ctUser2)
				.append(", user2Nm=").append(user2Nm).append(", user2Nmk=")
				.append(user2Nmk).append("]");
		return builder.toString();
	}	
}
