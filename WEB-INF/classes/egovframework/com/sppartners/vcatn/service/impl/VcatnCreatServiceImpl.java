package egovframework.com.sppartners.vcatn.service.impl;

import java.util.List;

import javax.annotation.Resource;

import org.springframework.stereotype.Service;

import egovframework.com.cop.smt.sim.service.IndvdlSchdulManageVO;
import egovframework.com.cop.smt.sim.service.impl.IndvdlSchdulManageDao;
import egovframework.com.sppartners.vcatn.dao.VcatnCreatDAO;
import egovframework.com.sppartners.vcatn.service.VcatnCreatService;
import egovframework.com.sppartners.vcatn.vo.VcatnCancel;
import egovframework.com.sppartners.vcatn.vo.VcatnCreat;
import egovframework.com.sppartners.vcatn.vo.VcatnCreatVO;
import egovframework.rte.fdl.idgnr.EgovIdGnrService;

@Service("vcatnCreatService")
public class VcatnCreatServiceImpl implements VcatnCreatService {
	//현재 날짜 사용하기 위한 객체 생성 
	java.util.Calendar cal = java.util.Calendar.getInstance();

	@Resource(name = "vcatnCreatIdGnrService")
	private EgovIdGnrService vcatnCreatIdGnrService;
	
	@Resource(name = "vcatnUseIdGnrService")
	private EgovIdGnrService vcatnUseIdGnrService;
	
	@Resource(name = "vcatnCreatDAO")
	private VcatnCreatDAO vcatnCreatDAO;
	
	@Resource(name="deptSchdulManageIdGnrService")
	private EgovIdGnrService idgenService;
	
	@Resource(name="indvdlSchdulManageDao")
	private IndvdlSchdulManageDao indvdlSchdulManageDao;

	/**
	 * 휴가 생성 목록 조회
	 */
	@Override
	public List<VcatnCreatVO> selectVcatnCreatList(VcatnCreatVO vcatnCreatVO) throws Exception {
		return vcatnCreatDAO.selectVcatnCreatList(vcatnCreatVO);
	}

	/**
	 * 휴가 생성 조회
	 */
	@Override
	public VcatnCreatVO selectVcatnCreat(VcatnCreatVO vcatnCreatVO) throws Exception {
		return vcatnCreatDAO.selectVcatnCreat(vcatnCreatVO);
	}

	/**
	 * 휴가 생성 목록 총개수 조회
	 * 
	 * @param vcatnCreatVO
	 * @return
	 * @throws Exception
	 */
	@Override
	public int selectVcatnCreatTotCnt(VcatnCreatVO vcatnCreatVO) throws Exception {
		return vcatnCreatDAO.selectVcatnCreatTotCnt(vcatnCreatVO);
	}

	/**
	 * 휴가 생성 등록
	 */
	@Override
	public void insertVcatnCreat(VcatnCreat vcatnCreat) throws Exception {
		vcatnCreat.setVcatnCreatId(vcatnCreatIdGnrService.getNextStringId());
		vcatnCreatDAO.insertVcatnCreat(vcatnCreat);
	}

	/**
	 * 휴가 생성 수정
	 */
	@Override
	public void updateVcatnCreat(VcatnCreat vcatnCreat) throws Exception {
		vcatnCreatDAO.updateVcatnCreat(vcatnCreat);
	}

	/**
	 * 휴가 생성 삭제
	 */
	@Override
	public void deleteVcatnCreat(VcatnCreat vcatnCreat) throws Exception {
		vcatnCreatDAO.deleteVcatnCreat(vcatnCreat);
	}
	
	/**
	 * 휴가 사용 등록
	 */
	@Override
	public void insertVcatnUse(VcatnCreat vcatnCreat) throws Exception {
		//결재상태 상신으로 입력
		vcatnCreat.setSanctnSttus("02");
		//현재 년 입력
		int year = cal.get(java.util.Calendar.YEAR);
		String nowYear = Integer.toString(year);
		vcatnCreat.setUseYear(nowYear);
		vcatnCreat.setVcatnUseId(vcatnUseIdGnrService.getNextStringId());
		vcatnCreatDAO.insertVcatnUse(vcatnCreat);
	}
	/**
	 * 휴가 사용 목록 조회
	 */
	@Override
	public List<VcatnCreatVO> selectVcatnUseList(VcatnCreatVO vcatnCreatVO) throws Exception {
		return vcatnCreatDAO.selectVcatnUseList(vcatnCreatVO);
	}
	
