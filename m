Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CEDF606A31F
	for <ath12k@archiver.kernel.org>; Sat, 26 Dec 2026 20:51:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TU9V5Fh7;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=VfXi11XV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Content-Type:References:In-Reply-To:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=BPZaIJ7VNQaF+axmilPQnZ3YKsO0sdb5uaMzHqb7hSw=; b=TU9V5Fh7Y8/wwl
	pxUUNhsdIQtJoFGhv/iLmD6i0Im7UGs9y0H5LPHlR54v2NU8x2rdvGFh8FQCDRoitAt4Zw+MEauSd
	BIarNCHdgW6J5U1rQi/89b2PGZMED7NutM9XVpB6B7tmSllurs9KFQRGoW9aQ/Ig1/EmRlzoU+UrT
	ekH/jJBxKXWfPW7hgSpDFPne+k7sKp63OSwYfSB3P3L/LuD0qFsrJRGv1B8/8cxw6+/GgZdmBsE3G
	USTLdVLjGwBAQdwfD/wKssc1k+K7OC36GnOco91EkrGykLizibaJwxYGL2zG8dIXpWDulPGb74l0I
	72g63vfgugfvEHPN3cPQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhYk3-00000000D0A-2Fb9;
	Sat, 26 Dec 2026 20:51:51 +0000
