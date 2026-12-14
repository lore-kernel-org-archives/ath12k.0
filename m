Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16B37606A32C
	for <ath12k@archiver.kernel.org>; Mon, 14 Dec 2026 17:11:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=G4osk8xF;
	dkim=pass (2048-bit key) header.d=candelatech.com header.i=@candelatech.com header.a=rsa-sha256 header.s=selector-2026-11-03-0 header.b=dCOkRRp8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=m+d2MlWYOeEdcr/Z+UQfOIZJCxAliez79EwYwopdkYc=; b=G4osk8xFRC7Yyz
	/JTiBtsgT35iGIJaAH3yMLEHSCc45jAbX7u+8AS6Q6juMk55sK1oiIjtsGviX70q3309+aSD3E67e
	YYcQxQAthHHVWf0bE9HXFBqWVN0ORKLYnGW79Hc7GIavhSbAYs5t4cMvKePyO6Y6aRg/x1xd2Iv5Z
	1fILdj+5eBDWa/NCjLt/af43e10MZCpx6ipP3pC154+6NhrNMnlL0zQf/qQMOXlOKhJnHtaqhieqC
	DHWyHpD9b7mWE5s2JPvpTPDa0rLjAY/2y2pTx1gD0IxKEYa2JDFdxsNZjNdHC9KCR2SGhVHRuznQx
	5N0xcTH/prZsVixj77AA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd9aO-00000008LQG-3BP8;
	Mon, 14 Dec 2026 17:11:40 +0000
Received: from dispatch1-us1.ppe-hosted.com ([67.231.154.184])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd9aM-00000008LPq-0slB
	for ath12k@lists.infradead.org;
	Mon, 14 Dec 2026 17:11:39 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=candelatech.com;
 h=cc:cc:content-transfer-encoding:content-transfer-encoding:content-type:content-type:date:date:from:from:in-reply-to:in-reply-to:message-id:message-id:mime-version:mime-version:references:references:subject:subject:to:to;
 s=selector-2026-11-03-0; bh=m+d2MlWYOeEdcr/Z+UQfOIZJCxAliez79EwYwopdkYc=;
 b=dCOkRRp8vOKB2vXX/FQgeXSoJyuqfufuTZoRG/gzbbiEEQonkCpmpiDVyUDs5DJzINwUytfO5YgfGYpoSw9+zIfjhu85eDxjFbh+CuhTeCMw/AFeoAUlE+jXkSnLqY3obnPE+Mtzv1MsXGQonfhaWVtz8hTP4YsSA0ERgmyGeoZJWboWa57F7nOrS6wJk5VwlEWXMQhYyiPQ7E4h3VVMxVHHrPdNbsESg29SRA7ZAUc9xCX+lmb7ewoh57wDXUSSpiIbjiA7mTUJ9YOVb64HO/SNcsYEKRbiAa2r8ii0vCwitepgE3XKl5Uoh53M0ISdYlhTeR0GZ96woMyt6VFQLQ==
X-Virus-Scanned: Proofpoint Essentials engine
Received: from mail.candelatech.com (mail5.candelatech.com [208.74.158.165])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mx1-us1.ppe-hosted.com (PPE Hosted ESMTP Server) with ESMTPS id 2B5F48C006C;
	Mon, 14 Dec 2026 17:11:36 +0000 (UTC)
Received: from [192.168.100.159] (firewall.candelatech.com [50.251.239.81])
	by mail.candelatech.com (Postfix) with ESMTPSA id 6A05C60311;
	Mon, 14 Dec 2026 09:11:35 -0800 (PST)
Message-ID: <5c25f905-4e55-0fa6-f2fb-0b8c2647ec79@candelatech.com>
Date: Mon, 14 Dec 2026 09:11:35 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:102.0) Gecko/20100101
 Thunderbird/102.15.1
Subject: Re: [PATCH] wifi: ath12k: fix QCN9274 single-band radios ep_count
Content-Language: en-US
To: Raj Kumar Bhagat <raj.bhagat@oss.qualcomm.com>,
 linux-wireless@vger.kernel.org
