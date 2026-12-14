Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83825606A31D
	for <ath12k@archiver.kernel.org>; Mon, 14 Dec 2026 22:33:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dOGn9B/E;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DEMrnzZF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ULdvAjYj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=NV/cGlt2qm7YTPzBYO4d03ZBU6DmuWwve/4JzCv7Xws=; b=dOGn9B/EaiZ+hy
	kk4q9hrk5v6Fl3VGBtC/aheYMzeasPbGnYdP95/CkBsNWz1dqjHYhM1LE9a2V+1MMved4zYttS76f
	9Bdj3NSYsa42nzzmXPGwQVsAfpE3SCVUp7ZBvHUansvSDvrqmlAu/bmXqYbawIhTISPBJ2d+OlPRZ
	YITejjCehTBmcjliOLVi6Kg0Qp3U5n1nk8iK4rZCSeMl1Zxg5nDLaZjpigZnZgfwIRWHLd1IQAv4T
	oOP6Ubs6QuxSV2igevuDcho33QV68gOZzBuXvMGge1fr/BmLUPBD4y1W/VdM46FPXD1SE4n9cQRA/
	wuhbCvLT7suuGzJ47AAA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdEbx-000000093tY-3SQS;
	Mon, 14 Dec 2026 22:33:37 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdEbv-000000093ss-2HX5
	for ath12k@lists.infradead.org;
	Mon, 14 Dec 2026 22:33:37 +0000
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEK9NP22003945
	for <ath12k@lists.infradead.org>; Mon, 14 Dec 2026 22:33:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NV/cGlt2qm7YTPzBYO4d03ZBU6DmuWwve/4JzCv7Xws=; b=DEMrnzZFL6mQTrSD
	fmAWHSoC/WtI9ey+a//nmeWfKWZgInQODlo5M/hKBLV3zAaEXIIcRY9tBREdc46d
	iyDwQWqG7CFBBr8N3YbVDIQbSkFFwn1mBiMTVcRIV05ywavX8IrblBHhZSGLEG2z
	bsYtxmrWiMz/qrkkBealUBNuvA17+RYhmF8dP+H5qTF9wpJVJE7X6S2GM3iTEO79
	6g0WLDZEtkFw1cBh2PdTq3Zm7FiuSMWKF18iFMdb2WBJgnMcXZT+EQNsn6Q36+Bb
	QoC2+2zFHV7WN3yVPh586XeMuW3BZe1JyRlcOd5mOh2Xz5JtNjx0KYgaUdbBC+sK
	sIGn9A==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcxpk8v0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Mon, 14 Dec 2026 22:33:34 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-30bcb065bfdso72845eec.0
        for <ath12k@lists.infradead.org>; Mon, 14 Dec 2026 14:33:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797287613; x=1797892413; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NV/cGlt2qm7YTPzBYO4d03ZBU6DmuWwve/4JzCv7Xws=;
        b=ULdvAjYjrUO0TL6Ivyx/bqkhIjQbQX2VUEVQCwoDi1/xrB6f2Sc2x+yQDYKxQ+Lp4i
         PiiMlfV0G3uH8XijC+EUxjKNBa/rHDQbZsfxQviyaGQpDPOpMZCn1pKC0RUkQ91GGIfa
         Xd1+yvBssWnVqBjHVatfhko0v/3qawL4IuH23HTAqrU2ka7Tmxqs1vTVxx8lkvkBgyq4
         eOOloy0XCQ61ByT5Rpe8na+cINJxgc/ezGCJdLSbr4vP4vzc49s+97YqDMLReCzkxJzJ
         tvtaC+tEQsg2LR7IG7wKxvKJr+1BmA1b6L5Bwn885riGcvmgo2NKZjtGt5tr5jlgQxCq
         Ix7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797287613; x=1797892413;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NV/cGlt2qm7YTPzBYO4d03ZBU6DmuWwve/4JzCv7Xws=;
        b=kCIILmhHpHHZegY/hkzv8h7jbClbVfRWnygaa4qPmHzwvbN/Fy7tCxXvEuY6Y5qxBS
         +gQV5gJFseyNyK9w5OaEIABl55rrSlEEqxDAUetz4PohiVt0ObqqaDyz+MnF9KtKxMTa
         i1vzJmFiW+229BQEP+aZlrLbPQZC/vdBbSxOU49FT4PZHGygT9FAq80MfvI2auiIVAbf
         k9oUHYalZ2Bq9/cwNzIGHZaLz1QdxLRiGWnaZau0HfFajZcD/AouLASazOxqRL8sQU3i
         9cb4tPfCB2j2izzlne9Knt0qe3ae4agPshfOiaVRFNPS7F4AxB6AnXY1RbQZJW1Uq5cr
         noFg==
