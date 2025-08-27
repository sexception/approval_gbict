package egovframework.com.sppartners.workout.vo;

public class Workout {

	private static final long serialVersionUID = 1L;

	/**
	 * 외근 정보 id
	 */
	private String workoutId;
	/**
	 * 외근자 직책
	 */
	private String rspofcNm;
	/**
	 * 외근자 정보 id
	 */
	private String workoutUserId;
	/**
	 * 외근 대상자 id
	 */
	private String workoutJoinUsers;
	/**
	 * 업무사용자 id
	 */
	private String esntlId;
	/**
	 * 외근 대상자 id
	 */
	private String userNm;
	/**
	 * 업무사용자 부서 id
	 */
	private String orgnztId;
	/**
	 * 업무사용자 부서명
	 */
	private String orgnztNm;
	/**
	 * 외근 날짜
	 */
	private String workoutDay;
	/**
	 * 외근 시작 시간
	 */
	private String workoutDayBgnde;
	/**
	 * 외근 종료 시간
	 */
	private String workoutDayEndde;
	/**
	 * 외근 장소
	 */
	private String workoutLc;
	/**
	 * 외근 사유
	 */
	private String workoutDc;
	/**
	 * 동승 유무
	 */
	private String workoutCarPoolYn = "";
	/**
	 * 외근 예산명
	 */
	private String workoutBudget;
	/**
	 * 결재상태
	 */
	private String sanctnSttus;
	/**
	 * 결재자ID
	 */
	private String sanctnerId;
	/**
	 * 결재자 이름
	 */
	private String sanctnerNm;

	/** 대결자 */
	private String challengerId;

	/** 대결자 */
	private String challengerNm;

	/**
	 * 결재시점
	 */
	private String sanctnPnttm;
	/**
	 * 최초등록아이디
	 */
	private String frstRegisterId = "";
	/**
	 * 최초등록시점
	 */
	private String frstRegisterPnttm = "";
	/**
	 * 최종수정자ID
	 */
	private String lastUpdusrId = "";
	/**
	 * 최종수정시점
	 */
	private String lastUpdusrPnttm = "";

	/**
	 * 페이지 정보값 
	 */
	private String beforePage = "";
	
	
	public String getBeforePage() {
		return beforePage;
	}

	public void setBeforePage(String beforePage) {
		this.beforePage = beforePage;
	}

	public String getSanctnerNm() {
		return sanctnerNm;
	}

	public void setSanctnerNm(String sanctnerNm) {
		this.sanctnerNm = sanctnerNm;
	}

	public String getOrgnztNm() {
		return orgnztNm;
	}

	public void setOrgnztNm(String orgnztNm) {
		this.orgnztNm = orgnztNm;
	}

	public String getRspofcNm() {
		return rspofcNm;
	}

	public void setRspofcNm(String rspofcNm) {
		this.rspofcNm = rspofcNm;
	}

	public String getWorkoutId() {
		return workoutId;
	}

	public void setWorkoutId(String workoutId) {
		this.workoutId = workoutId;
	}

	public String getWorkoutUserId() {
		return workoutUserId;
	}

	public void setWorkoutUserId(String workoutUserId) {
		this.workoutUserId = workoutUserId;
	}

	public String getWorkoutJoinUsers() {
		return workoutJoinUsers;
	}

	public void setWorkoutJoinUsers(String workoutJoinUsers) {
		this.workoutJoinUsers = workoutJoinUsers;
	}

	public String getEsntlId() {
		return esntlId;
	}

	public void setEsntlId(String esntlId) {
		this.esntlId = esntlId;
	}

	public String getOrgnztId() {
		return orgnztId;
	}

	public void setOrgnztId(String orgnztId) {
		this.orgnztId = orgnztId;
	}

	public String getWorkoutDay() {
		return workoutDay;
	}

	public void setWorkoutDay(String workoutDay) {
		this.workoutDay = workoutDay;
	}

	public String getWorkoutDayBgnde() {
		return workoutDayBgnde;
	}

	public void setWorkoutDayBgnde(String workoutDayBgnde) {
		this.workoutDayBgnde = workoutDayBgnde;
	}

	public String getWorkoutDayEndde() {
		return workoutDayEndde;
	}

	public void setWorkoutDayEndde(String workoutDayEndde) {
		this.workoutDayEndde = workoutDayEndde;
	}

	public String getWorkoutLc() {
		return workoutLc;
	}

	public void setWorkoutLc(String workoutLc) {
		this.workoutLc = workoutLc;
	}

	public String getWorkoutDc() {
		return workoutDc;
	}

	public void setWorkoutDc(String workoutDc) {
		this.workoutDc = workoutDc;
	}

	public String getWorkoutCarPoolYn() {
		return workoutCarPoolYn;
	}

	public void setWorkoutCarPoolYn(String workoutCarPoolYn) {
		this.workoutCarPoolYn = workoutCarPoolYn;
	}

	public String getWorkoutBudget() {
		return workoutBudget;
	}

	public void setWorkoutBudget(String workoutBudget) {
		this.workoutBudget = workoutBudget;
	}

	public String getSanctnSttus() {
		return sanctnSttus;
	}

	public void setSanctnSttus(String sanctnSttus) {
		this.sanctnSttus = sanctnSttus;
	}

	public String getSanctnerId() {
		return sanctnerId;
	}

	public void setSanctnerId(String sanctnerId) {
		this.sanctnerId = sanctnerId;
	}

	public String getSanctnPnttm() {
		return sanctnPnttm;
	}

	public void setSanctnPnttm(String sanctnPnttm) {
		this.sanctnPnttm = sanctnPnttm;
	}

	public String getFrstRegisterId() {
		return frstRegisterId;
	}

	public void setFrstRegisterId(String frstRegisterId) {
		this.frstRegisterId = frstRegisterId;
	}

	public String getFrstRegisterPnttm() {
		return frstRegisterPnttm;
	}

	public void setFrstRegisterPnttm(String frstRegisterPnttm) {
		this.frstRegisterPnttm = frstRegisterPnttm;
	}

	public String getLastUpdusrId() {
		return lastUpdusrId;
	}

	public void setLastUpdusrId(String lastUpdusrId) {
		this.lastUpdusrId = lastUpdusrId;
	}

	public String getLastUpdusrPnttm() {
		return lastUpdusrPnttm;
	}

	public void setLastUpdusrPnttm(String lastUpdusrPnttm) {
		this.lastUpdusrPnttm = lastUpdusrPnttm;
	}

	public String getUserNm() {
		return userNm;
	}

	public void setUserNm(String userNm) {
		this.userNm = userNm;
	}

	public String getChallengerId() {
		return challengerId;
	}

	public void setChallengerId(String challengerId) {
		this.challengerId = challengerId;
	}

	public String getChallengerNm() {
		return challengerNm;
	}

	public void setChallengerNm(String challengerNm) {
		this.challengerNm = challengerNm;
	}

}
