Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7188606A31D
	for <ath12k@archiver.kernel.org>; Sun, 13 Dec 2026 01:34:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WXLFA0Vc;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hYaecifc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cfLLb8J1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=GXoV6nOvbVDojIDejhLDSnNyzO5/E6VuwQhJHELHkXA=; b=WXLFA0Vc+5nWVd
	qXYay/ysM2dwZCeCA+SHebwdNf0L6SCyuUPidESlHOoypXcyc4RI2GvwlIGLrS4RKCJhuYT36ocnq
	H5uDBddOCmCkPijjHjXqQRvU9PFRdyuTkJrqSWCF5kouvoqDjs9MtSyg0jiOWp7+vJFoJqw4lgr93
	kVsDevaSVLIXtf9XJFnoGih70+l39UlPBOgHZ43thHOb/368PA6APRYhzGZRF59JJa4aGyWjwygOh
	N2oE7/pR1p3NZPFp4Q3lbSN+6VSDiQroAKRXOau0mQpKcEA5WZmgjiUQBmRT1PYMMmdw5/cmMXXEA
	/OD23f4td/0NJJYMweAQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcYTz-00000003rMI-35CX;
	Sun, 13 Dec 2026 01:34:35 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcYTx-00000003rLT-0C9Q
	for ath12k@lists.infradead.org;
	Sun, 13 Dec 2026 01:34:34 +0000
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCNsxMH296548
	for <ath12k@lists.infradead.org>; Sun, 13 Dec 2026 01:34:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GXoV6nOvbVDojIDejhLDSnNyzO5/E6VuwQhJHELHkXA=; b=hYaecifcJj4DB61T
	qAbflnKKVNNx6G8H/m8JREoZf9QPsN6XMKdc57HAjCX50Ty6aO6H1j6oWLwhA1kr
	YEjGBDllptKnYSx8K8HYYUExHL9rnm2fmBXpC85Lgq0oXEtBKKXvMfKwPIwVSlQ7
	cIPrfe6VrgtymECiJU9CUZ6tJrWeWLT5LsHgl2M3Kcq7EsEfLw//03LbXUKHS617
	bgPOM4oE5niFzbqJOjYVpRecbc4fB6UqzgWATmjyyqkMT5jIfrZApYup3Fqs0oUJ
	6Yn4LL07WHkDEo9k2Y86+g8FmJzG6b6jE/Ual0mGWuk6n3ZLDBAMhOuA2p0/Ny3a
	u1C3kQ==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgygt9ud5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Sun, 13 Dec 2026 01:34:31 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b5d5e0a8cdso1188200c88.0
        for <ath12k@lists.infradead.org>; Sat, 12 Dec 2026 17:34:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797125670; x=1797730470; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GXoV6nOvbVDojIDejhLDSnNyzO5/E6VuwQhJHELHkXA=;
        b=cfLLb8J1cBu0NYhjk8sPne62jOK5ihXfmnbtvilHpUaVhrn+4updx0WNcb+H6VLqyJ
         7iyQL+HfDZPXwNwRtm24Wrz/T6oStTbKKPgJXc2+73GeC1m8Q7gRjVjCMroqqhVEqK5F
         wLDTDkzQdx9c4eptWySE53t/sqocvrLaoI9dhPwYyIJc5Z5HZE659TzKQjPRX+qpJk9r
         FQVVxaE55JRC+zsaUCUHeXru7FI5KRNz3Odqlo/NTKDa/YtHr4qctIa1WBn3XdTnzwrW
         WzGrodwfKD0D1gZjP+a6IRVqUrEYr1oMvcPfEekdUwawC6iWcayL8FT01K4qxR7O68IY
         GgSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797125670; x=1797730470;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GXoV6nOvbVDojIDejhLDSnNyzO5/E6VuwQhJHELHkXA=;
        b=ZKlGbrOYHGiR+7lhf1y+BAk+/7gTsQZhgU/XcDQtJokcm0lmlHefuGsWoPvSn6Y8e0
         MlJu4meNXp5QEjyH9/Mj6WL3pxicXBvjMiqiLjSnf4fGDCkKEXipi9tTCTjC/LZzpNf3
         FpzUQk++oEhAiXZzsQG/vO2kKF7vb0vmZpb4EqWR4cwqz9u4nLbAWOjW/Z7MbkBtu7th
         BEbMYXa6AmiGugxL8M5GB7DJGj94pXrkZi7x7vlNpMWpt9umnM1tzeN2Pd154rcfXmTO
         IqMJEBCjpvnilcyIW1WKJP4ydxgQghAz+f54Th9RoemPT2L3+qvM85DUJNc2bMmaOKCj
         b9oA==
