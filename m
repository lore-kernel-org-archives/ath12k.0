Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B38F8606A31D
	for <ath12k@archiver.kernel.org>; Tue,  8 Dec 2026 21:43:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Kz0X3spD;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NFzwXK7t;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=McLt/pC7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=YoZJovOzroiQoGHkYTQ+ODtixhP149qHI2Hii81nbmI=; b=Kz0X3spDXL0WCj
	eLZi+/pZRGVHnrP6f2BVqwSErpDQBRZetGE5WVW0pvTEs+Xtb3JMeP+yQP0c6nO/Q5sBqa05+Yjka
	IA5n7MxnW9ZKLqmRyI4+7rJm/PCk1GerDS9gdNQ/ASOUBW2ls7FEJ9p33ekzoNFKM46mqijY/E9NT
	2T2i0NX3mHpaTxgw4qFddWR3wduEmt7ftiwxcS+jk+hy3gKzoA33hQroaedyuGKxFNMgWo+fatDG7
	KknTPGIzBKfloPWMn6x+cGplSlquABTJh6vPwi525Q7QJXP1RIf9ctIYn/LEyo64CyipiiIUeBzOE
	0ytA0sXdmOoIY2CoVn7A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb2yQ-0000000AS0f-0gMc;
	Tue, 08 Dec 2026 21:43:46 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb2yL-0000000AS0K-3FEt
	for ath12k@lists.infradead.org;
	Tue, 08 Dec 2026 21:43:43 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8Kk2Du3769867
	for <ath12k@lists.infradead.org>; Tue, 8 Dec 2026 21:43:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	YoZJovOzroiQoGHkYTQ+ODtixhP149qHI2Hii81nbmI=; b=NFzwXK7tS1DeUd/Q
	9rq67TXIxym46m155w2auMuzgmLgA5i2wsuMfnc7Tqorv8T66gfyV8NX8E3ox2Wb
	TX3NtTBylXtfRASHLqGqjm9lNB6R0Ca4OgvDahb8gmj68gXXF35yAszBHDpFYZkj
	XVd5hPTRwH71zoq+B8OQWb8HOe3wUwVHwdXR7PtqO7EMU+bcEn8SNCqrQ6KIDVx0
	mkNBPAcwbykraW+SyHVQ48y0ad5DHsVtatJge0ErbQuxcVWq7mfv6bVty0E8TVvD
	wTWsnhOrSyZgRXN7LtiGVHtnoRvBtKNGL2mJgxXjap7dGxEj6NfBNTvdsPy1gdl7
	9Gmxkg==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeres8bhq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Tue, 08 Dec 2026 21:43:41 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-341eff9e381so270388eec.1
        for <ath12k@lists.infradead.org>; Tue, 08 Dec 2026 13:43:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796766221; x=1797371021; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YoZJovOzroiQoGHkYTQ+ODtixhP149qHI2Hii81nbmI=;
        b=McLt/pC7oV5HfX0gohXgtBiQcI5Q+noOLHqVudHMJghHPk103rCBA9jqFVhmsowI7F
         lSnqETkJdKoKfBodfymIlMo77pM5+q965zByl86Q2WjZc8fwm753pfjcZ7yJ6WyQdcTW
         h3CE1KLEHEgEF1w2uWKdYXzSVmfHQBnLxDxYS77WiFusnZvjN8I06vcLuSSmSvb6CHL+
         wznsFrs3we9d27QV1jciUdTx93hnQTqHSN7V2/fNB2KkVZ7OG5n+WqN/CYGMa2cr3+IJ
         fRYRHVA7AfSCY3NihXOZSf6EVDjKayWI9O0F8svqTSoXv+vkuq8Lvv5NqXYI0ywN/pFo
         iy2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796766221; x=1797371021;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YoZJovOzroiQoGHkYTQ+ODtixhP149qHI2Hii81nbmI=;
        b=mx+JlrhmBLVUqXumP2iEEFkvU488OmusfrAHjzqlR/1s5J5RN+FzvCJlsla9H8fiNy
         j6JK/DpiFX3ZYq1DO5uri5RZ4y7CnhYD9mK/KWbOAd2EzTxNstY0mjdfl0sPH9Qj2DNi
         vl+rvVu9aQEhOlUBhsR5bvk4gNgB6ziXXdLakvJBph+E727gmprkkbG7Frbero+lpohD
         Ka0ilPaKHTmcpYoftK8SERlyspm7mqUxyHXAiHiClsOm20m9Hez5WtXlkUBn3fUnWCxX
         onCpviz7NAkBb4Aiv+cVdMl136uuJtO7zAyOqD9GOdCGPIRvrh1h5YPci6NFc7lhHc84
         EohA==
