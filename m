Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E24FA606A31D
	for <ath12k@archiver.kernel.org>; Tue,  8 Dec 2026 05:41:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RuZOYLoH;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TUhKi5Fy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QNNuh5My
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=YgiCdO86TQirL7wq6rpTYpNHATqhOplQbEhnqM0hMJ8=; b=RuZOYLoHIaISyD
	6Y35kT1747dzXhILy4FHIiYI+gvTzU16fzgKiA8EruOSyoBZQG745XqCk3QPeAbiZ5Mzzpi5ssa8c
	F7NjeOgaXiG9FeU4+uj15EJOjo2p6gPIjh4C3iBnqbSN4uL0Yr0syywLgDPVlQat2Rg/RmttJhh2D
	SnhbCEt5gEJEPXgJ71WDdh8c7h26o1u5W34h5AMee7kTvjEG/up2NsmnGCyu/+JlLOuPPlXsn1NQd
	UNy34ow64a/YvlP5fGQZUXvJI6yhqXF4IF+hMvR/gIA1E9aXO/EgcZtlojTlKJadffS3gyGcj5cOt
	P4Vuz/sf3mQPi+uKts7w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xanwt-00000008FTF-13A3;
	Tue, 08 Dec 2026 05:41:11 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xanwr-00000008FSq-1F3i
	for ath12k@lists.infradead.org;
	Tue, 08 Dec 2026 05:41:10 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7NDWoW956413
	for <ath12k@lists.infradead.org>; Tue, 8 Dec 2026 05:41:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	YgiCdO86TQirL7wq6rpTYpNHATqhOplQbEhnqM0hMJ8=; b=TUhKi5FyqByIYgPd
	bqRBiUX5QpFNOTYLZrT1yUZJFcpNizsHSChZewx0hG5F8uXHrkdgcwzr0ZNiaZmH
	VPk/Tf3bgrcEB4Z+utsMVhF4VHGc0JWeYrBG+w8a4LmfL/SvL25B9vZxJKPnKCiK
	PzEjeRmjTY9PLE8GOLqCwlt6AvuwJwZorCDUvH6g5wG4woXXLWoREzCfbfMBkIRD
	6LNHSkBqoexeTdiGLHdoZylo/a68G034Ui9pkxlY8xYphBP8AgYpz+9n+d9M0FlA
	cbj5hillpgMFUnfC7P7eG4Ju/OylLvWv3TF7Mgp1ClxrnOf9y/vlrRDohevE4FFj
	LQyKtA==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je4hcsmnb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Tue, 08 Dec 2026 05:41:08 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e28c8219d9so1245812b3a.2
        for <ath12k@lists.infradead.org>; Mon, 07 Dec 2026 21:41:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796708467; x=1797313267; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YgiCdO86TQirL7wq6rpTYpNHATqhOplQbEhnqM0hMJ8=;
        b=QNNuh5MyQim4Sumyzc9yXiQ7FptxNFN1z7rFHqGAUQNIux1s0W1Jnedymag2MWgBWL
         IwX77JM1wPkCF7fz1CsNAf/o15Sp0grMeUDcMqrOHYoEfnZfG4IpAd5u/bEwN9/gI7Cg
         bWWvrQbd53rWUgcL9Q4eeSUxh5iTP5VLhudnY7lHIQQUZ5jKE4hm2sjzwlRfoSPkncf5
         ktaPCttncycOvOJA8v7Zt8hICjwQqnTjuVgKqvWvbC+JZErykTimrCz/rhjNh+pXCthh
         FuaspSpGC1cYmgYk99ltj3CLZfRcShUYtn1u7apgtrLtV6EezbZ+31WKIvn1hhjDzVC7
         ++sA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796708467; x=1797313267;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YgiCdO86TQirL7wq6rpTYpNHATqhOplQbEhnqM0hMJ8=;
        b=wExXsGfWhxE/C24v3NbEbliMwBjBdaasWjYx7DZHHJHMh7B1mDYY5nUgN1IWeIwlD6
         uuSV8CVRF18rb+KwFAHDWf+hyGLBLNVGR9wn1ALPwsbfbtsSMQCn/T76JdCl4ZHArInI
         GgZP4g0WkJi3aQIVyHiO/dFIElYgXkJA1XjZ0iwJNmghAJcQ8HVK78xBvKHDcQzZjIiX
         rYhu130iUe68xHWSwPxgO7kKqsBuY6pXOvm9n6ihoPqfODWZZQsHOcXWzxV1hRowmVr3
         G9K6zRm9ADSFriLveCXv0nwyICr1ZddgofqsjxPzmkSyZcW6DZ3Buuk/zlHYSigC8Sh4
         dqbQ==
X-Forwarded-Encrypted: i=1; AL+hErELB4jzCZLXplvU3ftJM74nffUAIKxxJRdXWvaxt9xs9rpVqEi2NDyVFjunXeO/naY9Jk3pjhQ=@lists.infradead.org
X-Gm-Message-State: APuU4Z9ekhY9E4lKlrgKJa3sRwQQHodTzcM6JyPInUohm9uXolFjuWdY
	jnXx4tAIHRucp5enDk/Hs+mL14Ja0/60Y5acKgOAICvczvENH4qAoT+ipFIqKoS2QHauVKhoHuZ
	8R5q7Qq6enIVuYJEib9OijXJM9/YbR9VnRXjQUdAdgl8xtaWRJKjfZm3DX7iOy4Aw
