Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2579606A31D
	for <ath12k@archiver.kernel.org>; Thu, 10 Dec 2026 19:08:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Oae0gjZ/;
	dkim=pass (2048-bit key, unprotected) header.d=candelatech.com header.i=@candelatech.com header.a=rsa-sha256 header.s=selector-2026-11-03-0 header.b=GLJaunN6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Subject:From:To:MIME-Version:Date:Message-ID:Reply-To:Cc:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=IzO+W0Cb0/gsLNGo2CgfdtezJcjmENmBHp6JbAkeQP4=; b=Oae0gjZ/8NjxgeCyk67gWxVk2X
	Sg7/JpTWhCPT+7miG9CMiCYXe+c42KcIEXRuEteHPuNxj3qooOeA0d9iuYvXaaigDi3Vql51STiij
	CAt8+1sPfM9w4RUjdJp+yrxJ7QXrNSDUJWPWRXNIPZjnDT9LQgtt3IsOV7Np0xnAqDrzGYMgDwPCh
	yCEwY9jWQqfAa1Yaa4YCDRrswagyW4iVr+2q4aHPIRojVUecpgUtuvZDG05ssm0km1zOSAor4bbJu
	rtMzHMiDgd+QbJ/c52Kr/rfrQY8xZ4jdlbGA4HwbqeHDBIXlfBfCC4v9H8s5ke9JShJAvjWs/3Q5C
	EUqmkuqQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbjUl-0000000GMm7-0gws;
	Thu, 10 Dec 2026 19:07:59 +0000
Received: from dispatch1-us1.ppe-hosted.com ([148.163.129.48])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbjUh-0000000GMlV-3Icd
	for ath12k@lists.infradead.org;
	Thu, 10 Dec 2026 19:07:57 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=candelatech.com;
 h=content-transfer-encoding:content-transfer-encoding:content-type:content-type:date:date:from:from:message-id:message-id:mime-version:mime-version:subject:subject:to:to;
 s=selector-2026-11-03-0; bh=IzO+W0Cb0/gsLNGo2CgfdtezJcjmENmBHp6JbAkeQP4=;
 b=GLJaunN6o894SzG3Yreboq4q+afLmv277xUtRNZFKioNSOSEBD/vVvfzZiejZOzMzcFSGgEG0G7UqyEcb/fGHLITv3SQeXJATK7eBz2/5Nv4XysqwmjQdRsArR853s7yQYpMiq3AGPsKaljhZJlSVJv1gTAVJgn1R9bz41MVyxQPyf3qUkre0w4YPBI0oWoqxeHhnpnY5oqHN2npsNeDGPFID8x2UOuU9ZErr9fbwmBKl/XvJ47AHuJSn8rfBRMW3Dq9zgyzWHUypyUC1kH9e5HXvANbbx4O7PdH1oTYr6A05paOcVaAG2np4sVw/+t07QhkJmGkXe8Y3LsY9Thryg==
X-Virus-Scanned: Proofpoint Essentials engine
Received: from mail.candelatech.com (mail5.candelatech.com [208.74.158.165])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mx1-us1.ppe-hosted.com (PPE Hosted ESMTP Server) with ESMTPS id 11D2B180086
	for <ath12k@lists.infradead.org>; Thu, 10 Dec 2026 19:07:54 +0000 (UTC)
Received: from [192.168.100.159] (firewall.candelatech.com [50.251.239.81])
	by mail.candelatech.com (Postfix) with ESMTPSA id A077260372
	for <ath12k@lists.infradead.org>; Thu, 10 Dec 2026 11:07:53 -0800 (PST)
Message-ID: <b9f6a65a-022c-a013-6e66-f6216e19fcfb@candelatech.com>
Date: Thu, 10 Dec 2026 11:07:53 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:102.0) Gecko/20100101
 Thunderbird/102.15.1
