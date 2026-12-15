Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C8B7606A321
	for <ath12k@archiver.kernel.org>; Tue, 15 Dec 2026 19:45:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=a3QkWh2B;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jf0lJGoI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J/M0jPs5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=P3rRIdBEzdfL4bK5TAGHail0hoXPaQY4ZAgi4rsZtZo=; b=a3QkWh2B3hhADk
	EiAx0LEbsMFMbxwfAAU5eg17xDWij/+wLizeMBgFUYS1IjMhgpGjW5FesuxDe7Y01DQiJN6RoLOUi
	EdnqQdiJ49szy1eDBl0XHsTD0DykJ5q9vj3eVYCpqtbfEbZXpEP5U78ESCy0fKKo85Po4p1Fqhlge
	vCRZixQHUaJtWBsnLn/M0hoI5pGGeTxvdimZjO6ZmV4YqAjfR0LQFsP5u+ldaiXx6aC3mu3tzcXS+
	oIswgjUwaY1URUwKI0Pz79MzV9v51cfxJAUw+W3OQQqv4unE1CEG8CiM/UdNoulC1YPunbhMz2hKK
	xHOZM/E756B9NzFVyvYw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdYSb-0000000BVHy-21fu;
	Tue, 15 Dec 2026 19:45:17 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdYSY-0000000BVGO-44CI
	for ath12k@lists.infradead.org;
	Tue, 15 Dec 2026 19:45:16 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFJMAsX158501
	for <ath12k@lists.infradead.org>; Tue, 15 Dec 2026 19:45:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	P3rRIdBEzdfL4bK5TAGHail0hoXPaQY4ZAgi4rsZtZo=; b=jf0lJGoIkLPyBRFc
	NWPwHe5Y5ByqhGv7jxposHUOAlzrpmz9tPcX09rqNFruyhO6ZWsgjYp/3HwT1KDn
	ChbZvFwPlpZetmEgm99VvJE2brS6KNG3gpLYy0LSUcf33N22jBs3z0CbQSFvdwmA
	ZhxT2uaC+Bd5J4RCpQA9oMeUNu5vFnA43PxCrv27BYhMSRG21qrvPs47rY2mX0+1
	+PeFmJ5aw5Ca2UOsj4A69+V/VscYdsS3svRyhl7HnthBCD/kljwkzwkE6QwA6XQz
	aBKkWI+7bWIA6qvTQr1bvPLlVGXC7q88Z1Wx/sVhQ9hwXrOd1yOBAMhaabB/T3TV
	SGGpNg==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbn502uk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Tue, 15 Dec 2026 19:45:13 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386c3309469so1639195eec.0
        for <ath12k@lists.infradead.org>; Tue, 15 Dec 2026 11:45:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797363913; x=1797968713; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=P3rRIdBEzdfL4bK5TAGHail0hoXPaQY4ZAgi4rsZtZo=;
        b=J/M0jPs5h+EJp+umVG5EeOaUIh3H5UxbOwFWnWd9MU340EtrqKyWCWP6EhiPmJMH7O
         LpmSq+6lxIHFAVHOWCpcVSuMZe8Mpln90O2faecJMdbE5dmLJRNi2IF5ixQFotsPssIU
         vJ3Hk5x8d1jBi/d+dhNT9jyK4r27YDOooz3qkKSKjn0ocFyYrjrO8VD/XpCXt6xAUYDT
         Z8bMej9yoN3/mqm5aecHpFjLmFW+vZxBUVVd2epDrhMbMkdU9OYvX5b4Cal7YWLzr4Jg
         L4Ju52L0Y2FsWwUUyOAltmIoa/q0hvaaPXBxfDwBL4iiM99C+YrcUjF+jfSeIFoeoyV0
         BiwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797363913; x=1797968713;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P3rRIdBEzdfL4bK5TAGHail0hoXPaQY4ZAgi4rsZtZo=;
        b=oNT1QOUE6wcJT4vdK63zrOY7yMnoj60KxDfaAOpLu++lEU6QowaWRddKsEUjiylu1W
         qvSi0NcH/YHEuUHjRKxiGXkVog9UB//I5lJGhIjESME4sBLuZV3QdMcBN5Zp3Ue/Ecr4
         IZ+YrHB+moTwIlJnAaRSAf/jNJWTZd8lBuHHcB/CacdvUsj71fIyQ4BS/TPFon83dz3W
         YQE4EMV9+MCdImDYd5MyWJW6HsbsNNWOHvKmPeAFpWB/PddePj75mv4DNKKNZQVpKacw
         8R57O2DxhS8SWtd4E+818Rr/Mm3KBYpOSIzr5jXV+BTB5UIQQaNckcFXmatZue5uD/eA
         +uSQ==