Received: from mail-ed1-x52c.google.com ([2a00:1450:4864:20::52c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhYk1-00000000CzV-1dCY
	for ath12k@lists.infradead.org;
	Sat, 26 Dec 2026 20:51:50 +0000
Received: by mail-ed1-x52c.google.com with SMTP id 4fb4d7f45d1cf-6b547d6c07bso4600566a12.1
        for <ath12k@lists.infradead.org>; Sat, 26 Dec 2026 12:51:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798318307; x=1798923107; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:content-type
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BPZaIJ7VNQaF+axmilPQnZ3YKsO0sdb5uaMzHqb7hSw=;
        b=VfXi11XVEmm8JIwWqSYy4EhYN0rt+68ts4rwBmax2wYnRGU3xD4sNlHf+NbKTHZLK8
         j+VHqjZPQmsKC83PQtfKfyhQlf9RqcJVzdVpVzXzb/tSl0++fHVZi/lHfSDJdtSmhhwo
         IAa7A9w9OFEW1mOkG1+rV8466wlosUyohC4fZNDTmoONdblSuvAb8/LFa4z0S3Tm15fJ
         AW0YXlkQ322y+Pf4u5IUwMUgj7FxZ13PCtoc/TfFerGoj24X1/S6QK4SvOJyqS5ueXso
         CTaS1JdyD05pc16SrBS0s71crmF0t8l1Q1oyiT92X77JA6mqKhwd9f2zfB1ONg4f9omB
         18fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798318307; x=1798923107;
        h=content-transfer-encoding:mime-version:message-id:date:content-type
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BPZaIJ7VNQaF+axmilPQnZ3YKsO0sdb5uaMzHqb7hSw=;
        b=kh3aDiBrB5xUcEEYKeMqvQpqB/1LrS6vW+NCl7aAziX9W18ICLhPDHC70d01fLl/RS
         RbHbqVlMLbY2fPivgVGWRme4jYaNOqgdsK1hjM7Qa56XJk2Z13VkEsuekGIXjhMne9IW
         zYXTdv7DjH023QOeDJHxaiM8ZTKCdWlncoxaptCSccxsUuRLV6C1s9tmaoLk1EOjMnba
         pZXV+6umgqJ6ZhEoyXpCXpFfyhUynylWueGh0/mdkpRNvXwFOWRFBmDKq/dBCemya1d2
         Bus8yWqFzbed+In6S1x7sj8QEkwJdzKztM8bq02f8ozlHWaPIlC8Bi5pobh1+Hv6pkTh
         5WLw==
X-Forwarded-Encrypted: i=1; AL+hErHO9CV2BB34XdbY8XrlleI3J2ZvW3U8dWrWVLt01hgYUmemky61KIUpPcHfkFHk+VU4GMSKMjo=@lists.infradead.org
X-Gm-Message-State: AB4q+uFInIw5lZsOL2OUCoubzuhkg6D8K+5crRqy14YPXlwbAE66v4R7
	UKrpiKpscr3MMWuJCafmCm+RzVNscKYyHqPdaegdZbT+KnTNg0M8nfDa/fpKs02WAg==
X-Gm-Gg: AZFdTZf6GiulU2wkl4Y5vSVvXJJXurNtFrIAfgAL4gIehMBzhSokbL3Hi13rK64SjKi
	XgUwy04bEmA70TSHhtLYxmpZWgZpbHx+2rYflcsbgxJBbSa7AGWqXedYfI7Yk3b3kstfmjEioCZ
	1xtwGGBmmLGR3rgOWRxGl5c0xfoJIsEEggQKV91oBJnH/U6zoJM7wvK4CuP0Hh+E9Uip/ZJKccx
	SNTWYSXFHEy5q7Rne2C3qHzwAv3CIerGfwoLnOBHRsua3ksNUzwDLDiN1sUVwETQm3mRnqUUmey
	eXCbaeei012Zd3VMPTGMLRbl658PF/gHpPBykwDfgrkdoXYDkRoG5e/MLj+Suc6iUogyud/4tsI
	yJU/zRt1PKRUISbbA8QX121YZmVze4lGbeSqf2wnlKM7t/629lY/fiD8sRKtfTZ5GE/eFnPboXE
	5vj5797bkPBoP6DWsSXDtSjkixNXm/zHqSNxqU8HBqZ91mJ+YMgyYJlt4+lbRUKqFqCDVx9+MTh
	+zBNXimbDaU4P+LKokU5Lgrgy8d0ghVT/mMn/61m0fFkz5ItIi+NenHq9R8roT+R900bybMZiMU
	hPuZmCzgjqkTDHmmfcPBUav7/QI51qy4c++eoNdhMuO0z3HBLy0q+yw8xndu/JWgae4ZEndCKWj
	LqMiB6IZQQ9oNdvZc2wBkexnuhEC3GvqGnMPmi2MIHJEUje/nVDc5hyROKgqhS/LUO7eq4caDL4
	Fs42OBd/+M5q+IPJT0De9RBCxmC+szIsAfXNDE8NrswJFE1GTvM3r8sSwmd6PoXD+kFbr8jsMLJ
	KbxYO08uqTp8d8tdWwSlAW8X7PDf3k5IiCTSpuZvSh7rwLgxF6qxSfqvvfZW60pdOCuXCAWOEnf
	+cGBDkOjhXsGSGca0Y4nxl2DEMc3ab85yMpMCrS5h7JmLb9OalBofgOvWTVmAxyQ7zLfYNM6F3o
	=
X-Received: by 2002:a05:6402:241a:b0:6c7:2194:ce60 with SMTP id 4fb4d7f45d1cf-6d30055a900mr7888932a12.45.1798318307538;
        Sat, 26 Dec 2026 12:51:47 -0800 (PST)
Received: from [127.0.1.1] (p200300f247324800dea632fffe500eda.dip0.t-ipconnect.de. [2003:f2:4732:4800:dea6:32ff:fe50:eda])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d1c41a565bsm4936076a12.21.2026.12.26.12.51.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 12:51:46 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org, ath12k@lists.infradead.org, linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH ath-next v2 0/2] wifi: ath11k, ath12k: request firmware-2.bin directly
In-Reply-To: <20261114222058.184034-1-julius@bairaktaris.de>
References: <20261114222058.184034-1-julius@bairaktaris.de>
Content-Type: text/plain; charset=UTF-8
Date: Sat, 26 Dec 2026 21:51:45 +0100
Message-ID: <20261224-13-1211600-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_125149_461159_2FD2E21F 
X-CRM114-Status: UNSURE (   4.64  )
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 14 Nov 2026 23:20:56 +0100, Julius Bairaktaris wrote:
> ath11k and ath12k request the optional firmware-2.bin with [...]

I withdraw this series. Too many of my patches are pending, and I do not
plan to send this one again.

Julius

