package egovframework.com.sppartners.vcatn.service.impl;

import java.util.List;

import javax.annotation.Resource;

import org.springframework.stereotype.Service;

import egovframework.com.cop.smt.sim.service.IndvdlSchdulManageVO;
import egovframework.com.cop.smt.sim.service.impl.IndvdlSchdulManageDao;
import egovframework.com.sppartners.vcatn.dao.VacationDAO;
import egovframework.com.sppartners.vcatn.service.VacationService;
import egovframework.com.sppartners.vcatn.vo.VcatnCancel;
import egovframework.com.sppartners.vcatn.vo.VcatnCreat;
import egovframework.com.sppartners.vcatn.vo.VcatnCreatVO;
import egovframework.rte.fdl.idgnr.EgovIdGnrService;

@Service("vacationService")
public class VacationServiceImpl implements VacationService {

	//현재 날짜 사용하기 위한 객체 생성 
	java.util.Calendar cal = java.util.Calendar.getInstance();

	@Resource(name = "vacationDAO")
	private VacationDAO vacationDAO;

	@Resource(name = "vcatnUseIdGnrService")
	private EgovIdGnrService vcatnUseIdGnrService;

	@Resource(name="deptSchdulManageIdGnrService")
	private EgovIdGnrService idgenService;

	@Resource(name="indvdlSchdulManageDao")
	private IndvdlSchdulManageDao indvdlSchdulManageDao;

	/**
	 * 휴가 사용 목록 조회
	 */
	@Override
	public List<VcatnCreatVO> selectVacationUseList(VcatnCreatVO vcatnCreatVO) throws Exception {
		return vacationDAO.selectVacationUseList(vcatnCreatVO);
	}

	/**
	 * 휴가 사용 목록 총 갯수
	 * 
	 * @param vcatnCreatVO
	 * @return
	 * @throws Exception
	 */
	@Override
	public int selectVacationUseTotCnt(VcatnCreatVO vcatnCreatVO) throws Exception {
		return vacationDAO.selectVacationUseTotCnt(vcatnCreatVO);
	}

	/**
	 * 휴가 사용 일수 조회
	 */
	@Override
	public String selectUseableVacationDayCnt(VcatnCreat vcatnCreat) throws Exception {
		int year = cal.get(java.util.Calendar.YEAR);
		String nowYear = Integer.toString(year);
		vcatnCreat.setUseYear(nowYear);
		int vcatnCreatDayCnt = vacationDAO.selectVacationCreatDayCnt(vcatnCreat);
		String vcatnUseDayCnt = vacationDAO.selectVacationUseDayCnt(vcatnCreat);
		String vcatnCancelDayCnt = vacationDAO.selectVacationCancelDaycnt(vcatnCreat);
		
		float uDay = 0;
		if (vcatnUseDayCnt != null) {
			uDay = Float.parseFloat(vcatnUseDayCnt);
		}
		
		float cancelDay = 0;
		if( vcatnCancelDayCnt != null ) {
			cancelDay = Float.parseFloat(vcatnCancelDayCnt);
		}
		
		float cDay = (float) vcatnCreatDayCnt;
		float ableCnt = cDay - uDay + cancelDay;
		String useableVcatnDayCnt = "" + ableCnt;
		return useableVcatnDayCnt;
	}

	/**
	 * 휴가 취소 정보를 조회한다.
	 * @param vcatnCancel
	 * @return
	 */
	@Override
	public VcatnCancel selectVacationCancel(VcatnCancel vcatnCancel) throws Exception {
		return vacationDAO.selectVacationCancel(vcatnCancel);
	};

	/**
	 * 휴가 사용 상세 정보
	 */
	@Override
	public VcatnCreat selectVacationUse(VcatnCreat vcatnCreat) throws Exception {
		VcatnCreat selectVcatnUse = vacationDAO.selectVacationUse(vcatnCreat);
		return selectVcatnUse;
	}

	/**
	 * 휴가 취소 등록
	 * @param vcatnCancel
	 */
	@Override
	public void insertVacationCancel(VcatnCancel vcatnCancel) throws Exception {
		vacationDAO.insertVacationCancel(vcatnCancel);
	}

