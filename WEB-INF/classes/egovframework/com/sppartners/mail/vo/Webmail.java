package egovframework.com.sppartners.mail.vo;

import java.io.Serializable;

public class Webmail implements Serializable {

	private static final long serialVersionUID = 1L;
	
	private String cmd;
	
	private String user_account;
	
	private String content_type;

	private String save;
	
	private String to;
	
	private String subject;
	
	private String content;
	
	private String self_close;
	
	private String attachment;
	
	private String pass;
	
	private String no_layout;

	public String getCmd() {
		return cmd;
	}

	public void setCmd(String cmd) {
		this.cmd = cmd;
	}

	public String getUser_account() {
		return user_account;
	}

	public void setUser_account(String user_account) {
		this.user_account = user_account;
	}

	public String getContent_type() {
		return content_type;
	}

	public void setContent_type(String content_type) {
		this.content_type = content_type;
	}

	public String getSave() {
		return save;
	}

	public void setSave(String save) {
		this.save = save;
	}

	public String getTo() {
		return to;
	}

	public void setTo(String to) {
		this.to = to;
	}

	public String getSubject() {
		return subject;
	}

	public void setSubject(String subject) {
		this.subject = subject;
	}

	public String getContent() {
		return content;
	}

	public void setContent(String content) {
		this.content = content;
	}

	public String getSelf_close() {
		return self_close;
	}

	public void setSelf_close(String self_close) {
		this.self_close = self_close;
	}

	public String getAttachment() {
		return attachment;
	}

	public void setAttachment(String attachment) {
		this.attachment = attachment;
	}

	public String getPass() {
		return pass;
	}

	public void setPass(String pass) {
		this.pass = pass;
	}

	public String getNo_layout() {
		return no_layout;
	}

	public void setNo_layout(String no_layout) {
		this.no_layout = no_layout;
	}
}