X-Gm-Message-State: AB4q+uEixC650G2WH/F79A4zAvoNFyirDQ+dC2zOMVWS7eE5l37HXdJ/
	QWL0A9c2e5wTvTFZi1GgT8ICy1nOQL52xpQXbaj3/8aeqqP6a9xBJgs3gIuu5McjB8ZKHCpgc8O
	51Aq7nK+A4MrJh6T369FKM2LhU9FO7pR38DJJfjL0ehbA3xc2YCR7EG+2GLSIGuXz
X-Gm-Gg: AZFdTZfjvgCND9HfX+7yLYmf1wSw13WpIZDAYfGpzmja6Iw1xs8VofqNu1qk8K4b3CR
	2uOQ5LBa1d+IawTAFMtHsfnC0Fta9Co06Kwt466Jp+O8qJUthRwDPLp6DrajeSY0qyauAXluoTY
	OsFnKOjheXlf9HBabd0tevkcRn8dqRipYpJ/ijht3ePwyrEPPqQlytORyG8KgERHxbWtQ6oJoQJ
	JBQOn92Puq53lF5t9dVgdRyfMMxyaSKKkxwpqEKe+De69rbuRBSG/g4y62NmpgeMZcICWkUWif5
	MZWZsP6fcjktvLuzzIoGMsavG4lq0mrg9gP6Waco24pTYSLGbOCNPcCiOrAwen4mvROtxcnlKBT
	e6UsWuPJTDGppfigsmPZncZSwq7eDzZERwacDjzDYRK6gB6KOGZNZUi1xTBlH6OP2KI8cQNv9dc
	GEF8kn+Yj6NxevK3UqT9uMkI9dKjfx5SF5pkYmBxU=
X-Received: by 2002:a05:7301:1f06:b0:381:a3bb:f945 with SMTP id 5a478bee46e88-38a543d5c6fmr490227eec.22.1797363912768;
        Tue, 15 Dec 2026 11:45:12 -0800 (PST)
X-Received: by 2002:a05:7301:1f06:b0:381:a3bb:f945 with SMTP id 5a478bee46e88-38a543d5c6fmr490173eec.22.1797363912084;
        Tue, 15 Dec 2026 11:45:12 -0800 (PST)
Received: from [192.168.1.20] (39.sub-97-215-59.myvzw.com. [97.215.59.39])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419c9fa2sm7236005eec.9.2026.12.15.11.45.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 11:45:11 -0800 (PST)
Message-ID: <9f5e052b-363d-473a-9263-cabcdddcd659@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 11:45:09 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/4] wifi: ath12k: clamp HE and EHT PPE threshold numss_m1
 from firmware
To: Juntao Hu <hujt25@mail2.sysu.edu.cn>, Jeff Johnson <jjohnson@kernel.org>
Cc: ath12k@lists.infradead.org, linux-wireless@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261215155950.95803-1-hujt25@mail2.sysu.edu.cn>
 <20261215155950.95803-2-hujt25@mail2.sysu.edu.cn>
From: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261215155950.95803-2-hujt25@mail2.sysu.edu.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: Ve_UEqiyVwH0jNllsyFywM4PeNaVWBIY
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3OCBTYWx0ZWRfX9cndA+Zu9h/A
 C0quMhUiL0yq2ItwQFCPOMmJqSh+cauQmqMmycl7kx/28CZu4pF4EZmMmgaWjVIYuLWxY6o4dVO
 HMqlDkmynQhMRVSRaGc6GpoDMSGbpyA=