X-Gm-Message-State: APuU4Z86UgFMSvSpOvlCpH6Vj7hETar1JXHhMcDIu9nMTZwTeVsJHIO8
	J1c1k7fmUSHr8vezOhdYQqW/Gv3oDH1kJSJu9LipXygzeeYXNJHU+nOgsaZxB2eAAfjYfmHNSSM
	VZZh7BwXBPn8L/pZGO+0CLfH3L9TKdZblD2pPNRTzZIIv1QzOabpQMpgYNvaivVJVxkIfUxoy
X-Gm-Gg: AZFdTZcfrPVZSWqs3WE0bszTsxpJA+V4cg3I8HHHFK2/KtZ05N2jjyC/pumeQlr3XDB
	RVr53akJ9bU11AL/gZnUASHvgGuMIpQJfQ6MFjF0hHs55Qy2p7vd0IfKhhdWTmc0100dZAkFn/k
	FA41G6rwecRcI3PE7nPDa6Nc/p08nNn5gSYE9J12PPyhZC1HmulTfpoZomGxXw6iRT1/RMrNL27
	9IeTUkgykVfRqCWxvA3wMO5FkL4Xs5ncGJr9V54t4rKdFGdfRvYKOvBhi8/sqbrsgxxeoKajd1d
	vebzWuft13GaxC5nr0Qypa7h/GpjwxH/L0xF0wFuE6zDiBVKj0TCo1Tb2MO9Q2mg7lvjSYjoR7u
	JX9u7u6FNKHyXdEfN9wjVl5Ny8lSvORI9zaZnvr/z60q14h3oUsbV9P1g8472Hc1alfOoh3fi0K
	R9d6gGNBT9QvURCzn0+n0cWdUJI3AkLTCQNIregvg=
X-Received: by 2002:a05:701a:cc4f:20b0:1b6:2d54:4045 with SMTP id a92af1059eb24-1b62d544142mr570260c88.38.1797125669965;
        Sat, 12 Dec 2026 17:34:29 -0800 (PST)
X-Received: by 2002:a05:701a:cc4f:20b0:1b6:2d54:4045 with SMTP id a92af1059eb24-1b62d544142mr570244c88.38.1797125669351;
        Sat, 12 Dec 2026 17:34:29 -0800 (PST)
Received: from [192.168.1.20] (39.sub-97-215-59.myvzw.com. [97.215.59.39])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b6221366c9sm11869923c88.6.2026.12.12.17.34.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 17:34:28 -0800 (PST)
Message-ID: <4ddd38f5-427c-40b2-80e5-6bb248a04fc2@oss.qualcomm.com>
Date: Sat, 12 Dec 2026 17:34:28 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] wifi: ath12k: set cmd->scan_priority in
 ath12k_wmi_send_scan_start_cmd()
To: Uriah Welcome <uriah@uriah.dev>, Jeff Johnson <jjohnson@kernel.org>
Cc: ath12k@lists.infradead.org, linux-wireless@vger.kernel.org,
        Max Honcharov <max@honcharov.dev>,
        Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>
References: <20261208125130.274961-1-uriah@uriah.dev>
From: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261208125130.274961-1-uriah@uriah.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=FayiV5+6 c=1 sm=1 tr=0 ts=6b1df627 cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=7UwXyAtrHAWG9Tdc5CO1EQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=COk6AnOGAAAA:8 a=MwFFIjIyO7By_o6xdlcA:9 a=QEXdDO2ut3YA:10
 a=vBUdepa8ALXHeOFLBtFW:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDAwNSBTYWx0ZWRfX6rxQR0rsFLYP
 WLF+0IMAB/ZCEItO+Xf+P07LI90RUDDHiKgjgGvqWIZyyctbkEfZLAE41zEYAsHxwH1I9FwDbeW
 UwDeB5RldohhsFZEa/amrp8mnjZFzW1EQIv5IPUviSsbIJBLdvxwZQMJQfwd1OTnqLHGwpbVnev
 mbozesx8I1YW9OzVTK5rQuRPb6CZ6N+70D7xWIILtxIXy3bTDAvfmBzcBdRVykZ0FuDwIE14Z+K
 qmHjnBNhry4YSTHG+jo4AXRT34BXn+uf+NKuqt9lX+5vM9O58w1l7gELL0MKBrjRuaJJUzzKy1t
 wKLCc44HfGAzLfqlIDUZ2+2F3otcW6pNqOC2JY6jr0bT9ZW2m7Hoa/5YHov884oL++8UxxX0Phk
 tvRSwXAtvk4og1ia2AyIQVy5cGdEpJjJNtBOFJucw2G3r6jJiQiwlYjdNgzRLoj8zXQbAOGM+Ad
 YuvlGnrJ4ujICSzmEXA==