	/**
	 * 휴가 사용 일수 조회
	 */
	@Override
	public String selectUseableVcatnDayCnt(VcatnCreat vcatnCreat) throws Exception {
		int year = cal.get(java.util.Calendar.YEAR);
		String nowYear = Integer.toString(year);
		vcatnCreat.setUseYear(nowYear);
		int vcatnCreatDayCnt = vcatnCreatDAO.selectVcatnCreatDayCnt(vcatnCreat);
		String vcatnUseDayCnt = vcatnCreatDAO.selectVcatnUseDayCnt(vcatnCreat);
		String vcatnCancelDayCnt = vcatnCreatDAO.selectVcatnCancelDaycnt(vcatnCreat);
		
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
	 * 휴가 사용 상세 정보
	 */
	@Override
	public VcatnCreat selectVcatnUse(VcatnCreat vcatnCreat) throws Exception {
		VcatnCreat selectVcatnUse = vcatnCreatDAO.selectVcatnUse(vcatnCreat);
		return selectVcatnUse;
	}
	/**
	 * 휴가 사용 수정
	 */
	@Override
	public void updateVcatnUse(VcatnCreat vcatnCreat) throws Exception {
		vcatnCreatDAO.updateVcatnUse(vcatnCreat);
	}
	/**
	 * 휴가 사용 삭제
	 */
	@Override
	public void deleteVcatnUse(VcatnCreat vcatnCreat) throws Exception {
		vcatnCreatDAO.deleteVcatnUse(vcatnCreat);
	}
	/**
	 * 휴가 승인 목록 조회
	 * 
	 * @param vcatnCreatVO
	 * @return
	 * @throws Exception
	 */
	@Override
	public List<VcatnCreatVO> selectVcatnConfmList(VcatnCreatVO vcatnCreatVO) throws Exception {
		return vcatnCreatDAO.selectVcatnConfmList(vcatnCreatVO);
	}
	/**
	 * 등록 휴가 승인/반려
	 * 
	 * @param vcatnCreatVO
	 * @return
	 * @throws Exception
	 */
	@Override
	public void updateVcatnConfm(VcatnCreat vcatnCreat) throws Exception {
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
			indvdlSchdulManageVO.setSchdulNm("[휴가] "+vcatnCreat.getUserNm() + " " + vcatnCreat.getCodeNm());                           // 제목
			indvdlSchdulManageVO.setSchdulCn(vcatnCreat.getVcatnDc());         // 내용
			indvdlSchdulManageVO.setSchdulPlace("");                           // 장소
			indvdlSchdulManageVO.setSchdulIpcrCode("C");                        // 중요도(하)
			indvdlSchdulManageVO.setFrstRegisterId(vcatnCreat.getEsntlId());            // 등록자
			indvdlSchdulManageVO.setLastUpdusrId(vcatnCreat.getEsntlId());            // 수정자
			indvdlSchdulManageDao.insertIndvdlSchdulManage(indvdlSchdulManageVO);
		}
		vcatnCreatDAO.updateVcatnConfm(vcatnCreat);
	}
	/**
	 * 휴가 사용 목록 총 갯수
	 * 
	 * @param vcatnCreatVO
	 * @return
	 * @throws Exception
	 */
	@Override
	public int selectVcatnUseTotCnt(VcatnCreatVO vcatnCreatVO) throws Exception {
		return vcatnCreatDAO.selectVcatnUseTotCnt(vcatnCreatVO);
	}
	/**
	 * 휴가 승인 목록 총 갯수
	 * 
	 * @param vcatnCreatVO
	 * @return
	 * @throws Exception
	 */
	@Override
	public int selectVcatnConfmTotCnt(VcatnCreatVO vcatnCreatVO) throws Exception {
		return vcatnCreatDAO.selectVcatnConfmTotCnt(vcatnCreatVO);
	}
	
	/**
	 * 휴가 취소가 가능한 휴가 승인 목록을 가져온다.
	 * @param vcatnCreatVO
	 * @return
	 */
	@Override
	public List<VcatnCreatVO> selectVcatnCancelList(VcatnCreatVO vcatnCreatVO) throws Exception {
		return vcatnCreatDAO.selectVcatnCancelList(vcatnCreatVO);
	}
	
	/**
	 * 휴가 취소 등록
	 * @param vcatnCancel
	 */
	@Override
	public void insertVcatnCancel(VcatnCancel vcatnCancel) throws Exception {
		vcatnCreatDAO.insertVcatnCancel(vcatnCancel);
	}
	
	/**
	 * 휴가 취소 정보를 조회한다.
	 * @param vcatnCancel
	 * @return
	 */
	@Override
	public VcatnCancel selectVcatnCancel(VcatnCancel vcatnCancel) throws Exception {
		return vcatnCreatDAO.selectVcatnCancel(vcatnCancel);
	};
	
	/**
	 * 휴가 취소 삭제
	 * @param vcatnCancel
	 */
	@Override
	public void deleteVcatnCancel(VcatnCancel vcatnCancel) throws Exception {
		vcatnCreatDAO.deleteVcatnCancel(vcatnCancel);
	};
}