X-Gm-Gg: AZFdTZcD3r+HFP+G1aDd93Tx7n5klUIviRG2JeCZRBisr4bs7Fs/NkmvQPYGNI99QXS
	IRydXEzfJJtUW7jBZW8bVgn1PKq8E6QND/AZtr/hGde+iMEiJAxMXRKC6xiiAAIMQFdxrJjql+k
	XF6ywl2Hx8UHjDBp1EwNSCq+lNVXahcUb9Hr28OIrVFj2X8cqmPzl215iKn5FPHLv4eCQYzgS5T
	ip19D4L5pyLsCqsHaWLXbR996vd/mvpZOFJ2ypU6Cu1YDwzYfKI0E0Jti06J2B9VEvwWnSqUTOt
	8cyThza5fUJSYzD4PjvsQxt+5HCe3DBXIM5p3AuRM9VNLWWzyxbd2cnHpqiUuJW1GY36SmW+YH+
	uYT44HkpaupCbtQ3G4RmCBmxAOeBFNjz+nwKaAsIoHcRbAxNlEyvdhclMIMipHE1n3SW48aBpT9
	5a7Z0Bpvfn1rsX9ghKQLQHPOPNHRLj3XNmcVI7sqMb4no=
X-Received: by 2002:a05:6a21:7988:b0:401:e88a:66bd with SMTP id adf61e73a8af0-4155f00ab6dmr10701834637.1.1796708467260;
        Mon, 07 Dec 2026 21:41:07 -0800 (PST)
X-Received: by 2002:a05:6a21:7988:b0:401:e88a:66bd with SMTP id adf61e73a8af0-4155f00ab6dmr10701812637.1.1796708466733;
        Mon, 07 Dec 2026 21:41:06 -0800 (PST)
Received: from [10.133.33.83] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1237c66dfsm6280536a12.21.2026.12.07.21.41.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 21:41:06 -0800 (PST)
Message-ID: <10c160cb-165a-4009-963c-97243d021c4a@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 13:41:02 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH ath-next] wifi: ath12k: move arsta grouping from
 rhashtable to per-radio hashtable
To: Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
        Maharaja Kennadyrajan <maharaja.kennadyrajan@oss.qualcomm.com>,
        ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org,
        Nagarajan Maran <nagarajan.maran@oss.qualcomm.com>
References: <20261021173318.1935569-1-maharaja.kennadyrajan@oss.qualcomm.com>
 <692a240a-3995-47bc-8360-136610fb6a89@oss.qualcomm.com>
 <9d97e1c0-3f07-465d-8952-ee33b9aba7e4@oss.qualcomm.com>
 <764dc4fd-fb64-4070-a071-32eae12b4f83@oss.qualcomm.com>
From: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <764dc4fd-fb64-4070-a071-32eae12b4f83@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=VeFir1p9 c=1 sm=1 tr=0 ts=6b179874 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=vjtgYCEuizwY7c1FXRcA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-ORIG-GUID: UeDpq3uy7CUB9K_tavXpWC-Hjs_TotoE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAyMiBTYWx0ZWRfXxlq1L7/5ND7T
 KHUdTw2aQLwRYb21SFy3dGXUhTlxUfgyjAaVl3amexoJouOqwY9cW7ccqJvUzvZlCMHP6DCyw7S
 X8eyNAKobSU5oiXi4qCEQMUzPPpRA8g3vxl5HtFy/GjOlWiT0K6rpcMD2urssBOb+wxinHlNRO0
 HXe+CzZ38ZSIts3gT559huUPbK+0nq02xJLM7j5WZK+7PKW10ZgPUdiY0xDbyJADTaD3/kjeEUn
 QiDsNTg7aoZkjoJQ3sGEBb/ILL/A3tH4B83p++p3OHWomds3YiE27QDX2pNuNgo1jPSB2+i5VYd
 EH+MTjM/uOUJ74WIGkDlktzXx1e9EdwRhCQNGYmIPWFWx9Pef3hOp7JjZ5Zzo4opkOuX47yvYs2
 8jrxVmXT6/rR6jEHvG0EDxn7SRxyMAqK7EgVImBm3Dd144mvLoyRORSC4XLqO36D/Ou3b4W6yuQ
 8zaMza7+jMf1gHzJWiw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAyMiBTYWx0ZWRfX0P3klpVLvG0a
 RcXiP6JQYvHktjWcVe//ggoXZ9OrnaFHhgsNE/Z7+NRdf/JoFP8c1iXxKABOXCw5Uu30EBm8p35
 R9ijOvBD5wwK36gPtxbTotQk4sPFNJc=
X-Proofpoint-GUID: UeDpq3uy7CUB9K_tavXpWC-Hjs_TotoE
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 impostorscore=0 suspectscore=0 malwarescore=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080022
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_214109_454145_C0A732DA 
X-CRM114-Status: UNSURE (   8.05  )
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/8/2026 6:12 AM, Jeff Johnson wrote:
> On 11/2/2026 7:53 AM, Jeff Johnson wrote:
>> On 11/1/2026 5:47 PM, Baochen Qiang wrote:
>>> On 10/22/2026 1:33 AM, Maharaja Kennadyrajan wrote:
>>>>  	if (ret) {
>>>> -		ath12k_warn(ab, "Failed to add arsta: %pM to hash table, ret: %d",
>>>> +		ath12k_warn(ab, "failed to add %pM to hash table %d\n",
>>>
>>> it is warning, so you can have colons before error code:
>>>
>>> "failed to add %pM to hash table: %d\n"
>>>
>>>
>>> with that fixed:
>>>
>>> Reviewed-by: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
>>
>> I'll clean this up in the pending branch, no need to respin
> Finally in my pending branch, please check:
> https://git.kernel.org/pub/scm/linux/kernel/git/ath/ath.git/commit/?h=pending&id=2a44b92120076a8b50f566ab27818848393a1b4f


look good to me

