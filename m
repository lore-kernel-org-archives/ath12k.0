Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37DC360712D5
	for <ath12k@archiver.kernel.org>; Mon, 14 Dec 2026 14:49:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QNW9KptR;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FWWloCux;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P3XlHXTF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=sUCz/LMzJEZh59laI3Ek6xEI7wrBWHkveBfsUZ2oxjI=; b=QNW9KptR2reKVE
	msnFdtNZo3xHs/B5TZ5VUwRF2fyXxuq948x62j8r08s5rZivtiJCBFNJfohdF+aMPKYxKVHH+Az40
	ksNYLtI6JsqImvJC+BiX5msPfY4wiikLpXnxblzw7EHjd/nn99IS7qIv369iAu/VH8Y9yk0npZgGs
	pX5+1DPEuNII37/79R72bobJCtpa6vsEPC4UfpZYDT+RvPXVeCX8L+rfTAdwO2zbzgskQIjmEo+YU
	mhVBdqSZvcz/+VthQIVTgdYZnkix/eZVE1m66OJd0kLgubvfV7tKxNMO8ZcNXfY/gn7T0d1PtKB/j
	3FnQKV30X+5h2YLH6XvQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7Mp-00000007szE-3Bhr;
	Mon, 14 Dec 2026 14:49:31 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7Ml-00000007swx-224U
	for ath12k@lists.infradead.org;
	Mon, 14 Dec 2026 14:49:30 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDjq9c1411772
	for <ath12k@lists.infradead.org>; Mon, 14 Dec 2026 14:49:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	sUCz/LMzJEZh59laI3Ek6xEI7wrBWHkveBfsUZ2oxjI=; b=FWWloCuxCWAw6+wx
	nNku2kbbfbcoA2pFLY5xZKv+VK6Pzjc0oBCzPs9fY8vDaKOx54OwpDOghYg16O4W
	IW1nY1lktgEibM7sNt+UIy90aS2lGYp5H8XzD4hxbU+2do4CrFuUzf9CoNuYD4jW
	XCuBeBSwRRUIt4aZupUVk1mpXGZlWSxoHf5YhEVA8i1/jtwiPEqQ4ZHLtOiEp+b8
	zAMtJQS7g/cUhtrHHDk9RJHq8tANQYplSvpqkq4ggHD2JYU4YO9Hsc7YzAJ/z/Q0
	YO1K7T4udydIQc5/IFVVnmZnKTDK4CEERvYvxVQPgmsXoOsflMkFfF8hyGrxnRmd
	iNPBOA==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf8grrnn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Mon, 14 Dec 2026 14:49:26 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b6202bd000so6145927c88.0
        for <ath12k@lists.infradead.org>; Mon, 14 Dec 2026 06:49:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797259766; x=1797864566; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sUCz/LMzJEZh59laI3Ek6xEI7wrBWHkveBfsUZ2oxjI=;
        b=P3XlHXTF72iGUJuOV/FXnhjm664wW7LH5bJBBSOLayUzcA6vBpK+uO1n7COTOWRrtk
         kbCXwhHv91kdfYnqEKU4kvybYe0YPWb+6+JqMQ431hI4V7HaFDB9ureJSEhj+ZjN/lA7
         vMTJTH0sTtr14fbFczaXjSbgD9Kchx44lh7OLpha18GcjRiKvdFHUEyJDqO6f4UJrVn8
         t4hrBd2khM0Y9giCJSIZJxgEHgHVAfPHy1aqIJNPNCG/LCuLB53XQ6tBEt2knNcwPO7T
         Z9+HhpyHxzZkGpumHbHIaFaiVw3pwUz49rS3uSmKHiJgoUdx7cgcUh92ovcK/J1PyrK1
         xxgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797259766; x=1797864566;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sUCz/LMzJEZh59laI3Ek6xEI7wrBWHkveBfsUZ2oxjI=;
        b=2h/Dyd+/9K+aUaIrlE3iNdBSWkzfcWk644Eqlm24yY7uv2nmEZJO2PSFSoG2notcnZ
         7J6Ep8sGg/V5FTsMHjtYlbW/J+2r/6bmdK72HHBCWC1La+wlcgORwQGUE7snIu0MoxJe
         Cu0znxO4vsJz7WhCB+HiIsMZUJl1lJ3A9espoDN25+z/i7myB7PP2wXPeWlrRik1/wJi
         xuVDOuKZi5ot+UOZHIhXHEgOIq8OI/uHX0ZicNPxQ1fg+I09PNz83PSJ5OvwUJBSGZGL
         8Dp3qrPOqsD56ne7sauUdX3hS5p5de6BwleX+muzSUhrgIqbBIPjOMZMSKqdXCgjh3OX
         +6KA==
X-Forwarded-Encrypted: i=1; AL+hErHqBraLK+u6zDht2EYteWm2v2oE3tp8WjNauF6PrNZszuSjsQkJx3BAZOHnGXq5K0T0dytNGUk=@lists.infradead.org
X-Gm-Message-State: APuU4Z+tfRsMdNVLMKG0Q7Ur7Bz9uto8GzOqBt9zwr5w+bE6tFYVKzmv
	Gfisl7z94V61Y5uaBu29VvpVy1mGWC9UNYobcSwwpfrvMd/7d9ZQ1rMUzzcZOoEvPG7XxlqUyPV
	8SOI8U7T4MXv8ptzLaPkV/z8ZzUBz8dNUfpWpQTgJ+FpnrsZx8VAVNbJem5NNGB7S
