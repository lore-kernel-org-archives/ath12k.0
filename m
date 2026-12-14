Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C05F8606A338
	for <ath12k@archiver.kernel.org>; Mon, 14 Dec 2026 22:35:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FegjfQcm;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WU04iSdP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iYbVKDpU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/h/+y04x9BJi1n7HCyi4/BeWmCvQjzb6FlusIcGWiWs=; b=FegjfQcm8LGqS/
	DcuoIR7rPtkJd/m05/vMZM1O9bGAzluMQ8NoizapVuc98Oklno+bvSxyCPWyUj0PGuG5li43iPV4A
	xYhcn1QtCHcvtfbfLVVSxSUSvchLReuEZgeulekN/mrVhYDVlIEt+SakA/l2ZuEqG74D12/Ri7tPm
	h0KeQADr5zy1UhgTveAkL0tEkFUs9PhH4JjiM0GxT6vqWslYBEdgV+xP7CoICJzdif1KqeItqLnT9
	ITq/lmEI9YsHpGC3hEAtUGyb/GTL1Jd8yqQ3giZarSduDDyVCZItYt6wSL53DWkk9GWn8VXBXFkuo
	wbOYFZ5E/PHEEEY/Og0Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdEdL-000000094Pj-2Eql;
	Mon, 14 Dec 2026 22:35:03 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdEdI-000000094OP-3mvD
	for ath12k@lists.infradead.org;
	Mon, 14 Dec 2026 22:35:02 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEK931t349253
	for <ath12k@lists.infradead.org>; Mon, 14 Dec 2026 22:34:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/h/+y04x9BJi1n7HCyi4/BeWmCvQjzb6FlusIcGWiWs=; b=WU04iSdPGM8wQsvV
	nOjLqR3z0zkHWz+sL2ZvcQf8ZuUDR9f9ckbpt6Fpk9Ik1uXC3ipPlPmAYAqMZHUw
	W3BQArDzzz9PU0aGZjtam/qf4xj+RTTafVxrOIvz+xzNYi5kJIuiAtqLiFoFzvVz
	nzPeO6MQQFejt0QuPBYb9RApDx2cbuc1u6qyob2/3mmurODxGkJAHeKz2Ep02qsA
	DjlKBuULONIYXplVQK8MgTOWa0ywkleE4DHUIGdp30ABKweUdw9s2sMAest9SWCU
	NgVZgcKZVrFMjKIRGqLja77U5BL1V0krTin/v09JWTQsjuLQVD8RSvC9iOz2j41M
	UaIEOw==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf1ktqja-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Mon, 14 Dec 2026 22:34:59 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-386a65fca25so71736eec.0
        for <ath12k@lists.infradead.org>; Mon, 14 Dec 2026 14:34:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797287699; x=1797892499; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/h/+y04x9BJi1n7HCyi4/BeWmCvQjzb6FlusIcGWiWs=;
        b=iYbVKDpULrHx1BQ7Wqwr22txdA8LDqRbflvuYWZJbLMh36dWVQSv6Urkogg1M8qybh
         YCfOnobxUOxy/bxb9LPgrzrCdI1v9IhLKIecZZuyBnWqrYMNB9nhemVBzzgUAAQW6+zW
         IswH2UJSTPVnipzZC1avuFjAqWQ/IqYaMDYJ3N1RqdFUHSTNesSE3RpnPRCLx121KT58
         ma6CWQA2nCOMqrMDqjlosCS8TisrdG5DQgANchgAMAyKT77lFZaXuDNXD0Y6OikR6o4P
         btH7c6SCp5yqGgZE42QJMAmvJzgoRVDktnDh6AszuoJwsawKMsvZndIQwx5KY4REI03O
         RYVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797287699; x=1797892499;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/h/+y04x9BJi1n7HCyi4/BeWmCvQjzb6FlusIcGWiWs=;
        b=eiywqpxNmPWHp9VeFQf9HRBSss8mmIXTQIW4wZkcDaPugNIEH4pyyX+UPTMYGS8sF/
         BnYvmeYQFNq3XXiRnY8gPS1L2CQbP7/SIESEc4JQMSj98rNL6lqyQSKSdVwvcUnlg+dy
         RXdIl/ccmA+fEUWNqLxKxuMQ7fjOBbVRBbIzsrfA/k1/mH4chtsE0cokUCR6tWyjZMK2
         zLD4spMnCN1QFQcdX4c45/UXGoe9xq74s8dPp5rrMO6Vi7dWHrE63H4JitF7Pni4Pv4b
         XQksWuhnchg9DTaSq9bfmhwkMVzwbuELcYPMvCySvedtISWvKH4/oGlR2t4DKISdiOJs
         8oag==
X-Forwarded-Encrypted: i=1; AL+hErGbAXNC9vYfxN0gMf+z+KrAZFgQ17D1gHGgi4dZsIjjlMbwAPfVzpAMh26MNlHU56sdXWKUdyI=@lists.infradead.org
X-Gm-Message-State: AB4q+uEPvLsMNDloiLmmaaY8I1cEze1C5489wAgp84zl6/P7QIAZz2OV
	zI6+R2/HtjROoOnc8V07SF8f0ekXL9iC9Shkgu2+zEzFF6cXKjjKPwbb8pf2lc1kp9VczCYdL95
	Ihw9kmmb4fDYLMsmL/kKtj9lLHVLRYkrJnOIC6UWX6JPqCmfurryPl1DigPfxkGaq
