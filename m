Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A447A606A322
	for <ath12k@archiver.kernel.org>; Fri,  4 Dec 2026 21:15:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WvjPCaWT;
	dkim=pass (2048-bit key, unprotected) header.d=candelatech.com header.i=@candelatech.com header.a=rsa-sha256 header.s=selector-2026-11-03-0 header.b=KXg/Q3nh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Subject:From:To:MIME-Version:Date:Message-ID:Reply-To:Cc:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=UFbXWrEFoCsAso8+l6YmrWH/1fKDw3rSq+y23HwtJHA=; b=WvjPCaWTklJqRnpzNG2ZenEbpv
	9K57qsxh5rrCRC9aASn4aruVaYpVRC/OWK0d9qVVVbj1gBpN0UCZO3zHj2vFqhE5yTkLEYX0XY9nl
	I5xwK7X0JY+R0W7+JG7/GTWUyNlXSfNQV5ahlFrOL7I+OBppAHkVkHFyIObVB325VwHj1L3uAxGd8
	9LZLZGx/Zrw8CxhRYy8Enqf0xkc4coPDhDUhwBOHF8cUNoFzb+VTacTB4+10dPmRwuLjzQU9r/i4T
	Islp3g2jXwhvABDlIUwx2VtIGqqhzp1vyHxTeTgbCE/OfLclI6mdglc5RDcMEhjFhsJtyZccavns4
	/hiMmnvw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZacN-00000001Vwf-48Hn;
	Fri, 04 Dec 2026 21:14:59 +0000
Received: from dispatch1-us1.ppe-hosted.com ([67.231.154.164])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZacD-00000001Vuu-3plW
	for ath12k@lists.infradead.org;
	Fri, 04 Dec 2026 21:14:58 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=candelatech.com;
 h=content-transfer-encoding:content-transfer-encoding:content-type:content-type:date:date:from:from:message-id:message-id:mime-version:mime-version:subject:subject:to:to;
 s=selector-2026-11-03-0; bh=UFbXWrEFoCsAso8+l6YmrWH/1fKDw3rSq+y23HwtJHA=;
 b=KXg/Q3nhoMjn8Xhs3+wSRg88jCpiUpEPvOAElLoKdq5ogBhFhbYYC2L1gGx6KGN/G+E9JbK2OZRFhDqx1QgS/mO8R5zDhI+Y6I2vVrHoqL3+GZJdDv60YTeGq/BgZO+pezCkevqiKpoBbSrkVWvPa+HlxmsjB4A76qJXmwEdLm2SqrXUAO/41CCCzMB9eXDyoF946yxbL6OnBbbb1xgHhF3E6l4PEkrgnW8smgAW84n2ANHhSNTklCXENVW9qktuA9J+hIu3k/A4ufZaXGw9RqQ0a1XWzE3izIei+4E2t7Bc50NTACGfXJuQMmYd/1JRKV0j1hFIW/ztHJkjTlK2Lg==
X-Virus-Scanned: Proofpoint Essentials engine
Received: from mail.candelatech.com (mail5.candelatech.com [208.74.158.165])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mx1-us1.ppe-hosted.com (PPE Hosted ESMTP Server) with ESMTPS id 50B77B0005C
	for <ath12k@lists.infradead.org>; Fri,  4 Dec 2026 21:14:47 +0000 (UTC)
Received: from [192.168.100.159] (firewall.candelatech.com [50.251.239.81])
	by mail.candelatech.com (Postfix) with ESMTPSA id 958FA6034A
	for <ath12k@lists.infradead.org>; Fri,  4 Dec 2026 13:14:46 -0800 (PST)
Message-ID: <05794dca-42cd-ece3-5322-6d9f6f323f36@candelatech.com>
Date: Fri, 4 Dec 2026 13:14:46 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:102.0) Gecko/20100101
 Thunderbird/102.15.1
