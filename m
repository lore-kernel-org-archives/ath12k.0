Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3525606A32D
	for <ath12k@archiver.kernel.org>; Mon, 30 Nov 2026 23:50:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1RK5DCFG;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ny6cygDS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=K74pVH+M
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=rxlkFN6MMcuFgdN67Q76FIZsh9Bk0maanPeWSoIHxt0=; b=1RK5DCFGV8Tci+
	J/7b6uv3sOjFVs4oU3j2Mp/nMlXgBp8/fU4lWVEHJGTDDbum6RMGQ/MNQ8ZPR4Fl9zU92BtTY/+3r
	ptAeyJ6Y51XrZjrN/VS8y/x0n7wkg4ayTCrJxi+pagGcxiXodc+A4HVM4368bYbroXTOhnkyCUzqh
	tmBsYBC1GhVfwo6vgZXlwDVCyZrCOpMpyYLQ28XOm8mSPudp7WyNy/NGyaN4tbGVue8+qKmd86bHF
	THEZK5KulTPuFfCDyzcdlMWr2v6qZR4ZEhnaFWLw3APBeRa2Fi5Is4q7on5OOjwBmjkJFwC1YeqOF
	9lDg4Y90EAGSo4G589bg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYB92-000000065I8-1QcM;
	Mon, 30 Nov 2026 23:50:52 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYB8l-000000065Gj-2xbM
	for ath12k@lists.infradead.org;
	Mon, 30 Nov 2026 23:50:37 +0000
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUKqLFs3382000
	for <ath12k@lists.infradead.org>; Mon, 30 Nov 2026 23:50:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	rxlkFN6MMcuFgdN67Q76FIZsh9Bk0maanPeWSoIHxt0=; b=Ny6cygDSlBmh23el
	Of5icLSA6d40l9jTBHap0onwiYk9xVRiwMc+TewdSgkAv6w6+moVYf7bgJA1kVEo
	Hz3k6AhT8GhTwzxO2oRyANRy+EcqoZjfCGUIuPXN/dYLU9WltbQ+lNUSL5D4J27E
	kCP3rujjDslmxcw//ChbxfSLXD1j6BvEsfKUIPyrZdTHV+tuJF2c23rmx/GR0bOs
	oABuQRsimcSVTPpuboISlKGHRRVDQPQb52LgBOWo6ZsiRkuKKsBEhkQO+Q2LvGiv
	t8IqgLOv5vGD9MB35diGWaQS6D6r7dWKjgMmlY6ppferxZAmQIwo4yJP8FQ0TpGj
	zpXI2A==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9793k58w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Mon, 30 Nov 2026 23:50:34 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-386a65fca25so10635986eec.0
        for <ath12k@lists.infradead.org>; Mon, 30 Nov 2026 15:50:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796082633; x=1796687433; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rxlkFN6MMcuFgdN67Q76FIZsh9Bk0maanPeWSoIHxt0=;
        b=K74pVH+MPYzqO+BSWDLiINa6ZlBlnELUFRoR9kclVSK+JDNPCN9WP+7TpFN/sFxkV3
         GfBtYjfr6e1+XriPjyPXcsXT/RvJ91UxbrGy1rV4wyp5t43fFSTOnXk9ea/uQY4PNYvC
         TIFPoLD5HDE89pUIxxGgZfKf7hl0w14wBsSOMBTqyt7tZLMuHiIbGHVuyHbg9hKmKlQ6
         owIjsd8v0tF+MfUWP4vCzAcKHxV3iIVP9X4eMG3EiRIlAzWOgcz62bsYLhx/871g1CwX
         Fw/SWeg27nb/zXw4jynd7ibM7q1/pkTlBlNH6SwvP1bFf8WT6BB4nr3jXfYPFR4nz6sz
         pRHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796082633; x=1796687433;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rxlkFN6MMcuFgdN67Q76FIZsh9Bk0maanPeWSoIHxt0=;
        b=EfvWSlKoTi+Qt1rGE+MUXWQ5dPFBqyJ/5TvQRPx8a2ybwvauxLL/LovOTtJz+S1y5a
         WJMk8ly+MmtE17g+/xLYFQXz7NdLX1ae67rm/t/Xbxa01YCCTti7qfE+wgFb8LF+yKjr
         WFsMKZcHGVTsifRyFTRRMeq35UOGYaL7P68qXvoZjZYs+avSfwxuJxxkdVT05rXBhaDM
         naxtdt/UVNST0B40tsACdWfH/DaJ2HWzCnb+gqN8y/7lEVL6smvVBMujPmQCCoiRR/gw
         cbV9hcP4kONlVevl12N1xYUPJ6y+yggqvBWeMRH0uL0y9cLxydoy9brdim76TLJd4WN8
         WVIw==
X-Gm-Message-State: APuU4Z+odubwIIvqXsvWDmcfXWXygBEjx2Tce7qA4MZmxKl7LGVC8RE2
	X+IDmgXTEMElT+kX6E61/B3c9T4QTcsC4ZGHEM0GKW1LBvg8d27ypsiww7ynKG6TsF2N8EuKmCB
	2M0RCDNQpNRYHuxD/RVTLtq0c3A185QxsL7O5Ra+vovaWOtcDl5Advomad1Ykncfr
