Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48DC5606A332
	for <ath12k@archiver.kernel.org>; Tue,  1 Dec 2026 00:49:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Hx3moeqN;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iFEwQNNk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BfMAyK4v
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:To:
	From:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=hPB64dza/ZR6sZUbAM0UZou10FfT6URpnV9Zz8p8/OI=; b=Hx3moeqNzU6Hzm
	GPA9F6Oip6FXp76nzWgc66TE17zglLUMD0T1mX623tH6Yj/jlgcojtnGDZCAR0rgSIlK0dX7y7HKY
	9QzmnSlJfiD+VOY/u2imU1viOGTIH3VuBMvO4K/V3ZHg+/mvOGttivpKkCZm5+IAMDBIruCh9EtcC
	Bq0Mg1Np8yWKIZq5QHqnrV+cSjOMDmhlAc3zjw7iGuGzwhp7nTSNKCrBiqXUuxnqihH85mKbioR5l
	Y+Hi5j/zIhYsEkrAwmohHiTnnlA+RoRpRtWJkSEQ29u1Tzd362UDzCtzOJAis5jzZwbXNQ8d0L9oo
	1UrKhb7n05y3uRbIt4EQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYC48-000000069AO-0Vc9;
	Tue, 01 Dec 2026 00:49:52 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYC45-0000000699X-2pV2
	for ath12k@lists.infradead.org;
	Tue, 01 Dec 2026 00:49:50 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B10Wp4G164528
	for <ath12k@lists.infradead.org>; Tue, 1 Dec 2026 00:49:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hPB64dza/ZR6sZUbAM0UZou10FfT6URpnV9Zz8p8/OI=; b=iFEwQNNk9i1vp1ci
	/8L93gWMN9YpxE/qVTLAK0ekhKzJHKI3xrk6n0FdTxaa7SbGYTmuZO2XX3wgHBYW
	dGVzkfS5VnT56RjQCfrX/92RjY7K/Qmx71muXlIadHW9U1xw6NscuxzJ6pvECoId
	pvvIo44PlEckLRyzcXTZJMB7R10zAFLEE9n1MRsHZP3i+iq4gDpgChEhWDMB3/4S
	vTDQvrQPTIveMs0Xfj/4uwsiEkfBKCn7lY8dGOPSyaCvSCx04LUF8cT1r9nDVMje
	CDYshb8NNAG8SDjhyibw/K0bX1gcl1KbSAlF277RiS7RtVCFO0Y/mgJKXo7/fN91
	SGVuDw==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j96c0ufy3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Tue, 01 Dec 2026 00:49:48 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-3854627c1c8so14311424eec.1
        for <ath12k@lists.infradead.org>; Mon, 30 Nov 2026 16:49:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796086187; x=1796690987; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hPB64dza/ZR6sZUbAM0UZou10FfT6URpnV9Zz8p8/OI=;
        b=BfMAyK4vUtevH7S4gtlooWEUYN1l5tQ6CgYFB5ujk4gNAo6mc8VnIG6iPWXqWEiUMr
         KQuJjIPQ7qaWyU1b7Bw/j6tp8QY+U+NEveLDPVumm/7r7hxcqyDrVTQpbUb6rYIyQOEk
         eodtQO4KjY4rBQbj2Dp4fWGw2WYLhF9oYOWONoYkCJWusyoatWD1GdW93ubojE0+Ulsw
         KSTSCWzCTWgE4A/PIssJCaBXGELxPZo+L2seqkFGQg18tGPEipE3/AKsoysBt2lqp2GS
         Nkr4cMtYmxSPWLVbNxPK8CR1+oWOBVo7zDq9P1PL4ky/Qf1Ut+7pMkCPDQzDd/FZUVv9
         0u3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796086187; x=1796690987;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:to:from:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hPB64dza/ZR6sZUbAM0UZou10FfT6URpnV9Zz8p8/OI=;
        b=yUsbvC1ursSfLxNNErICcbN9QuFsIGUB8jdzGjpN5rv66MJGy1kDXiD9bH8NLLZqfn
         OpyrxIhLSvl2CmK5K4j5FPqKnnYomzfn5BfWcmDBzB2ppN3YGSzJOWEEqMgW8NqGmxTm
         51LefQBuu/ytgX0413fFVysZY+zImnlgulyKfuSvS4IHtDLvYl9hWthf0fUkcXkk1j+n
         mJ2uJokPOneRcCUvRMXe7MOSjiklh4qOR3PDTnSmgpy5uHAL+fOHta5PGKPN+m9411U2
         mq3y7mtIQDwwp5Ks/GTSC9CeiCMo+2PhTa146BigtGNO03pr4S0rpmzA3vQwkiH3sAQJ
         Oomw==
X-Gm-Message-State: APuU4Z/uNq6+VEPDS/qB4Va5Rsr/YfrxgK6rexLKIYbZ1bkQHV64mbn8
	HMF5o+fCXsUm93Y2p9zlIheBUB7H7Yc6fjBUP56ZKCeivk2MX8k4RJNsLzUYGgnHwdM4VHdJlok
	e+S8NTIYq31p6m7wVbtaRwzuPuuL0RyMzbfCxm5TaLvOGmfsEKPJc6C4hbgqHq2VZ