X-Gm-Message-State: AB4q+uHvB2LMSh4S6FxHeJYQmSxEPjU4W5uvllTjceunz9ATk9T0L7YR
	a/BHmuvUjQ1FDRc11Aibn+NqjQRAcGx2N44af3MGDdVeCGyaqV/kVPbmn8StLujwxXWWWh/yVfh
	aX+ASM6rlOtr9yklvcHo5HYISHo5PFOQsoVVG918qYk82f4wdc6vF4UjI+kZeCLHk
X-Gm-Gg: AZFdTZfGd88GJx/5slbJBLveQH012F0cbCfZe+1cN6MpL8UgW37+TV4B39B4crAUnt/
	y9dkpCL0xONOXNNegC3FUnyv8Nz/PyX8ZZUGKj/9yl/lNYU5RVGuYR6qny7yYwx/gU/jbbvgWYi
	5Ql7uG2mnz86Y8d/Ocxu4fZeYyEkIBSIdpPV+WgDJUEbRx5LlmPbEn7+s9JrTgsovGvU/eQdGpH
	ydczsHake/VXoWZNKjjCS/CHbRIBf/kBdI5UgDxgegbsmP4vSoXj3ystuLkQo9BAT0ybRDFAI7s
	+Eklw4rR5ajafXoNIm34GDyow22KAUNlyyTWOBq/Zl++N+msH+/vvz/B3qrFN0S8Wfx/ueC4zSz
	J8DJIKWGwfa+38kqoWPliIPyB83en87dLYsFCp9Ap3+4zWnMbuUJqIjVLlUw6n3NbnN0mxLYVcg
	cfuDEkjr4UMaX90WM8eLdg9GrEusQ=
X-Received: by 2002:a05:7300:7f26:b0:381:d92e:ecab with SMTP id 5a478bee46e88-389bc32a39fmr639465eec.11.1796766220372;
        Tue, 08 Dec 2026 13:43:40 -0800 (PST)
X-Received: by 2002:a05:7300:7f26:b0:381:d92e:ecab with SMTP id 5a478bee46e88-389bc32a39fmr639444eec.11.1796766219613;
        Tue, 08 Dec 2026 13:43:39 -0800 (PST)
Received: from hu-jjohnson-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef9b84bsm621688eec.19.2026.12.08.13.43.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 13:43:39 -0800 (PST)
From: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
To: ath12k@lists.infradead.org,
        Sriram R <sriram.ramachandran@oss.qualcomm.com>
Cc: linux-wireless@vger.kernel.org
In-Reply-To: <20261203043705.2936613-1-sriram.ramachandran@oss.qualcomm.com>
References: <20261203043705.2936613-1-sriram.ramachandran@oss.qualcomm.com>
Subject: Re: [PATCH ath-next 00/10] wifi: ath12k: Prepare ath12k driver for
 Wi-Fi 8 Control path Changes
Message-Id: <179676621881.749989.6780852072470587948.b4-ty@b4>
Date: Tue, 08 Dec 2026 13:43:38 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA3OSBTYWx0ZWRfX5QOek4ct8iAL
 jiB+DoSqMKf4uJMY006LCxV7CSJrVuO8V50M5VA0Xmg7tupAwvh9anDEwjYoR6W4pHbmlAnv8Ir
 ++4sQWgAKuPgFZ7MPL64bt69BXQ+wwE=