X-Proofpoint-ORIG-GUID: pHsfd97QWRXOUa9oE7bfMIv-jcfHUIZd
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDAwNSBTYWx0ZWRfXzHQ/psJCyOgU
 ut18njlwW3M/ase6/mmwX61VNXykFG2WESpJaa1Iiw/KVWBfLNweAXRQQvQ0NNP8zuK2o6FuyhQ
 bNAyYLiybYutvqdGKhhvDAMLpMPUj78=
X-Proofpoint-GUID: pHsfd97QWRXOUa9oE7bfMIv-jcfHUIZd
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 spamscore=0 clxscore=1015 suspectscore=0
 adultscore=0 bulkscore=0 phishscore=0 malwarescore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130005
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_173433_220536_BD70559F 
X-CRM114-Status: GOOD (  19.44  )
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/8/2026 4:51 AM, Uriah Welcome wrote:
> Commit 591de41d7008 ("wifi: ath12k: add 11d scan offload support")
> updated arg->scan_priority in ath12k_wmi_send_scan_start_cmd() so that
> host hardware scans use WMI_SCAN_PRIORITY_MEDIUM when 11d scan is
> running, preventing the firmware's MEDIUM-priority 11d scan from
> preempting or canceling the host scan.
> 
> However, that commit accidentally removed the assignment to
> cmd->scan_priority. Because ath12k_wmi_alloc_skb() zero-initializes the
> WMI command buffer, cmd->scan_priority is always sent as 0
> (WMI_SCAN_PRIORITY_VERY_LOW).
> 
> As a result, when ath12k_mac_initiate_hw_scan() triggers a host scan and
> immediately calls ath12k_mac_11d_scan_start(), the firmware's 11d scan
> preempts the host scan and delays even single-channel quick scans (such
> as iwd's autoconnect_quick) by ~7 seconds on boot, resume, and after
> disconnect.
> 
> Restore the assignment of cmd->scan_priority from arg->scan_priority.
> 
> With this fix on WCN7850 hw2.0 PCI (Microsoft Surface Laptop 7,
> firmware WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3,
> iwd 3.12), post-resume autoconnect_quick scan time drops from ~7.58 s to
> ~0.42 s and PM suspend exit to Wi-Fi connected drops from ~7.94 s to
> ~0.70 s.
> 
> Fixes: 591de41d7008 ("wifi: ath12k: add 11d scan offload support")
> Tested-by: Uriah Welcome <uriah@uriah.dev>

every author better be testing their patches. you use this tag when you test
somebody else's patches, not your own

> Signed-off-by: Uriah Welcome <uriah@uriah.dev>
> ---
>  drivers/net/wireless/ath/ath12k/wmi.c | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/drivers/net/wireless/ath/ath12k/wmi.c b/drivers/net/wireless/ath/ath12k/wmi.c
> index b0610ce7d..5c79b8e33 100644
> --- a/drivers/net/wireless/ath/ath12k/wmi.c
> +++ b/drivers/net/wireless/ath/ath12k/wmi.c
> @@ -2704,6 +2704,7 @@ int ath12k_wmi_send_scan_start_cmd(struct ath12k *ar,
>  		arg->scan_priority = WMI_SCAN_PRIORITY_MEDIUM;
>  	else
>  		arg->scan_priority = WMI_SCAN_PRIORITY_LOW;

IMO we should not be writing to arg (since that should be caller-supplied
info). And looking at the patch history, the original v1 had this logic at the
caller
https://lore.kernel.org/all/20230906082948.18452-3-quic_wgong@quicinc.com/

It moved in v3:
https://lore.kernel.org/all/20240905023511.362-3-quic_kangyang@quicinc.com/

I suspect that was a rebase artifact that the reviewers missed.

> +	cmd->scan_priority = cpu_to_le32(arg->scan_priority);

so I'm OK with this, but IMO the assignment to arg->scan_priority should be
moved to where it originally was proposed, in ath12k_wmi_start_scan_init()

 	/* setup commonly used values */
 	arg->scan_req_id = 1;
-	arg->scan_priority = WMI_SCAN_PRIORITY_LOW;
+	if (ar->state_11d == ATH12K_11D_PREPARING)
+		arg->scan_priority = WMI_SCAN_PRIORITY_MEDIUM;
+	else
+		arg->scan_priority = WMI_SCAN_PRIORITY_LOW;


>  	cmd->notify_scan_events = cpu_to_le32(arg->notify_scan_events);
>  
>  	ath12k_wmi_copy_scan_event_cntrl_flags(cmd, arg);