X-Forwarded-Encrypted: i=1; AL+hErF7LQFBVvW+8Kd29H+jZqs+RROZPhegdW97FR2H9TpqgJEzmDgu+9IVMaMixUu3dU0PWTldqF4=@lists.infradead.org
X-Gm-Message-State: APuU4Z9qvqT5dAmhKSyDRnpNUUDUzj9N9VV7lTDpDPm3I0BjsANtjy97
	mQqnuUGTE54gqq2dFg2jUttVfMg1AumkcXVnYHvZlwyf26QIq9NpHu+tkliJzhUHN7CNkwjX30g
	huatnyVoFFELiwF0FnQsdUrgB8nzdFdv1Z+jO0hZEIUl23oKwi1dvL0N0/AxfzpTg
X-Gm-Gg: AZFdTZdljLZRrBcGs2z6EyE/4O/DefW64KmRvbNcnxnaJfYhtC0gCjx/h/BYduusjjT
	xntrmoUlIhdaIPAvgI7IC2cFRu17oXyz01B167N3BD6szoSwYhQGvQKmfO3qoYHbr/VRBTE6GCp
	bqOBahUca8Oykc5fRl6r2sTH7iLZS1iKVd+XKdQsokuX8/4cWD0TyVYSQuIyrbMRN4ZtdGUGcqB
	pGFa84j1j8h2hwz0xHNPBuK128UlkoYiDP9215/dWAmtXi0rYXxKlPls/DaC2PQ2NeNCIcriJN7
	HVTi4SJiPsMoGIcxuEItiRzQiDlhz35ghVv/+xpfsAhDftjzSEiDTLbWsdDzZmvA06tt5hEfsHZ
	wb6PulaiMqhG9qChcMPbnMFKGzSsdK3RBXo8ZTdRQDHlm/eQEcdgQDvXLcaoj2+Kwf3JSo9eOrk
	G7Da3XDlXAhGgt1RHDePpOY9/EUp/qFrUqaZ51PVs=
X-Received: by 2002:a05:7300:5bab:b0:383:71a:2b14 with SMTP id 5a478bee46e88-38a40add92amr206316eec.10.1797287612958;
        Mon, 14 Dec 2026 14:33:32 -0800 (PST)
X-Received: by 2002:a05:7300:5bab:b0:383:71a:2b14 with SMTP id 5a478bee46e88-38a40add92amr206254eec.10.1797287612005;
        Mon, 14 Dec 2026 14:33:32 -0800 (PST)
Received: from [192.168.1.20] (39.sub-97-215-59.myvzw.com. [97.215.59.39])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f770695csm28146683eec.23.2026.12.14.14.33.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 14:33:31 -0800 (PST)
Message-ID: <e90428f5-88dc-4197-81d5-36f12babaa14@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 14:33:30 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] wifi: ath12k: don't count a vdev restart as a started
 vdev
To: Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
        Birk Skyum <birk.skyum@pm.me>, Jeff Johnson <jjohnson@kernel.org>,
        Mike Garuccio <mgaruccio@gmail.com>
Cc: Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>,
        linux-wireless@vger.kernel.org, ath12k@lists.infradead.org,
        linux-kernel@vger.kernel.org
References: <20261020213505.31624-1-birk.skyum@pm.me>
 <2f921ac5-1ebf-4766-9c06-6c5797268f3b@oss.qualcomm.com>
Content-Language: en-US
From: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
In-Reply-To: <2f921ac5-1ebf-4766-9c06-6c5797268f3b@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA4OSBTYWx0ZWRfX4AcQIGrcttYM
 aI16+SPKPFpHM/le2NIErZIx7sTVqszwtsC39ExMFHT6npQdE25D5l+lFuXSmMrepXITZWW11EJ
 /oQUJ8knf58cR8Nt3sIicIaCtCnPiCr8c26U4Qwttn6cexJa6TkFkwPlT2uwoiqNEG78uKL9P76
 GRJ9H4WGC49Z6WpCzMoPytVK+4zuK4efgZqCQdNF6WmcYcM1epkRT4uADtkKQ9tvUyjk/7uCYH0
 xR0ZGPpdJoUgugl0+5Ex1/d2FAmEQhXUhW+4ta8AJVh9/1d5TUq3i7WkqsReKG2/dth6Iid3uWb
 CvIwE9ffLSMaOxqpHFPFb15oWMCTVeCDNO2Oea1Zqx5msyotVl0V8N4HS47qZ+PUI8e8DrJELb6
 bSYr6e56A34iOh5vgrRIGbrkJb12PJ2dzcjzSM8BvRObEYRcHm0eS3Q6PfIrbZC1gCKGRu/brPl
 B5ZfIe1XEILU8WrwuTg==