X-Authority-Analysis: v=2.4 cv=YJsKWhGx c=1 sm=1 tr=0 ts=6b2198c9 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=7UwXyAtrHAWG9Tdc5CO1EQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=BqvoM7BlXwY68YTemhsA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3OCBTYWx0ZWRfX+4isiiCc9ZRY
 XVk1qP+DVJLAd0491wU1QkA5E624mdl5WKlBGKpI0unS+cxfjkXtcNkj1eXEJL9hsDWeHdqTB5s
 zK1vjA70eXCFPud8n6NPiaFCkKo2C2y4R6roDlCU3hQ0birIZJnn+vOGnhQ/WTb4hzrzxxRA/OJ
 cUykyr5NCV3RqXb2YYnyYPGFH2Y7hEq6nf/tXFSJZlslaynwY+kT1w+hJByyG6Tb3TwdagVMRcB
 oWW5jFg1fSyQhVPh26HfMC/iKMUJx4pz+ThpEEcFaWDXtKL/r/Yay2KE9eMbBZwnaYCj9iGoa3B
 uQr4ICSEDk5Rs7kZY+HILGkLx/q7VXGjdCISZvjeVFS4iReD2z8wU8WVH62QHRRF9cX+mwlrNgV
 6eAgT/B7uZWZnf9d0pKOuytk67rW9UJLg7lwfIHPkXU/8LfFJ1PeOOpjawawlsCmdM/TxQKDw9z
 uM/mzV9R9QCLLqXo2Jg==
X-Proofpoint-ORIG-GUID: Ve_UEqiyVwH0jNllsyFywM4PeNaVWBIY
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 suspectscore=0 malwarescore=0
 phishscore=0 bulkscore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150078
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_114515_033033_7D9712EE 
X-CRM114-Status: GOOD (  12.02  )
X-Spam-Score: -2.8 (--)
X-BeenThere: ath12k@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <ath12k.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/ath12k/>
List-Post: <mailto:ath12k@lists.infradead.org>
List-Help: <mailto:ath12k-request@lists.infradead.org?subject=help>
List-Subscribe: <https://lists.infradead.org/mailman/listinfo/ath12k>,
 <mailto:ath12k-request@lists.infradead.org?subject=subscribe>
Sender: "ath12k" <ath12k-bounces@lists.infradead.org>
X-Spam-Status: No, score=-9.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/15/2026 7:59 AM, Juntao Hu wrote:
> In ath12k_wmi_eht_caps_parse() and ath12k_wmi_mac_phy_caps_parse(),
> the firmware-supplied numss_m1 field is copied directly into
> cap_band->eht_ppet.numss_m1 and cap_band->he_ppet.numss_m1 without
> bounds checking.
> 
> Later during MAC band setup, ath12k_mac_copy_eht_ppe_thresh() and
> ath12k_gen_ppe_thresh() iterate from nss = 0 through fw_ppet->numss_m1,
> indexing fw_ppet->ppet16_ppet8_ru3_ru0[nss] (size WMI_MAX_NUM_SS, 8)
> and writing into cap->eht_ppe_thres[bit / 8] (32 bytes) or
> he_ppet[bit / 8] (25 bytes). A malformed or malicious firmware message
> with numss_m1 >= WMI_MAX_NUM_SS triggers both out-of-bounds slab reads
> on ppet16_ppet8_ru3_ru0[] and out-of-bounds writes past the PPE
> threshold arrays.
> 
> Clamp both he_ppet.numss_m1 and eht_ppet.numss_m1 to WMI_MAX_NUM_SS - 1
> when parsing WMI capabilities from firmware.
> 
> Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
> Cc: stable@vger.kernel.org

neither of these tags are appropriate.
we trust signed firmware.
any host change to harden the interface with trusted firmware is just a
cleanup, not a stability issue.

dropping all your changes in this series
Resubmit as a standard cleanup if you wish

/jeff