	/**
	 * 등록 휴가 승인/반려
	 * 
	 * @param vcatnCreatVO
	 * @return
	 * @throws Exception
	 */
	@Override
	public void updateVacationConfm(VcatnCreat vcatnCreat) throws Exception {
		//최종 승인시 일정 추가
		if(vcatnCreat.getSanctnSttus().equals("04")){
			// 일정관리 추가
			String sMakeId = idgenService.getNextStringId();
			IndvdlSchdulManageVO indvdlSchdulManageVO = new IndvdlSchdulManageVO();
			indvdlSchdulManageVO.setSchdulId(sMakeId);
			if(vcatnCreat.getCodeNm().equals("반일(오전)") || vcatnCreat.getCodeNm().equals("반일(오후)")){
				indvdlSchdulManageVO.setSchdulSe("K");                              // 일정구분
			}
			else{
				indvdlSchdulManageVO.setSchdulSe("J");                              // 일정구분
			}
			indvdlSchdulManageVO.setSchdulKindCode("3");                        // 공개범위(재단)
			indvdlSchdulManageVO.setSchdulBgnde(vcatnCreat.getVcatnBgnde() + "0000");   // 시작일
			indvdlSchdulManageVO.setSchdulEndde(vcatnCreat.getVcatnEndde() + "0000");   // 종료일
			indvdlSchdulManageVO.setSchdulNm("[휴가] "+vcatnCreat.getUserNm() + " " + vcatnCreat.getCodeNm());   // 제목
			indvdlSchdulManageVO.setSchdulCn(vcatnCreat.getVcatnDc());         // 내용
			indvdlSchdulManageVO.setSchdulPlace("");                           // 장소
			indvdlSchdulManageVO.setSchdulIpcrCode("C");                        // 중요도(하)
			indvdlSchdulManageVO.setFrstRegisterId(vcatnCreat.getEsntlId());            // 등록자
			indvdlSchdulManageVO.setLastUpdusrId(vcatnCreat.getEsntlId());            // 수정자
			indvdlSchdulManageVO.setCnsulId(vcatnCreat.getVcatnCreatId());            //휴가 아이디

			indvdlSchdulManageDao.insertIndvdlSchdulManage(indvdlSchdulManageVO);
		}
		vacationDAO.updateVacationConfm(vcatnCreat);
	}

	/**
	 * 휴가 취소 삭제
	 * @param vcatnCancel
	 */
	@Override
	public void deleteVacationCancel(VcatnCancel vcatnCancel) throws Exception {
		vacationDAO.deleteVacationCancel(vcatnCancel);
	};

	/**
	 * 휴가 사용 등록
	 */
	@Override
	public void insertVacationUse(VcatnCreat vcatnCreat) throws Exception {
		//결재상태 상신으로 입력
		vcatnCreat.setSanctnSttus("02");
		//현재 년 입력
		int year = cal.get(java.util.Calendar.YEAR);
		String nowYear = Integer.toString(year);
		vcatnCreat.setUseYear(nowYear);
		vcatnCreat.setVcatnUseId(vcatnUseIdGnrService.getNextStringId());
		vacationDAO.insertVacationUse(vcatnCreat);
	}

	/**
	 * 휴가 취소가 가능한 휴가 승인 목록을 가져온다.
	 * @param vcatnCreatVO
	 * @return
	 */
	@Override
	public List<VcatnCreatVO> selectVacationCancelList(VcatnCreatVO vcatnCreatVO) throws Exception {
		return vacationDAO.selectVacationCancelList(vcatnCreatVO);
	}

	/**
	 * 팀장 및 부서장 (ID,NAME) / 팀장 및 부서장 대결자 (ID, NAME)
	 * @param VcatnCreatVO
	 * @return
	 */
	@Override
	public List<VcatnCreatVO> selectCheckList(VcatnCreatVO vcatnCreatVO) throws Exception {
		return vacationDAO.selectCheckList(vcatnCreatVO);
	}

	/**
	 * 등록된 일정 체크
	 * @param VcatnCreatVO
	 * @return
	 */
	@Override
	public int vacationCheck(VcatnCreat vcatnCreat) throws Exception {
		return vacationDAO.vacationCheck(vcatnCreat);
	}
}