X-Gm-Gg: AZFdTZdU/99UOa8DihX1FbmICwEaU1cjvFGM81cbkxQLrVGx8GP952KsC3N9f0JcZxg
	YU1jctugig7UwMkqBdqF8sB7q8qcPhNIbjk9YpE9DXImvmJLgAOp27v8UAmtJnJZIKIfPr9Og19
	6W/x+W0d/TXl6KOHYkdxPzK/85fqkS4yqCVoxgh/ZXnSA86JCz1TQ8Bll5XgKaz/40WsYIN7LNZ
	SM5Er/RfZuOAMF/Y+qgKmtUshg23tYcQNaI9mqThKkefhz/MDfip1UroaecsGpMm6F36mtuwqpe
	YlaLqHJCBZQzBA52Icbt1iMDOCwr2uoChGt99gPhOEEPevpfXkmyJjncs3OKECev8RmyPhtD99V
	nuRASNQZS2UlVcmMxfJt8xOG8rLh2wtV/vtzaTeDkXKDlpjF/DfGM58vLU+XQyicYUvmvHiKR8q
	sYEkOq59vrlCIlqEUNPznSlIJXfPt04ditr7u7fQ==
X-Received: by 2002:a05:7022:b185:10b0:1b6:2f95:597c with SMTP id a92af1059eb24-1b62f955bd2mr3640216c88.21.1797259766171;
        Mon, 14 Dec 2026 06:49:26 -0800 (PST)
X-Received: by 2002:a05:7022:b185:10b0:1b6:2f95:597c with SMTP id a92af1059eb24-1b62f955bd2mr3640183c88.21.1797259765508;
        Mon, 14 Dec 2026 06:49:25 -0800 (PST)
Received: from hu-jjohnson-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622146e01sm22813952c88.9.2026.12.14.06.49.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:49:24 -0800 (PST)
From: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
To: Jeff Johnson <jjohnson@kernel.org>, Vitor Soares <ivitro@gmail.com>
Cc: Vitor Soares <vitor.soares@toradex.com>, linux-wireless@vger.kernel.org,
        ath12k@lists.infradead.org, linux-kernel@vger.kernel.org,
        Nithyanantham Paramasivam <nithyanantham.paramasivam@oss.qualcomm.com>,
        Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
        Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
        stable@vger.kernel.org
In-Reply-To: <20261126175323.2390231-2-ivitro@gmail.com>
References: <20261126175323.2390231-2-ivitro@gmail.com>
Subject: Re: [PATCH ath-current v2] wifi: ath12k: report TX status for
 broadcast and multicast frames
Message-Id: <179725976356.517218.2068397706152894208.b4-ty@b4>
Date: Mon, 14 Dec 2026 06:49:23 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1OCBTYWx0ZWRfX8ZucG3OaEoNT
 k7UFd/oWd09oXFNhWwJM5WJ3KiMFtyvbxBw9NHDYsERF9e2F+NiQ53k91gHPEa9XgMscDNuXMQO
 wK3GFqS8Bn+iIZKdUnnqJrJR4XlUhx26Qd9wq3a3231MRqm5qXJUQn5CMtdf8y8sgrDYIQqJ9qQ
 b7f2QO9Z7baNTn92MqCcQP/N8sfuDlVdXaCw4EBM4zg/hB9EBvc0T0GxXELsNILkfZZwQGKScgz
 6aykYIQyAThocHZjU5RoNNC8IGKbbkFLtqmSypgujCn/ez/hnCFxNkX5pWqnZ4mOZ41qOW3LPgJ
 vhHElayzKM12A07yOlN0Bpeyx8zUNtD59PgACAq6iWo8TcmuHwsa10gpsvDE4uiT7wyldB/wEda
 XcHCyuuhFZcK16Zy1k7/JFpcZVOrYZcEeYJm04uDDdrp3uC/7O548ZCKufeKTnwV5jxmE2IQHUt
 tHtWQ7vYQTQujVPJD7g==
X-Proofpoint-GUID: TfJLlpUNBg_MgxHgHt1eVNpCuWk7BAB1
X-Proofpoint-ORIG-GUID: TfJLlpUNBg_MgxHgHt1eVNpCuWk7BAB1
X-Authority-Analysis: v=2.4 cv=L6eI0OT8 c=1 sm=1 tr=0 ts=6b2001f6 cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=QzkqsynPb1MxUPNJpdAA:9 a=QEXdDO2ut3YA:10
 a=vBUdepa8ALXHeOFLBtFW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1OCBTYWx0ZWRfXyAVTQ57mpIUZ
 TTDA+y0GmPcXfsEq3wZO6raMxpyWKROTs2b9IK18swues6oYWzSCz1U8hz/uUj7uk21rg43NbtZ
 W6s5zNvq2o3y/XApdv/KQQ1g3Kk82Ec=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 impostorscore=0 suspectscore=0 adultscore=0 clxscore=1015 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140058
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_064927_541791_786E54C7 
X-CRM114-Status: UNSURE (   9.70  )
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
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Thu, 26 Nov 2026 17:53:23 +0000, Vitor Soares wrote:
> In AP mode, once a station is associated, broadcast and multicast frames
> sent by the AP log:
> 
>   ath12k_wifi7_pci 0003:01:00.0: dp_tx: failed to find the peer with peer_id 2
> 
> These frames complete against the AP's own peer. That peer has no
> station, and since commit 981050b918fc ("wifi: ath12k: Fix TX status
> reporting to mac80211 when offload is enabled") a missing station is
> treated as a missing peer: the frame is dropped and an error is logged.
> Before that commit, the TX status of these frames was reported without a
> station.
> 
> [...]

Applied, thanks!

[1/1] wifi: ath12k: report TX status for broadcast and multicast frames
      commit: 08b74cea6b1234f1bd23f02424322b2c23ea2bcf

Best regards,
-- 
Jeff Johnson <jeff.johnson@oss.qualcomm.com>