Content-Language: en-US
To: "ath12k@lists.infradead.org" <ath12k@lists.infradead.org>
From: Ben Greear <greearb@candelatech.com>
Subject: Incorrect MAC address in Compex WLTE7000E6 QCN9274
Organization: Candela Technologies
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-MDID: 1796929674-6YhClsPFLoF1
X-PPE-STACK: {"stack":"us5"}
X-MDID-O: us5;ut7;1796929674;6YhClsPFLoF1;<greearb@candelatech.com>;5bad664179c033c86d3002bbc8bae2aa
X-PPE-TRUSTED: V=1;DIR=OUT;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_110755_857072_768C47D0 
X-CRM114-Status: UNSURE (   8.01  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-8.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

I am seeing random MAC addresses on the 6ghz Compex WLTE7000E6
NIC.  The E5 and E2 variants seem to work properly.

The E6 NIC is using board-file ID 4

Anyone else seeing similar or have ideas for how to fix?

Some MAC specific logging is below, with the patched method shown
at the bottom.  The 0000:13:00.0 device is the problem one.

root@ct527-e867:/home/lanforge# dmesg|grep rdy
[66218.050433] ath12k_wifi7_pci 0000:0e:00.0: wmi-rdy-parse, tag-ready-event mac 04:f0:21:cd:3c:1f
[66218.050442] ath12k_wifi7_pci 0000:0e:00.0: wmi-rdy-parse, fixed-struct num-mac-addr: 1  num_radios: 1
[66218.050450] ath12k_wifi7_pci 0000:0e:00.0: wmi-rdy-parse, fixed-struct, first mac 04:f0:21:cd:3c:1f
[66219.268701] ath12k_wifi7_pci 0000:11:00.0: wmi-rdy-parse, tag-ready-event mac 04:f0:21:cd:ce:18
[66219.268703] ath12k_wifi7_pci 0000:11:00.0: wmi-rdy-parse, fixed-struct num-mac-addr: 1  num_radios: 1
[66219.268704] ath12k_wifi7_pci 0000:11:00.0: wmi-rdy-parse, fixed-struct, first mac 04:f0:21:cd:ce:18
[66220.647522] ath12k_wifi7_pci 0000:13:00.0: wmi-rdy-parse, tag-ready-event mac 00:03:7f:12:19:19
[66220.647524] ath12k_wifi7_pci 0000:13:00.0: wmi-rdy-parse, fixed-struct num-mac-addr: 1  num_radios: 1
[66220.647525] ath12k_wifi7_pci 0000:13:00.0: wmi-rdy-parse, fixed-struct, first mac 00:03:7f:12:2b:07

static int ath12k_wmi_rdy_parse(struct ath12k_base *ab, u16 tag, u16 len,
				const void *ptr, void *data)
{
	struct ath12k_wmi_rdy_parse *rdy_parse = data;
	struct wmi_ready_event fixed_param;
	struct ath12k_wmi_mac_addr_params *addr_list;
	struct ath12k_pdev *pdev;
	u32 num_mac_addr;
	int i;

	switch (tag) {
	case WMI_TAG_READY_EVENT:
		memset(&fixed_param, 0, sizeof(fixed_param));
		memcpy(&fixed_param, (struct wmi_ready_event *)ptr,
		       min_t(u16, sizeof(fixed_param), len));
		ab->wlan_init_status = le32_to_cpu(fixed_param.ready_event_min.status);
		rdy_parse->num_extra_mac_addr =
			le32_to_cpu(fixed_param.ready_event_min.num_extra_mac_addr);

		ether_addr_copy(ab->mac_addr,
				fixed_param.ready_event_min.mac_addr.addr);
		ab->pktlog_defs_checksum = le32_to_cpu(fixed_param.pktlog_defs_checksum);
		ab->wmi_ready = true;
		ath12k_dbg(ab, ATH12K_DBG_WMI, "wmi-rdy-parse, tag-ready-event mac %pM\n",
			   ab->mac_addr);
		break;
	case WMI_TAG_ARRAY_FIXED_STRUCT:
		addr_list = (struct ath12k_wmi_mac_addr_params *)ptr;
		num_mac_addr = rdy_parse->num_extra_mac_addr;

		ath12k_dbg(ab, ATH12K_DBG_WMI, "wmi-rdy-parse, fixed-struct num-mac-addr: %d  num_radios: %d\n",
			   num_mac_addr, ab->num_radios);

		if (!(ab->num_radios > 1 && num_mac_addr >= ab->num_radios)) {
			if (num_mac_addr > 0)
				ath12k_dbg(ab, ATH12K_DBG_WMI, "wmi-rdy-parse, fixed-struct, first mac %pM\n",
					   addr_list[0].addr);
			break;
		}

		for (i = 0; i < ab->num_radios; i++) {
			pdev = &ab->pdevs[i];
			ether_addr_copy(pdev->mac_addr, addr_list[i].addr);
			ath12k_dbg(ab, ATH12K_DBG_WMI, "wmi-rdy-parse, pdev[%d] mac %pM\n",
				   i, pdev->mac_addr);
		}
		ab->pdevs_macaddr_valid = true;
		break;
	default:
		break;
	}

	return 0;
}

Thanks,
Ben

-- 
Ben Greear <greearb@candelatech.com>
Candela Technologies Inc  http://www.candelatech.com