To: ath12k@lists.infradead.org
Content-Language: en-US
From: Ben Greear <greearb@candelatech.com>
Subject: Compex qcn9274 NIC won't load in 7.4.0-rc3-wt-ath+, x86-64 arch
Organization: Candela Technologies
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-MDID: 1796418888-L6oJCHGnzP8W
X-PPE-STACK: {"stack":"us5"}
X-MDID-O: us5;at1;1796418888;L6oJCHGnzP8W;<greearb@candelatech.com>;5bad664179c033c86d3002bbc8bae2aa
X-PPE-TRUSTED: V=1;DIR=OUT;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_131450_726259_F2EBA94A 
X-CRM114-Status: UNSURE (   6.75  )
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
X-Spam-Status: No, score=-7.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

I'm trying to bring up an ath12k wifi-7 radio in an x86-64 PC (Fedora 43 OS, but doubt
that matters).  The radio is from Compex, chipset qcn9274, a 2.4GHz only 4x4 MIMO m.2
NIC.

I'm trying the ath-next tree from a few days ago, no local modifications.

The driver will not load.  Any suggestions based on these errors below?  I'll
be happy to provide extra debugging if anyone has suggestions.

root@ct527-e867:~# dmesg|grep ath12
[    9.747705] ath12k_wifi7_pci 0000:0f:00.0: BAR 0 [mem 0x82000000-0x821fffff 64bit]: assigned
[    9.747722] ath12k_wifi7_pci 0000:0f:00.0: enabling device (0000 -> 0002)
[    9.747751] ath12k_wifi7_pci 0000:0f:00.0: Wi-Fi 7 Hardware name: qcn9274 hw2.0
[    9.747860] ath12k_wifi7_pci 0000:0f:00.0: MSI vectors: 16
[   10.528635] ath12k_wifi7_pci 0000:0f:00.0: qmi dma allocation failed (29360128 B type 1), will try later with small size
[   10.536659] ath12k_wifi7_pci 0000:0f:00.0: memory type 10 not supported
[   10.542039] ath12k_wifi7_pci 0000:0f:00.0: chip_id 0x0 chip_family 0xb board_id 0x1 soc_id 0x401a2200
[   10.542041] ath12k_wifi7_pci 0000:0f:00.0: fw_version 0x150c0673 fw_build_timestamp 2025-04-24 15:13 fw_build_id 
QC_IMAGE_VERSION_STRING=WLAN.WBE.1.5-01651-QCAHKSWPL_SILICONZ-1
[   12.565502] ath12k_wifi7_pci 0000:0f:00.0: HTC Service WMI MAC1 connect request failed: 0x1)
[   12.565510] ath12k_wifi7_pci 0000:0f:00.0: failed to connect to WMI CONTROL service status: -71
[   12.566461] ath12k_wifi7_pci 0000:0f:00.0: Invalid module id 2
[   12.566467] ath12k_wifi7_pci 0000:0f:00.0: failed to parse tlv -22
[   12.980067] ath12k_wifi7_pci 0000:0f:00.0: ignore reset dev flags 0x4212
[   17.899810] ath12k_wifi7_pci 0000:0f:00.0: failed to receive wmi unified ready event: -110
[   17.900074] ath12k_wifi7_pci 0000:0f:00.0: failed to start core: -110
[   17.901547] ath12k_wifi7_pci 0000:0f:00.0: qmi failed to send mode request, mode: 4, err = -5
[   17.901549] ath12k_wifi7_pci 0000:0f:00.0: qmi failed to send wlan mode off
root@ct527-e867:~# cat /proc/cmdline
BOOT_IMAGE=/ct7.4.0-rc3-wt-ath+.img root=/dev/mapper/ctvg-lv_root ro resume=UUID=4919ae69-6b7b-4289-a967-4b4c7f4fec20 rd.lvm.lv=ctvg/lv_root 
rd.lvm.lv=ctvg/lv_swap fsck.mode=force fsck.repair=yes biosdevname=0 intel_iommu=off pci=pcie_bus_safe audit=0 selinux=0 console=tty0 console=ttyS0,115200n8 
mitigations=off cma=128M pci=noaer

Thanks,
Ben

-- 
Ben Greear <greearb@candelatech.com>
Candela Technologies Inc  http://www.candelatech.com


