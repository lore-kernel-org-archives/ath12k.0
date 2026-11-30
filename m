Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0DCA606A31C
	for <ath12k@archiver.kernel.org>; Mon, 30 Nov 2026 18:53:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GCiiqu7z;
	dkim=pass (2048-bit key, unprotected) header.d=raw-iq.com header.i=@raw-iq.com header.a=rsa-sha256 header.s=protonmail header.b=E+GPfwgT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Subject:Cc:From:To:Date:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Usn3/mjygCXf0AXJpov8gI3ucFOC9MgCZt7JoTBfcaI=; b=GCiiqu7zAYYGADuKKUTMPRA9rP
	IuTRG+Cq8EDqGcAUF0tpWYZthNL9K/8SykcHYf/UOgCrgtBdPtdbhJevOQl5fE9GOGWFHc66y/tVr
	jg+5z+SOm/CQhftgyzOzyK92xEboIrr3eySMjHpYwCE8+Necwy5I7u7ay8RUzEQn5bGqf/ymbYApY
	BTmFjPeemN+y8dSGaCC6Ue8aZUJyzd/kgCuUCG0SwMpB6J7F/WEQYZrtsaHV7DCxfqEOvp3fq1DAW
	4UPjmjACVh1K9vH/ULi32yji3pBzZj3cxLjr2BOsJlIQKSmnAvRNWeSVPpVOMJwHDX0BW74UF72On
	SmbWcqNw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY6VP-00000005hdR-2wbf;
	Mon, 30 Nov 2026 18:53:39 +0000
Received: from mail-4398.protonmail.ch ([185.70.43.98])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY6VM-00000005hcE-15r7
	for ath12k@lists.infradead.org;
	Mon, 30 Nov 2026 18:53:38 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=raw-iq.com;
	s=protonmail; t=1796064812; x=1796324012;
	bh=Usn3/mjygCXf0AXJpov8gI3ucFOC9MgCZt7JoTBfcaI=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=E+GPfwgTEZKBt4c0gzFWOX0B7NiJqgtOuxU+n2jM1Y4b5TAULUGlwssV4HRnZUm9W
	 QYhYJBB+GXVErpaAL+/4g//zyPtnYkvjNHy61Luy5hpD0/H/hEClm+l1MKEil3vu+9
	 CkVbFEh9nfLb4Mz5HG5KV0EEpgqx99B8xkrzpxTMpSA3PNORo4AtAAF3W7zsVjjHQ5
	 zkg24RBqbFqIdpnBpbfVdwA1QSB5b/MfxIFHo9oGdeeyA93k8AB6V/F7PNAgnD4MAz
	 DVCC5NBkJ9p2rr5c5Nk8k8OJ5+V2UhsNIwD3Uj2keDrLE9fjFI/h44OcJx6v0zYuYS
	 Wn/F8RgKcRrgQ==
Date: Mon, 30 Nov 2026 18:53:26 +0000
To: "ath12k@lists.infradead.org" <ath12k@lists.infradead.org>
From: Raw-IQ <raw-iq@raw-iq.com>
Cc: Baochen Qiang <baochen.qiang@oss.qualcomm.com>, Jeff Johnson <jjohnson@kernel.org>
Subject: Re: ath12k: board-2.bin entries for 12 QCC2072 and WCN7850 cards
Message-ID: <gBmR5y2F3Yq_RS_OAuo4qHeVhOzPpoxTpb74YNSuEtsYmWih3FT52_vvmXt0dZqtCJ_2u8qPMezY-u7AbkW-37PkQtS_fvvrYxX79HakE6A=@raw-iq.com>
Feedback-ID: 236038039:user:proton
X-Pm-Message-ID: 40dcab01f05e572fe300043b3c47e14bb9789705
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Bad-Reply: 'Re:' in Subject but no References or In-Reply-To headers
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_105337_064415_61724C17 
X-CRM114-Status: UNSURE (   6.38  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.8 (-)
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
X-Spam-Status: No, score=-4.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FROM_FMBLA_NEWDOM14,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In-Reply-To: <aaec7985-3e18-4c42-9359-a8eefe56729f@oss.qualcomm.com>

On 11/5/2026 11:39 AM, Baochen Qiang wrote:
> Yeah, I remember this report and I saw the same VID:DID pair, but still w=
ant to know other
> details to make sure nothing is missed.

Hi Baochen,

Just a heads up that AI drafted this message for me.=20

The ASUS Zenbook A14 (UX3407NA, Snapdragon X2 Elite) has the same
card, subsystem 105b:e14f, and also comes up without Wi-Fi. Its
board ID and variant may differ from the A16's, so here are its logs
from a stock Ubuntu install (kernel 7.3.0-31-qcom-x1e, linux-firmware
20260915):

  0004:01:00.0 Network controller [0280]: Qualcomm Technologies, Inc QCC207=
2 Wi-Fi 7(802.11be) 320MHz [FastConnect C7700] [17cb:1112] (rev 01)
          Subsystem: Foxconn International, Inc. Device [105b:e14f]
          Device tree node: /sys/firmware/devicetree/base/soc@0/pcie@1bf000=
0/pcie@0/wifi@0
          Kernel driver in use: ath12k_wifi7_pci
=C3=B7
  ath12k_wifi7_pci 0004:01:00.0: Wi-Fi 7 Hardware name: qcc2072 hw1.0
  ath12k_wifi7_pci 0004:01:00.0: chip_id 0x21 chip_family 0x4 board_id 0xff=
 soc_id 0x40292100
  ath12k_wifi7_pci 0004:01:00.0: fw_version 0x100581de fw_build_timestamp 2=
024-09-11 23:52 fw_build_id QC_IMAGE_VERSION_STRING=3DWLAN.COL.1.0.c2-00277=
-QCACOLSWPL_V1_TO_SILICONZ-1
  ath12k_wifi7_pci 0004:01:00.0: failed to fetch board data for bus=3Dpci,v=
endor=3D17cb,device=3D1112,subsystem-vendor=3D105b,subsystem-device=3De14f,=
qmi-chip-id=3D33,qmi-board-id=3D255,variant=3DUX3407Q from ath12k/QCC2072/h=
w1.0/board-2.bin
  ath12k_wifi7_pci 0004:01:00.0: failed to fetch board data for bus=3Dpci,v=
endor=3D17cb,device=3D1112,subsystem-vendor=3D105b,subsystem-device=3De14f,=
qmi-chip-id=3D33,qmi-board-id=3D255 from ath12k/QCC2072/hw1.0/board-2.bin
  ath12k_wifi7_pci 0004:01:00.0: failed to fetch board.bin from QCC2072/hw1=
.0
  ath12k_wifi7_pci 0004:01:00.0: qmi failed to load bdf:
  ath12k_wifi7_pci 0004:01:00.0: qmi failed to load board data file:-2

The variant UX3407Q is not in the device tree, so it comes from the
firmware's SMBIOS table. On this laptop the
Windows driver (qcwlancol8480 00685.13804.00110.00000) uses
bdwlan_qcc2072_1p0_ncm820A.elf. With that file added to board-2.bin
under the names above, Wi-Fi works on a 7.4-rc4 kernel.

I can test a board-2.bin on the A14 and send more logs if needed.