X-Gm-Gg: AZFdTZdCMvoAF7r37SmN072hDaC9OPwFMNDLaHl9OYJQ3STfLZkivOFIalECrMGu8ur
	i729arMQLYkli4XZyvhM2HJUq4Kua7BoHtvzsFS2ANb/9nSfgL9mII/vVxvJQ2eAsoZH4WzoT80
	jhV/w9ljLHAN1UEXsdxlAw/p0L/l7HCCrUgGBuKFVooOEAAqub4ifH4DdHXUISBXuayWv/f6jp0
	2stuul4oVeiOBb0iC7eqz6S3OXG/IlklLNEAbd+dAvHF7g50l+nErrLIDcwZleaXq02UJ7z8WKV
	c+gHrUmtGP+Bje8hQAnAR0e0G5+KJF0XBwChPQrQY20gaqIoy+w3OUJ+XbpUp2LlgTwAonedali
	Ts3ONZHvKTwwsernNhN/Itu6LUQYhBme3nzp6qT+ZVrl+dui4dno7n/yHLSHIf5NPbKmVoPUeQ1
	7Sj6j4KZM+PfuE4RbPrUJumDDUswfxz9dnNSxT3Q==
X-Received: by 2002:a05:7300:a986:b0:376:13e5:e8fe with SMTP id 5a478bee46e88-389fc804f60mr7772773eec.3.1797287698305;
        Mon, 14 Dec 2026 14:34:58 -0800 (PST)
X-Received: by 2002:a05:7300:a986:b0:376:13e5:e8fe with SMTP id 5a478bee46e88-389fc804f60mr7772736eec.3.1797287697706;
        Mon, 14 Dec 2026 14:34:57 -0800 (PST)
Received: from hu-jjohnson-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622138eabsm23123674c88.7.2026.12.14.14.34.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 14:34:57 -0800 (PST)
From: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
To: Jeff Johnson <jjohnson@kernel.org>, Birk Skyum <birk.skyum@pm.me>
Cc: Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>,
        linux-wireless@vger.kernel.org, ath12k@lists.infradead.org,
        linux-kernel@vger.kernel.org
In-Reply-To: <20261020213505.31624-1-birk.skyum@pm.me>
References: <20261020213505.31624-1-birk.skyum@pm.me>
Subject: Re: [PATCH] wifi: ath12k: don't count a vdev restart as a started
 vdev
Message-Id: <179728769698.2353443.8354700009598576068.b4-ty@b4>
Date: Mon, 14 Dec 2026 14:34:56 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA4OSBTYWx0ZWRfXyzbC6rEfXfmX
 5kFumD7p0DotJO6ILo55b1uQiS0pdPAXHEaTRt6SMkMIt7B0ALfAAJnvTsAwSudZE4768vClBWT
 50UHFmyjPvsROFrbtGcVrsZYNlmEuH1sASZ5bFKADey2luB8w774fMA5lklriqzawGtls8co8fS
 iGIvtjYVhfDJ+b9duD9dEdeLQsTmS42yHonKounGerAFDvCeIOVeQwGuU9nGAPSD4zhcx+GjfIM
 Z5ixh6BaUe1FzqLKAu9XGmVVzRyLccCEUT0Ls/bGh/94UKElumGqs0bfhgrlMb+cWSmO4u0yjnv
 mD4kHgUz//Zp8BkeKQZET99xqk1osaXIVD26Ufph9tCFHxT8tZ5nDZIGomPqr/yEsIf7DpwcZq8
 05Qq1DBTXYmOYzz1ll5l1mo+Iz6iOQ+PldNy2rSpDurmKcfH3tnkSQbHKxSxTJNxVLfjpX2Yno7
 DktiB2KPfx6BPKdWCpg==
X-Authority-Analysis: v=2.4 cv=VpS2kO2n c=1 sm=1 tr=0 ts=6b206f13 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=AvS-BJ-634zMWPtAJKoA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-GUID: RqH0UlHwsklrhQY-3eKXBy_R9VXu0RQn
X-Proofpoint-ORIG-GUID: RqH0UlHwsklrhQY-3eKXBy_R9VXu0RQn
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA4OSBTYWx0ZWRfX+OqRXj3MCsVx
 FmPQZljBD4ExCCu3JRAzSTN901eo+9iJsk1ApX5bOHfMdjnOx3OZ6ndpOmASgXXFsKaw9zlnk0E
 n1Yp+aZ1pQaYuUypylaEA1c2dThF0eQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 impostorscore=0 malwarescore=0 bulkscore=0
 phishscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140089
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_143501_072188_6D3A4F57 
X-CRM114-Status: UNSURE (   9.46  )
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


On Tue, 20 Oct 2026 21:35:09 +0000, Birk Skyum wrote:
> ath12k_mac_vdev_start_restart() increments ar->num_started_vdevs for a
> restart as well as for a start. A restart is not paired with a stop, so
> each one leaves the count one too high until the driver is restarted.
> ath12k_mac_update_vif_chan() restarts every vdev that is up when its
> channel context changes, for example when the AP changes the bandwidth
> of the link.
> 
> [...]

Applied, thanks!

[1/1] wifi: ath12k: don't count a vdev restart as a started vdev
      commit: 07bef03ac183424011014ae0186214326d68f415

Best regards,
-- 
Jeff Johnson <jeff.johnson@oss.qualcomm.com>