X-Gm-Gg: AZFdTZfrDQiAgCU0kQxMFF7EWiSyViNKHAHHR9B4iR7yQ09vUGrsciJMLizvoLloevp
	/qD/NLL1qWdnY8VuNrZgwzq3dKKlX5cbH7/T1ohghVZkUNBd4kldT4pYcWYsNi3QrGmFtnizt/r
	EysQz6/zuKTd7QJMobcZs+9E3D3rQTpES2MygBXH1wA/Sz6A5riTyhz+haV6Vz516ffEy+fDpT7
	X9pkmG/r5lO9qKGi3xZktT1h5UHiOoV7ZX/M4RfVb1LwF4NDQLanFsiYRFMsX3Pk3qqbh5qLL/K
	oloPHcivvIDEYSt6VRZFa5UAVBWsl14EqXlp7B/AY3Yr1YNj4c/gWsiY2F7pwdSkEzJI8wxSjTT
	Hd9TJrGeYO7isr+G/U4E6UU3WfKj/p0ZziEkTSldWSXDbDYConngBITa28hJqkZi03DY7g7yOHN
	tS63fu5nzHosMMCrWAhXz0AmVGx6Ht
X-Received: by 2002:a05:693c:37c8:b0:386:a0d1:1b41 with SMTP id 5a478bee46e88-386a0d136aemr39881838eec.34.1796082633179;
        Mon, 30 Nov 2026 15:50:33 -0800 (PST)
X-Received: by 2002:a05:693c:37c8:b0:386:a0d1:1b41 with SMTP id 5a478bee46e88-386a0d136aemr39881790eec.34.1796082632379;
        Mon, 30 Nov 2026 15:50:32 -0800 (PST)
Received: from hu-jjohnson-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd40c5sm126103707eec.10.2026.11.30.15.50.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 15:50:31 -0800 (PST)
From: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
To: ath12k@lists.infradead.org, Aishwarya R <aishwarya.r@oss.qualcomm.com>
Cc: linux-wireless@vger.kernel.org,
        Harsh Kumar Bijlani <harsh.bijlani@oss.qualcomm.com>,
        Baochen Qiang <baochen.qiang@oss.qualcomm.com>
In-Reply-To: <20261120070900.541279-1-aishwarya.r@oss.qualcomm.com>
References: <20261120070900.541279-1-aishwarya.r@oss.qualcomm.com>
Subject: Re: [PATCH ath-next v2] wifi: ath12k: add hash table for peer
 lookup in struct ath12k_dp_hw
Message-Id: <179608263168.2196749.14830238625524493261.b4-ty@b4>
Date: Mon, 30 Nov 2026 15:50:31 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA5NSBTYWx0ZWRfX/DKzsvdlI1da
 JjTvuli+T6iz+Y1kDfnPwFABLJBb9y5Ey0eb4G5VV9AcFGMwU6crpjh0daYbq5NkOa/Sgc7bvCG
 QDYE2lU6e2wx/scpbbvUJBr+Mr+1Ck8=
X-Proofpoint-ORIG-GUID: jc8aPZF2uL7aCw2Gtc6UE4T5E1OqvcmY
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA5NSBTYWx0ZWRfX8X8p1WDCKoXD
 dE71U2sCl3X62VWAIy7xzP/5P/9z4WV5wZi9Z4iGP7z+8qbGsyiI3APUcpwE0fV4NUrlcVpZgww
 J+z2lu17X4bea98jlqAY451nMIRxriSOVLuaJfzY4whc3f7X4iT4Y0XpLQuCq3Orp0SkbuFVdUI
 mkodml/tvOr8HGswGqx06iBESQaY6SSt8ZcozZiedcGGpI4UVhQmJddiR2X4m8te3/AANadadXo
 Av66Aqw0BvOmmYKscgDfJgYfkfsr/4qY4aeV212XvBT6oLfO5hOgpesmrs2AYSRluJYlNj7MEui
 7YGPTjqr6TPL1Tk3+ulIt1wyGYgwVgpt6Rrz3k9IIqbGujIfJh65kV4APAQqMmVdP5NNg1g9W0P
 OzJJV2l74c+uGaM4pvuP75yjEs3ERcfmnwejWNOtlYJusVvtVzeBAm+vit4FnxUpXBEE/7qfi7+
 BGrYfzc4lraixjgdeaQ==
X-Proofpoint-GUID: jc8aPZF2uL7aCw2Gtc6UE4T5E1OqvcmY
X-Authority-Analysis: v=2.4 cv=GP2dgeNK c=1 sm=1 tr=0 ts=6b0e0bca cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=WuaVKCQfOclfYeBRphQA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 priorityscore=1501 malwarescore=0 impostorscore=0
 bulkscore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300095
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_155035_883913_F829245E 
X-CRM114-Status: UNSURE (   8.96  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Fri, 20 Nov 2026 12:39:00 +0530, Aishwarya R wrote:
> Peer lookup by MAC address in struct ath12k_dp_hw is currently performed by
> walking the dp_peers_list, resulting in O(n) lookup complexity. As the
> driver supports up to 1536 clients, frequent lookups on critical paths
> such as TX/RX processing, peer management, control operations and
> debug/statistics handling can incur noticeable overhead in dense
> deployment scenarios.
> 
> [...]

Applied, thanks!

[1/1] wifi: ath12k: add hash table for peer lookup in struct ath12k_dp_hw
      commit: 1e4dbc707c4f0f727509f1428bae31b5a370dd7d

Best regards,
-- 
Jeff Johnson <jeff.johnson@oss.qualcomm.com>