X-Proofpoint-ORIG-GUID: RGx4LOXrguTI7mTZEBL4QhWTrnvYuDpI
X-Authority-Analysis: v=2.4 cv=brvZl0ai c=1 sm=1 tr=0 ts=6b187a0d cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=8ALOglzgGjfX4VkgXEUA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA3OSBTYWx0ZWRfX0+HL1y+xfEI4
 gY9T+g0WAo9ctNldr8qeigNeaewd3xstk9bWR5zlAbRmNAXJR0OeTan8zFj1LjVV8cFk6fZv4JW
 murRyhKWvUFZh52/4pOlHNGOz/AZUqVDGXloO5lC2m4g7IFoqr76JKWTY/9odWMp0YuuDIxNgiR
 lGNhZ1sSAZDjJtlwp8BVR/FeZkxWvG8pmZiQvwLmNc7JTlzLlOYdb+y7HrBjrVOJEnDoO6vspYn
 AYA7YSKP1i7a0qkSEQRs5hCwFtJl+U+8DvVsXH66FUuKyJ9Erth//XODVDutIrhhvJxIAIEbyIL
 1Agpc7v8Y70HIYqRTqbsgaUh/dimB3aiVcUcf3v2ELUpjodrgchu/XFRUO0t6Qtg8MpBXRjlcsR
 Ft9gWs+tzXBAOMP8TiE7N7AlwkamLQHmt46489Yuo7NuT4tY640QQGMLvRI6abisxE76+Me7GBn
 79OuK1XG3shacQMP5vg==
X-Proofpoint-GUID: RGx4LOXrguTI7mTZEBL4QhWTrnvYuDpI
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 phishscore=0 priorityscore=1501
 lowpriorityscore=0 bulkscore=0 impostorscore=0 adultscore=0 spamscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080079
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_134342_916029_C40AAD6E 
X-CRM114-Status: GOOD (  10.00  )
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
X-Spam-Status: No, score=-9.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Thu, 03 Dec 2026 10:06:55 +0530, Sriram R wrote:
> This series introduces the Wi-Fi 8 (QCN9575) control path peer management
> and association support in the ath12k driver. Wi-Fi 8 firmware introduces
> several architectural changes compared to Wi-Fi 7 that require corresponding
> driver updates:
> 
>  - Peer lifecycle management is now architecture-specific: Wi-Fi 8 requires
>    its own peer create/delete path while Wi-Fi 7 continues to use the
>    existing common path. Peer operations are routed through arch callbacks
>    so each generation can provide its own implementation without modifying
>    the shared path.
> 
> [...]

Applied, thanks!

[01/10] wifi: ath12k: Refactor peer handling for Wi-Fi 8
        commit: 851367049c8999d427b9a3e19c15d462470e90ff
[02/10] wifi: ath12k: update peer index translation and ML peer ID allocation
        commit: 08ac8cc31e81a619baf2af0865022c01ad69362f
[03/10] wifi: ath12k: Add peer create confirmation event support
        commit: a3d8387ee3d8121ad36151812876f269b6e1000a
[04/10] wifi: ath12k: Introduce ml_ready flag for ML peer ID registration tracking
        commit: 8b80ebff7c1f93e4347f2c2990c429f7193ba563
[05/10] wifi: ath12k: Prepare WMI to pass peer id and STA id for Wi-Fi 8
        commit: da4c38079b9ab0456d8e4d8aff9f56d045324829
[06/10] wifi: ath12k: Add CUMAC device configuration command support
        commit: d38f1af852dc3a6d1be18e94c81b0b6ba5d1c57d
[07/10] wifi: ath12k: Refactor NSS handling to support firmware-advertised capabilities
        commit: e6bed4f7c5062d722a61e444ce213fbccf1534c1
[08/10] wifi: ath12k: Authorize AP self peer and use correct peer auth mode
        commit: 8f27da143f120b11e193e9a1cb26651f33d15ea1
[09/10] wifi: ath12k: Add WMI peer assoc queue parameter support for Wi-Fi 8
        commit: 40a7ff2846a8b0fd835f98537428633503bc9358
[10/10] wifi: ath12k: Add dp peer assoc arch ops and mac integration
        commit: 3a63af4482e09a10b0084e6b0d974f3767247e61

Best regards,
-- 
Jeff Johnson <jeff.johnson@oss.qualcomm.com>