X-Gm-Gg: AZFdTZf4vleOZToXTmFrK+WYhSPlLQ0EdUsJDXuMVht5nFDap97aSY9AGHW2/E8/gOH
	+dxgLCgXV4h0y13M0Lzdz3DhNQgy6Ia3wI5+qeTE5o4cDLbqyOozrTYJIxaxlltLJ1mAAaJy2JU
	TODFAh7//UkRMMEkoKdyXLlHoM8l0Nms2h9JUaX/CQEXCAVti0TSl54VBXUm3S7MVvtiirsKQqV
	RAdNPzXHNLLudPdtFmUgRG2JBx8wq+TEoHpeZVZssMRkqiSq3Enk0ikkhBakRo0CWu5IAprXxHz
	NcGEmlPS972Wbq4gYlGy/YXsM9lGbTYGjvt4cgsaJ6jb/jmS14ELY6F5zsZwvnVIn5NOtQy/SPI
	XuUO/PiTBTqSwuxJqveV2H5N3B4svDVNBgkmJj1x5+kQ3OCne7JrFJYSrmLj95p7Ie3vzVUfaAp
	AcxJGy/B0TG4RMU+QC0jeO61a4YjY=
X-Received: by 2002:a05:693c:8843:b0:386:b526:251e with SMTP id 5a478bee46e88-386b52637c1mr23049814eec.10.1796086187216;
        Mon, 30 Nov 2026 16:49:47 -0800 (PST)
X-Received: by 2002:a05:693c:8843:b0:386:b526:251e with SMTP id 5a478bee46e88-386b52637c1mr23049789eec.10.1796086186552;
        Mon, 30 Nov 2026 16:49:46 -0800 (PST)
Received: from hu-jjohnson-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385666e96bdsm96292198eec.7.2026.11.30.16.49.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 16:49:46 -0800 (PST)
From: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
To: ath12k@lists.infradead.org,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
In-Reply-To: <20261119-mail-v1-1-ff43ca04517f@oss.qualcomm.com>
References: <20261119-mail-v1-1-ff43ca04517f@oss.qualcomm.com>
Subject: Re: [PATCH] .mailmap: add entries for Nihal Kumar Gupta
Message-Id: <179608618579.2256147.11362734583220882572.b4-ty@b4>
Date: Mon, 30 Nov 2026 16:49:45 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0
X-Proofpoint-GUID: A-xSheuiExxmV3dmgA82X1wS_vq6X6qw
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAwMiBTYWx0ZWRfX4zoys3Rywf3d
 1qLJ8uQ0cJA5pk3Z03WomNkXa6J549ZqGdeiv7RqVK+0bBUNec0VLXzKxPo3CU6JV9tMXxtOhka
 Sd3WANLjGd049jDMvvr6oiCeHISJCH4=
X-Authority-Analysis: v=2.4 cv=OvnaWC/t c=1 sm=1 tr=0 ts=6b0e19ac cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=Pd3uSvNeWqC4U80ZRpEA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAwMiBTYWx0ZWRfX4pGfdIX5Rjka
 BMbQ+iMoDLvWWpwxTLfsXrJOl2EfXz/gjF0bea9JdmHaP8EqvSA0fr/j055LypRkqCYS345iH2m
 BnL39vbYwwstM7x0AKKIZ1DtqNjXInOD1B6xwZH4uxxO8AFLn23ogfi546Mv9rCjtyjHvKnbdqy
 DMI7nIFBA43B1qx66ero3IkMcLHs7qgZMNhI0u5lIY1Z1I0MLPE94mxbLexC+Irdh3MXpUnh+kY
 lLKnjVp3+64pAd0bJmkhdJV4Nmc9LtT5Gb37wUFt9B8o1aBsUQvQg1kerFJXNxjoDw5NXRW753t
 a9Mr1hSyV3ctSBxAAJOCAOjADFr9sLMWfLO3dgIDTTBouiYF8b8hgFvaeaCxKDaAp0HZmes4oF9
 RTZFMmkvuZwtp0p+XjZicwAKZaD8tjXT8DqBI2OoNcwx0jO90wtNiKPSExZ+tzwedrMne1S7unB
 G+a7tCIW2KdGS/FpEyg==
X-Proofpoint-ORIG-GUID: A-xSheuiExxmV3dmgA82X1wS_vq6X6qw
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 malwarescore=0 clxscore=1015 suspectscore=0
 lowpriorityscore=0 adultscore=0 impostorscore=0 spamscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010002
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_164949_834599_FAA263C5 
X-CRM114-Status: UNSURE (   6.17  )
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Thu, 19 Nov 2026 16:27:26 +0530, Nihal Kumar Gupta wrote:
> Map my previous e-mail address to the current one.

Applied, thanks!

[1/1] .mailmap: add entries for Nihal Kumar Gupta
      commit: 8547acef14c6630e1e229e6efb9b7ff0328dfa7f

Best regards,
-- 
Jeff Johnson <jeff.johnson@oss.qualcomm.com>