X-Authority-Analysis: v=2.4 cv=Iv2L47/g c=1 sm=1 tr=0 ts=6b206ebe cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=7UwXyAtrHAWG9Tdc5CO1EQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=ZZZ2gqsw3lMqGHfnVTkA:9
 a=QEXdDO2ut3YA:10 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-ORIG-GUID: DWAvaO6PfCAkbxCOePsRzCBAe1KD3P-N
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA4OSBTYWx0ZWRfX0SYyb/3F4SqH
 XyHlBXQYqQEj6PQ+1n7s0IWu5TCJsfIyNcoUVGzO+Ktn5HB497QRE/auNcl2vvXKzHn0my0V8BZ
 F8bLSA3QmWVzVqxh0C0aco8KUYyPFMM=
X-Proofpoint-GUID: DWAvaO6PfCAkbxCOePsRzCBAe1KD3P-N
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 bulkscore=0 phishscore=0
 suspectscore=0 impostorscore=0 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140089
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_143335_709075_66AC3EDC 
X-CRM114-Status: GOOD (  20.13  )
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
X-Spam-Status: No, score=-23.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/13/2026 9:20 PM, Baochen Qiang wrote:
> 
> 
> On 10/21/2026 5:35 AM, Birk Skyum wrote:
>> ath12k_mac_vdev_start_restart() increments ar->num_started_vdevs for a
>> restart as well as for a start. A restart is not paired with a stop, so
>> each one leaves the count one too high until the driver is restarted.
>> ath12k_mac_update_vif_chan() restarts every vdev that is up when its
>> channel context changes, for example when the AP changes the bandwidth
>> of the link.
>>
>> Since commit 18ae7d0cdd76 ("wifi: ath12k: Avoid CPU busy-wait by
>> handling VDEV_STAT and BCN_STAT"), ath12k_wmi_fw_stats_process()
>> completes a WMI_REQUEST_VDEV_STAT request only after as many vdev stats
>> events as there are started vdevs. With the count too high that never
>> happens, so from then on every station statistics request waits the
>> full 3 seconds in ath12k_mac_get_fw_stats(), with the wiphy lock held,
>> and logs "time out while waiting for fw stats done".
>>
>> On a Lenovo Yoga Slim 7x connected to an MLO AP, the timeouts start a
>> few seconds after the AP narrows its 5 GHz link from 160 to 80 MHz and
>> repeat every 3 seconds until the driver is reloaded. While they last,
>> channel switches take minutes to complete, transmits fail in bursts and
>> group rekeys end in a deauthentication.
>>
>> Count only vdev starts, as ath11k does.
>>
>> With this change the Yoga went through the AP's next switch of that
>> link, from channel 128 to channel 36 at 80 MHz, without a single
>> timeout, and the switch completed in under two seconds.
>>
>> Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3
>>
>> Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
> 
> there was an upstream report of the same issue and I had suggested the same change. So
> maybe we should add Closes: or Link: for it?
> 
> https://lore.kernel.org/all/CACfdPNH1Hgz70gYNRFBupxzjpOyBAVBPdxF+f_OLRUwMwXmXFg@mail.gmail.com/

I've added that info to the 'pending' commit:
https://git.kernel.org/pub/scm/linux/kernel/git/ath/ath.git/commit/?h=pending&id=6364a846767668e7ea5a8b121414c788d02550ed

> 
>> Signed-off-by: Birk Skyum <birk.skyum@pm.me>
> 
> anyway:
> 
> Reviewed-by: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
> 
>> ---
>>  drivers/net/wireless/ath/ath12k/mac.c | 3 ++-
>>  1 file changed, 2 insertions(+), 1 deletion(-)
>>
>> diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
>> index 01f8c65..1b46723 100644
>> --- a/drivers/net/wireless/ath/ath12k/mac.c
>> +++ b/drivers/net/wireless/ath/ath12k/mac.c
>> @@ -11472,7 +11472,8 @@ ath12k_mac_vdev_start_restart(struct ath12k_link_vif *arvif,
>>  						   &arvif->reg_tpc_info);
>>  	}
>>  
>> -	ar->num_started_vdevs++;
>> +	if (!restart)
>> +		ar->num_started_vdevs++;
>>  	ath12k_dbg(ab, ATH12K_DBG_MAC,  "vdev %pM started, vdev_id %d\n",
>>  		   ahvif->vif->addr, arvif->vdev_id);
>>  
>> base-commit: cd026e68fdbf88b9cc522b76c7a9d92c9a41f709
> 