Cc: ath12k@lists.infradead.org, Prashant Gupta <pgupta@hindutool.com>
References: <20261206221724.2333229-1-greearb@candelatech.com>
 <bc88616a-046a-4d68-969d-8472c83111b4@oss.qualcomm.com>
From: Ben Greear <greearb@candelatech.com>
Organization: Candela Technologies
In-Reply-To: <bc88616a-046a-4d68-969d-8472c83111b4@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-MDID: 1797268296-G6K7LKfCOPbx
X-PPE-STACK: {"stack":"us5"}
X-MDID-O: us5;at1;1797268296;G6K7LKfCOPbx;<greearb@candelatech.com>;87e9a371e9269eb252ab113ae7b90743
X-PPE-TRUSTED: V=1;DIR=OUT;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_091138_318161_B37343A1 
X-CRM114-Status: GOOD (  23.14  )
X-Spam-Score: -3.8 (---)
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,NICE_REPLY_A,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/14/26 01:30, Raj Kumar Bhagat wrote:
> On 07-12-2026 03:47, greearb@candelatech.com wrote:
>> From: Ben Greear <greearb@candelatech.com>
>>
>> QCN9274 single-band radios (such as Compex WLTE7000E2/5/6)
>> have only a single endpoint, and radio instance will fail
>> to load if it tries and fails to load the additional endpoints.
> 
> We have the single-band QCN9274, we see the below error log, but no
> boot-up failure. The device (with one endpoint) works as expected.
> 
> If you also see the err0or log and device works after that, update the
> commit message accordingly.
> 
> [   45.618584] ath12k_wifi7_pci 0003:01:00.0: HTC Service WMI MAC1 connect request failed: 0x1)
> [   45.618625] ath12k_wifi7_pci 0003:01:00.0: failed to connect to WMI CONTROL service status: -71

I think someone else posted a similar patch, and maybe it was better
approach.  I do not actually understand this driver well yet, but the patch I posted
*did* fix the problem for me.

>> Limit to single endpoint in this case.
>>
>> Tested-on: Compex WLTE7000E2/5/6 with QCN9274 chipset, x86-64
> 
> The correct format for Tested-on tag is:
> <device> <hw version> <BUS> <FW version used>
> 
> Example,
> QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1

Thanks, I'll use this going forward.

>> Signed-off-by: Prashant Gupta <pgupta@hindutool.com>
>> Signed-off-by: Ben Greear <greearb@candelatech.com>
>> ---
>>   drivers/net/wireless/ath/ath12k/htc.c | 7 +++++++
>>   1 file changed, 7 insertions(+)
>>
>> NOTE:  Prashant did the hard work on this.
>> I do not have any non pcie based qca wifi-7 radios to test on.
>>
>> diff --git a/drivers/net/wireless/ath/ath12k/htc.c b/drivers/net/wireless/ath/ath12k/htc.c
>> index a9241d290534..e57c1d181382 100644
>> --- a/drivers/net/wireless/ath/ath12k/htc.c
>> +++ b/drivers/net/wireless/ath/ath12k/htc.c
>> @@ -775,6 +775,13 @@ int ath12k_htc_init(struct ath12k_base *ab)
>>           break;
>>       default:
>>           htc->wmi_ep_count = ab->hw_params->max_radios;
>> +        /* QCN9274 single-band radios need to cap to
>> +         * the fw reported count.
>> +         */
>> +        if (ab->qmi.num_radios != U8_MAX &&
>> +            ab->qmi.num_radios >= 1 &&
>> +            ab->qmi.num_radios < htc->wmi_ep_count)
>> +            htc->wmi_ep_count = ab->qmi.num_radios;
> 
> Do we need the last condition check?
> First two condition looks sufficient to me:
> if (ab->qmi.num_radios != U8_MAX &&
>      ab->qmi.num_radios > 0)

Maybe so.  At this point, I am assuming the other patch series that
fixed this will be accepted, but if you think I should re-test and re-spin
this patch, I'm happy to do so.

Thanks,
Ben

> 
> 

-- 
Ben Greear <greearb@candelatech.com>
Candela Technologies Inc  http://www.candelatech.com



