Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5663606A31D
	for <ath12k@archiver.kernel.org>; Thu, 17 Dec 2026 03:31:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MDlbipFo;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gi2ka4Nk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=c1N3kWT2LXj5Jgkfq6uaGBX9Hq69NzhCudNN6bzAeVA=; b=MDlbipFoh49eatekd2JJnBnztf
	lIyYN413gwUquhIhrBnlyfg/EZv+QiW+86fbD8/yXBn5NNf/hx9MdhALLPZZ4WoaftA8A1/rvW6cj
	Ju3KljYildYDtvdJ3Cm2dM5abGP5H/Fd3B1xnfUho/+4I/8V5oiZDdFkzoMW4z3qZrmIhiCZJ0Kke
	rreela1UZ/hvn06QchpasQXzqosiyrUndeW0hMlrHK8KqBfYziIo9ByXzAwLfGDFuPcPuLaWSfQG9
	vsxPtXDe/kp1TiE2EuFw/FsAT362C2V2Xv6kddeNCL1uoHbbgjO/S/mde/HVLbmcO21P4ALfMWBle
	gIABSfrg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe2D6-0000000FdIW-1Zs9;
	Thu, 17 Dec 2026 03:31:16 +0000
Received: from mgamail.intel.com ([192.198.163.14])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe2Cy-0000000FdI0-2mB1
	for ath12k@lists.infradead.org;
	Thu, 17 Dec 2026 03:31:12 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797478269; x=1829014269;
  h=date:from:to:cc:subject:message-id;
  bh=c1N3kWT2LXj5Jgkfq6uaGBX9Hq69NzhCudNN6bzAeVA=;
  b=gi2ka4NkvMDceOYfIRQujZpvlWFcR+2F3dX+1Ze+djXd9IM91t5bSbhK
   6q7WII3ay5D7LdPzWZvxR+6QXkzMw54wJHQjGjKGNY3s2m1tUFErRWcBu
   pDMYOsSqW2qb31J5yRhL2gJVfxDGct/vFRDbTD/6jfbMJX9Qq3kml4ish
   vObFMl+ihlzsZSAeZ8RAGaCa76gQjqBVjXzUOCLK+N1/4mxIHUtK4xrsF
   FIuTH33U6++/kxCi+52LGtHL+aHloZhEW/A0IkBLgEi3x0Oh9BFupyKsX
   iqVL8OmYHPrVbPEvaZjWfvv13nD+dkTHR7h1xe960jhmokQq2hAkcT+BZ
   g==;
X-CSE-ConnectionGUID: 7cKvFnhoS76s25fRdg+7Kg==
X-CSE-MsgGUID: bOdhOY/VR4O3McYSwsY/qg==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6558434"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6558434"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 19:31:07 -0800
X-CSE-ConnectionGUID: iCWySS90QdmeMxSsneSYBg==
X-CSE-MsgGUID: YvExThImQuiTkhtyCoBkQw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17713644"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by orviesa001.jf.intel.com with ESMTP; 16 Dec 2026 19:31:06 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xe2Cs-00000000MHX-2qkj;
	Thu, 17 Dec 2026 03:31:02 +0000
Date: Thu, 17 Dec 2026 11:30:24 +0800
From: kernel test robot <lkp@intel.com>
To: Johannes Berg <johannes.berg@intel.com>
Cc: Jeff Johnson <jjohnson@kernel.org>, ath12k@lists.infradead.org
Subject: [ath:ath-next] BUILD SUCCESS
 6c17058df51333bde765894cdb421862187d8c9d
Message-ID: <20261217113024.nlPKiVbU-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_193110_461267_3E6A6C96 
X-CRM114-Status: UNSURE (   3.40  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -5.7 (-----)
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/ath/ath.git ath-next
branch HEAD: 6c17058df51333bde765894cdb421862187d8c9d  wifi: mac80211: allow EMA beacon retrieval without MBSSID elements

elapsed time: 1716m

configs tested: 861
configs skipped: 66

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                          defconfig    gcc-16.2.0
alpha           randconfig-2000-20261215    gcc-13.5.0
alpha           randconfig-2000-20261216    gcc-10.5.0
alpha           randconfig-2001-20261215    gcc-13.5.0
alpha           randconfig-2001-20261216    gcc-10.5.0
alpha           randconfig-2200-20261215    gcc-13.5.0 smatch
alpha           randconfig-2200-20261216    gcc-14.4.0 smatch
alpha           randconfig-2200-20261217    gcc-15.3.0 smatch
alpha          randconfig-r2101-20261216    gcc-16.2.0 cocci
alpha          randconfig-r2105-20261216    gcc-16.2.0 cocci
alpha          randconfig-r2106-20261215    clang-19   cocci
alpha          randconfig-r2106-20261215    gcc-8.5.0  cocci
alpha          randconfig-r2106-20261216    gcc-11.5.0 cocci
alpha          randconfig-r2106-20261216    gcc-9.5.0  cocci
alpha          randconfig-r2110-20261216    clang-24   cocci
alpha          randconfig-r2110-20261216    gcc-11.5.0 cocci
alpha          randconfig-r2111-20261216    gcc-9.5.0  cocci
alpha          randconfig-r2302-20261216    clang-24   sparse
alpha          randconfig-r2303-20261216    gcc-8.5.0  sparse
alpha          randconfig-r2304-20261215    gcc-13.5.0 sparse
alpha          randconfig-r2304-20261216    clang-24   sparse
alpha          randconfig-r2305-20261215    clang-23   sparse
alpha          randconfig-r2305-20261215    gcc-13     sparse
alpha          randconfig-r2305-20261216    gcc-8.5.0  sparse
alpha          randconfig-r2309-20261215    gcc-15.3.0 sparse
alpha          randconfig-r2310-20261215    clang-23   sparse
arc                         alldefconfig    gcc-16.2.0
arc                     axs101_defconfig    clang-21
arc                            defconfig    gcc-16.2.0
arc                nsimosci_hs_defconfig    gcc-16.2.0
arc             randconfig-2000-20261215    gcc-13.5.0
arc             randconfig-2000-20261216    gcc-14.4.0
arc             randconfig-2001-20261215    gcc-13.5.0
arc             randconfig-2001-20261216    gcc-14.4.0
arc             randconfig-2002-20261215    gcc-13.5.0
arc             randconfig-2002-20261216    gcc-14.4.0
arc             randconfig-2003-20261215    gcc-13.5.0
arc             randconfig-2003-20261216    gcc-14.4.0
arc             randconfig-2004-20261215    gcc-13.5.0
arc             randconfig-2004-20261216    gcc-14.4.0
arc             randconfig-2005-20261215    gcc-13.5.0
arc             randconfig-2005-20261216    gcc-14.4.0
arc             randconfig-2006-20261215    clang-17
arc             randconfig-2006-20261216    clang-17
arc             randconfig-2007-20261215    clang-17
arc             randconfig-2007-20261216    clang-17
arc             randconfig-2200-20261215    gcc-9.5.0  smatch
arc             randconfig-2200-20261216    gcc-10.5.0 smatch
arc            randconfig-r2100-20261216    gcc-12     cocci
arc            randconfig-r2100-20261216    gcc-8.5.0  cocci
arc            randconfig-r2101-20261216    gcc-8.5.0  cocci
arc            randconfig-r2102-20261215    clang-24   cocci
arc            randconfig-r2106-20261216    gcc-13.5.0 cocci
arc            randconfig-r2108-20261215    gcc-9.5.0  cocci
arc            randconfig-r2110-20261215    clang-21   cocci
arc            randconfig-r2110-20261216    gcc-8.5.0  cocci
arc            randconfig-r2110-20261216    gcc-9.5.0  cocci
arc            randconfig-r2111-20261215    clang-19   cocci
arc            randconfig-r2111-20261215    clang-21   cocci
arc            randconfig-r2301-20261215    gcc-12.5.0 sparse
arc            randconfig-r2301-20261216    gcc-8.5.0  sparse
arc            randconfig-r2303-20261216    gcc-11.5.0 sparse
arc            randconfig-r2306-20261216    gcc-8.5.0  sparse
arc            randconfig-r2309-20261215    clang-23   sparse
arc            randconfig-r2311-20261216    gcc-15.3.0 sparse
arc                      tb10x_defconfig    gcc-16.2.0
arc                   vdk_hs38_defconfig    clang-22
arc                   vdk_hs38_defconfig    gcc-16.2.0
arm                  aspeed_g5_defconfig    clang-24
arm                    assabet_defconfig    gcc-16.2.0
arm                            defconfig    gcc-16.2.0
arm                     exynos_defconfig    gcc-16.2.0
arm                 footbridge_defconfig    gcc-16.2.0
arm              milbeaut_m10v_defconfig    gcc-16.2.0
arm                       mmp2_defconfig    gcc-16.2.0
arm                   multi_v7_defconfig    gcc-16.2.0
arm                   mvebu_v5_defconfig    clang-17
arm                   mvebu_v7_defconfig    gcc-16.2.0
arm                        mxs_defconfig    clang-24
arm                        mxs_defconfig    gcc-16.2.0
arm                   neponset_defconfig    gcc-16.2.0
arm                  netwinder_defconfig    clang-22
arm                     pxa910_defconfig    gcc-16.2.0
arm             randconfig-2000-20261215    clang-24
arm             randconfig-2000-20261216    clang-21
arm             randconfig-2000-20261216    gcc-8.5.0
arm             randconfig-2001-20261215    clang-24
arm             randconfig-2001-20261216    clang-24
arm             randconfig-2001-20261216    gcc-8.5.0
arm             randconfig-2002-20261215    clang-24
arm             randconfig-2002-20261216    clang-24
arm             randconfig-2002-20261216    gcc-8.5.0
arm             randconfig-2003-20261215    clang-17
arm             randconfig-2003-20261216    clang-17
arm             randconfig-2004-20261215    clang-17
arm             randconfig-2004-20261216    clang-17
arm             randconfig-2005-20261215    clang-17
arm             randconfig-2005-20261216    clang-17
arm             randconfig-2006-20261215    clang-17
arm             randconfig-2006-20261216    clang-17
arm             randconfig-2200-20261215    clang-17   smatch
arm             randconfig-2200-20261216    gcc-16.2.0 smatch
arm            randconfig-r2101-20261216    gcc-12     cocci
arm            randconfig-r2103-20261216    gcc-16.2.0 cocci
arm            randconfig-r2104-20261216    gcc-16.2.0 cocci
arm            randconfig-r2106-20261216    clang-19   cocci
arm            randconfig-r2106-20261216    clang-24   cocci
arm            randconfig-r2107-20261215    clang-19   cocci
arm            randconfig-r2107-20261216    gcc-8.5.0  cocci
arm            randconfig-r2108-20261216    gcc-8.5.0  cocci
arm            randconfig-r2109-20261215    gcc-15.3.0 cocci
arm            randconfig-r2109-20261216    gcc-10.5.0 cocci
arm            randconfig-r2110-20261215    gcc-8.5.0  cocci
arm            randconfig-r2111-20261215    clang-24   cocci
arm            randconfig-r2111-20261216    gcc-13.5.0 cocci
arm            randconfig-r2300-20261215    gcc-12.5.0 sparse
arm            randconfig-r2300-20261215    gcc-13.5.0 sparse
arm            randconfig-r2300-20261216    clang-22   sparse
arm            randconfig-r2300-20261216    clang-24   sparse
arm            randconfig-r2300-20261216    gcc-13.5.0 sparse
arm            randconfig-r2301-20261216    clang-24   sparse
arm            randconfig-r2303-20261215    gcc-13.5.0 sparse
arm            randconfig-r2303-20261216    clang-24   sparse
arm            randconfig-r2306-20261215    gcc-16.2.0 sparse
arm            randconfig-r2307-20261216    gcc-15.3.0 sparse
arm            randconfig-r2308-20261215    clang-24   sparse
arm                   realview_defconfig    clang-21
arm                    s3c6400_defconfig    clang-17
arm                   spear3xx_defconfig    gcc-16.2.0
arm                      u8500_defconfig    gcc-16.2.0
arm64                          defconfig    gcc-16.2.0
arm64                          defconfig    gcc-16.2.0
arm64           randconfig-2000-20261215    clang-24
arm64           randconfig-2000-20261216    clang-22
arm64           randconfig-2000-20261216    gcc-8.5.0
arm64           randconfig-2001-20261215    clang-24
arm64           randconfig-2001-20261216    gcc-8.5.0
arm64           randconfig-2002-20261215    clang-24
arm64           randconfig-2002-20261216    clang-18
arm64           randconfig-2002-20261216    gcc-8.5.0
arm64           randconfig-2003-20261215    gcc-16.2.0
arm64           randconfig-2003-20261216    gcc-14.4.0
arm64           randconfig-2003-20261217    gcc-16.2.0
arm64           randconfig-2004-20261215    gcc-16.2.0
arm64           randconfig-2004-20261216    gcc-14.4.0
arm64           randconfig-2004-20261217    gcc-16.2.0
arm64           randconfig-2005-20261215    gcc-16.2.0
arm64           randconfig-2005-20261216    gcc-14.4.0
arm64           randconfig-2005-20261217    gcc-16.2.0
arm64           randconfig-2006-20261215    gcc-16.2.0
arm64           randconfig-2006-20261216    gcc-14.4.0
arm64           randconfig-2006-20261217    gcc-16.2.0
arm64           randconfig-2200-20261215    clang-21   smatch
arm64           randconfig-2200-20261216    gcc-13.5.0 smatch
arm64          randconfig-r2101-20261216    clang-20   cocci
arm64          randconfig-r2105-20261216    gcc-8.5.0  cocci
arm64          randconfig-r2107-20261215    gcc-10.5.0 cocci
arm64          randconfig-r2107-20261216    gcc-13.5.0 cocci
arm64          randconfig-r2108-20261215    gcc-15.3.0 cocci
arm64          randconfig-r2108-20261216    gcc-9.5.0  cocci
arm64          randconfig-r2110-20261216    gcc-10.5.0 cocci
arm64          randconfig-r2301-20261215    clang-21   sparse
arm64          randconfig-r2301-20261216    clang-22   sparse
arm64          randconfig-r2302-20261216    clang-24   sparse
arm64          randconfig-r2303-20261216    gcc-8.5.0  sparse
arm64          randconfig-r2304-20261216    gcc-11.5.0 sparse
arm64          randconfig-r2306-20261216    gcc-16.2.0 sparse
arm64          randconfig-r2310-20261216    gcc-16.2.0 sparse
csky                           defconfig    clang-22
csky                           defconfig    gcc-16.2.0
csky            randconfig-2000-20261215    gcc-15.3.0
csky            randconfig-2000-20261216    gcc-12.5.0
csky            randconfig-2001-20261215    gcc-15.3.0
csky            randconfig-2001-20261216    gcc-12.5.0
csky            randconfig-2002-20261215    gcc-16.2.0
csky            randconfig-2002-20261216    gcc-14.4.0
csky            randconfig-2002-20261217    gcc-16.2.0
csky            randconfig-2003-20261215    gcc-16.2.0
csky            randconfig-2003-20261216    gcc-14.4.0
csky            randconfig-2003-20261217    gcc-16.2.0
csky            randconfig-2200-20261215    gcc-9.5.0  smatch
csky            randconfig-2200-20261216    gcc-16.2.0 smatch
csky           randconfig-r2100-20261216    gcc-10.5.0 cocci
csky           randconfig-r2100-20261216    gcc-13.5.0 cocci
csky           randconfig-r2100-20261216    gcc-16.2.0 cocci
csky           randconfig-r2101-20261215    clang-19   cocci
csky           randconfig-r2103-20261216    gcc-16.2.0 cocci
csky           randconfig-r2104-20261216    gcc-13.5.0 cocci
csky           randconfig-r2105-20261215    clang-24   cocci
csky           randconfig-r2105-20261215    gcc-16.2.0 cocci
csky           randconfig-r2108-20261215    gcc-8.5.0  cocci
csky           randconfig-r2109-20261215    gcc-10.5.0 cocci
csky           randconfig-r2111-20261216    gcc-11.5.0 cocci
csky           randconfig-r2300-20261215    gcc-16.2.0 sparse
csky           randconfig-r2301-20261216    gcc-8.5.0  sparse
csky           randconfig-r2302-20261215    gcc-14.4.0 sparse
csky           randconfig-r2302-20261216    clang-24   sparse
csky           randconfig-r2303-20261215    clang-23   sparse
csky           randconfig-r2309-20261215    gcc-16.2.0 sparse
csky           randconfig-r2311-20261216    gcc-14.4.0 sparse
csky           randconfig-r2311-20261216    gcc-8.5.0  sparse
hexagon                        defconfig    gcc-16.2.0
hexagon         randconfig-2000-20261215    gcc-15.3.0
hexagon         randconfig-2000-20261216    gcc-12.5.0
hexagon         randconfig-2001-20261215    gcc-15.3.0
hexagon         randconfig-2001-20261216    gcc-12.5.0
hexagon         randconfig-2002-20261215    clang-17
hexagon         randconfig-2002-20261216    clang-24
hexagon         randconfig-2003-20261215    clang-17
hexagon         randconfig-2003-20261216    clang-24
hexagon         randconfig-2200-20261215    clang-24   smatch
hexagon         randconfig-2200-20261216    clang-24   smatch
hexagon        randconfig-r2102-20261216    gcc-12     cocci
hexagon        randconfig-r2104-20261215    clang-24   cocci
hexagon        randconfig-r2105-20261215    clang-24   cocci
hexagon        randconfig-r2106-20261216    clang-18   cocci
hexagon        randconfig-r2106-20261216    gcc-8.5.0  cocci
hexagon        randconfig-r2107-20261215    gcc-9.5.0  cocci
hexagon        randconfig-r2109-20261216    gcc-8.5.0  cocci
hexagon        randconfig-r2109-20261216    gcc-9.5.0  cocci
hexagon        randconfig-r2111-20261216    clang-19   cocci
hexagon        randconfig-r2300-20261216    clang-24   sparse
hexagon        randconfig-r2303-20261215    gcc-16.2.0 sparse
hexagon        randconfig-r2304-20261215    gcc-14.4.0 sparse
hexagon        randconfig-r2305-20261216    gcc-13.5.0 sparse
hexagon        randconfig-r2306-20261215    clang-23   sparse
hexagon        randconfig-r2306-20261215    gcc-15.3.0 sparse
hexagon        randconfig-r2310-20261215    gcc-16.2.0 sparse
hexagon        randconfig-r2310-20261216    gcc-15.3.0 sparse
hexagon        randconfig-r2311-20261215    clang-24   sparse
i386                           defconfig    gcc-16.2.0
i386            randconfig-2000-20261215    clang-23
i386            randconfig-2000-20261216    gcc-14
i386            randconfig-2001-20261215    clang-23
i386            randconfig-2001-20261216    gcc-14
i386            randconfig-2002-20261215    clang-23
i386            randconfig-2002-20261216    gcc-14
i386            randconfig-2003-20261215    clang-23
i386            randconfig-2003-20261216    gcc-14
i386            randconfig-2004-20261215    clang-23
i386            randconfig-2004-20261216    gcc-14
i386            randconfig-2005-20261215    clang-23
i386            randconfig-2005-20261216    gcc-14
i386            randconfig-2006-20261215    clang-23
i386            randconfig-2006-20261216    clang-23
i386            randconfig-2007-20261215    clang-23
i386            randconfig-2007-20261216    clang-23
i386            randconfig-2008-20261215    clang-23
i386            randconfig-2008-20261216    clang-23
i386            randconfig-2009-20261215    clang-23
i386            randconfig-2009-20261216    clang-23
i386            randconfig-2010-20261215    clang-23
i386            randconfig-2010-20261216    clang-23
i386            randconfig-2011-20261215    clang-23
i386            randconfig-2011-20261216    clang-23
i386            randconfig-2012-20261215    clang-23
i386            randconfig-2012-20261216    clang-23
i386            randconfig-2100-20261215    clang-23   cocci
i386            randconfig-2100-20261216    clang-23   cocci
i386            randconfig-2101-20261215    clang-23   cocci
i386            randconfig-2101-20261216    clang-23   cocci
i386            randconfig-2102-20261215    clang-23   cocci
i386            randconfig-2102-20261216    clang-23   cocci
i386            randconfig-2103-20261215    clang-23   cocci
i386            randconfig-2103-20261216    clang-23   cocci
i386            randconfig-2104-20261215    clang-23   cocci
i386            randconfig-2104-20261216    clang-23   cocci
i386            randconfig-2105-20261215    clang-23   cocci
i386            randconfig-2105-20261216    clang-23   cocci
i386            randconfig-2200-20261215    gcc-14     smatch
i386            randconfig-2200-20261216    gcc-14     smatch
i386            randconfig-2200-20261217    gcc-14     smatch
i386            randconfig-2300-20261215    clang-23   sparse
i386            randconfig-2300-20261216    gcc-14     sparse
i386            randconfig-2301-20261215    clang-23   sparse
i386            randconfig-2301-20261216    gcc-14     sparse
i386            randconfig-2302-20261215    clang-23   sparse
i386            randconfig-2302-20261216    gcc-14     sparse
i386           randconfig-r2100-20261215    gcc-16.2.0 cocci
i386           randconfig-r2103-20261216    gcc-12     cocci
i386           randconfig-r2104-20261215    gcc-13     cocci
i386           randconfig-r2104-20261216    gcc-10.5.0 cocci
i386           randconfig-r2106-20261215    gcc-9.5.0  cocci
i386           randconfig-r2108-20261215    clang-21   cocci
i386           randconfig-r2301-20261216    clang-24   sparse
i386           randconfig-r2303-20261216    clang-24   sparse
i386           randconfig-r2307-20261215    clang-23   sparse
i386           randconfig-r2307-20261216    gcc-15.3.0 sparse
i386           randconfig-r2309-20261215    clang-24   sparse
i386           randconfig-r2309-20261216    clang-23   sparse
i386           randconfig-r2310-20261215    clang-24   sparse
i386           randconfig-r2310-20261215    gcc-8.5.0  sparse
i386           randconfig-r2310-20261216    gcc-14.4.0 sparse
loongarch                   alldefconfig    clang-24
loongarch                      defconfig    clang-22
loongarch       randconfig-2000-20261215    gcc-9.5.0
loongarch       randconfig-2000-20261216    gcc-10.5.0
loongarch       randconfig-2001-20261215    gcc-9.5.0
loongarch       randconfig-2001-20261216    gcc-10.5.0
loongarch       randconfig-2002-20261215    clang-17
loongarch       randconfig-2002-20261216    clang-24
loongarch       randconfig-2003-20261215    clang-17
loongarch       randconfig-2003-20261216    clang-24
loongarch       randconfig-2200-20261215    clang-18   smatch
loongarch       randconfig-2200-20261216    gcc-13.5.0 smatch
loongarch       randconfig-2200-20261217    gcc-16.2.0 smatch
loongarch      randconfig-r2100-20261216    gcc-12     cocci
loongarch      randconfig-r2101-20261215    clang-24   cocci
loongarch      randconfig-r2102-20261215    clang-17   cocci
loongarch      randconfig-r2102-20261215    gcc-16.2.0 cocci
loongarch      randconfig-r2103-20261215    clang-24   cocci
loongarch      randconfig-r2109-20261215    clang-19   cocci
loongarch      randconfig-r2109-20261216    clang-24   cocci
loongarch      randconfig-r2111-20261216    clang-24   cocci
loongarch      randconfig-r2301-20261216    gcc-11.5.0 sparse
loongarch      randconfig-r2303-20261216    clang-22   sparse
loongarch      randconfig-r2303-20261216    gcc-13.5.0 sparse
loongarch      randconfig-r2305-20261216    clang-24   sparse
loongarch      randconfig-r2306-20261215    gcc-8.5.0  sparse
loongarch      randconfig-r2308-20261215    gcc-16.2.0 sparse
loongarch      randconfig-r2309-20261215    gcc-16.2.0 sparse
loongarch      randconfig-r2309-20261215    gcc-8.5.0  sparse
m68k                  bvme6000_defconfig    gcc-16.2.0
m68k                           defconfig    clang-22
m68k                  m5208evb_defconfig    gcc-16.2.0
m68k                     multi_defconfig    clang-22
m68k                       q40_defconfig    gcc-16.2.0
m68k            randconfig-2000-20261215    gcc-13.5.0
m68k            randconfig-2000-20261216    gcc-10.5.0
m68k            randconfig-2001-20261215    gcc-13.5.0
m68k            randconfig-2001-20261216    gcc-10.5.0
m68k            randconfig-2200-20261215    gcc-12.5.0 smatch
m68k            randconfig-2200-20261216    gcc-11.5.0 smatch
m68k           randconfig-r2102-20261215    clang-17   cocci
m68k           randconfig-r2102-20261215    clang-19   cocci
m68k           randconfig-r2103-20261215    clang-19   cocci
m68k           randconfig-r2103-20261216    clang-20   cocci
m68k           randconfig-r2107-20261216    clang-19   cocci
m68k           randconfig-r2302-20261215    gcc-13.5.0 sparse
m68k           randconfig-r2303-20261215    gcc-13     sparse
m68k           randconfig-r2306-20261215    gcc-16.2.0 sparse
m68k                     sun3x_defconfig    gcc-16.2.0
microblaze                  alldefconfig    gcc-16.2.0
microblaze                     defconfig    clang-22
microblaze      randconfig-2000-20261215    gcc-13.5.0
microblaze      randconfig-2000-20261216    gcc-10.5.0
microblaze      randconfig-2001-20261215    gcc-13.5.0
microblaze      randconfig-2001-20261216    gcc-10.5.0
microblaze      randconfig-2200-20261215    gcc-8.5.0  smatch
microblaze      randconfig-2200-20261216    gcc-8.5.0  smatch
microblaze     randconfig-r2100-20261215    clang-24   cocci
microblaze     randconfig-r2101-20261215    clang-17   cocci
microblaze     randconfig-r2101-20261215    clang-24   cocci
microblaze     randconfig-r2101-20261215    gcc-16.2.0 cocci
microblaze     randconfig-r2103-20261216    gcc-10.5.0 cocci
microblaze     randconfig-r2107-20261215    gcc-8.5.0  cocci
microblaze     randconfig-r2110-20261215    clang-19   cocci
microblaze     randconfig-r2111-20261216    gcc-8.5.0  cocci
microblaze     randconfig-r2300-20261215    gcc-13     sparse
microblaze     randconfig-r2304-20261216    gcc-13.5.0 sparse
microblaze     randconfig-r2307-20261216    gcc-16.2.0 sparse
microblaze     randconfig-r2308-20261215    gcc-16.2.0 sparse
microblaze     randconfig-r2309-20261216    gcc-15.3.0 sparse
microblaze     randconfig-r2311-20261216    gcc-15.3.0 sparse
microblaze     randconfig-r2311-20261216    gcc-16.2.0 sparse
mips                     ath25_defconfig    gcc-16.2.0
mips                   bcm63xx_defconfig    clang-21
mips                    cobalt_defconfig    gcc-16.2.0
mips                cu1000-neo_defconfig    clang-24
mips                    db1xxx_defconfig    gcc-16.2.0
mips             decstation_64_defconfig    gcc-16.2.0
mips                      gcw0_defconfig    gcc-16.2.0
mips                       gpr_defconfig    clang-21
mips                       gpr_defconfig    gcc-16.2.0
mips                      ip32_defconfig    clang-24
mips                      ip32_defconfig    gcc-16.2.0
mips                      jazz_defconfig    gcc-16.2.0
mips             maltasmvp_eva_defconfig    clang-24
mips                      mtx1_defconfig    gcc-16.2.0
mips            randconfig-2000-20261215    gcc-8.5.0
mips            randconfig-2000-20261216    clang-24
mips            randconfig-2001-20261215    gcc-8.5.0
mips            randconfig-2001-20261216    clang-24
mips            randconfig-2002-20261215    gcc-8.5.0
mips            randconfig-2002-20261216    clang-24
mips            randconfig-2200-20261215    clang-17   smatch
mips            randconfig-2200-20261216    clang-23   smatch
mips            randconfig-2200-20261217    clang-24   smatch
mips           randconfig-r2100-20261215    clang-24   cocci
mips           randconfig-r2101-20261216    gcc-13.5.0 cocci
mips           randconfig-r2103-20261215    clang-17   cocci
mips           randconfig-r2103-20261215    clang-24   cocci
mips           randconfig-r2104-20261216    gcc-12     cocci
mips           randconfig-r2104-20261216    gcc-8.5.0  cocci
mips           randconfig-r2107-20261216    gcc-11.5.0 cocci
mips           randconfig-r2108-20261216    gcc-13.5.0 cocci
mips           randconfig-r2109-20261215    gcc-8.5.0  cocci
mips           randconfig-r2109-20261215    gcc-9.5.0  cocci
mips           randconfig-r2302-20261215    clang-21   sparse
mips           randconfig-r2302-20261215    gcc-13     sparse
mips           randconfig-r2304-20261216    gcc-8.5.0  sparse
mips           randconfig-r2307-20261215    gcc-16.2.0 sparse
mips           randconfig-r2307-20261216    gcc-14.4.0 sparse
mips           randconfig-r2309-20261216    gcc-14.4.0 sparse
mips           randconfig-r2311-20261215    clang-23   sparse
mips           randconfig-r2311-20261215    gcc-8.5.0  sparse
mips                  rbtx49xx_defconfig    gcc-16.2.0
mips                      rs90_defconfig    gcc-16.2.0
nios2                       alldefconfig    clang-21
nios2                          defconfig    clang-22
nios2           randconfig-2000-20261215    gcc-9.5.0
nios2           randconfig-2000-20261216    gcc-10.5.0
nios2           randconfig-2001-20261215    gcc-9.5.0
nios2           randconfig-2001-20261216    gcc-10.5.0
nios2           randconfig-2002-20261215    clang-17
nios2           randconfig-2002-20261216    clang-24
nios2           randconfig-2003-20261215    clang-17
nios2           randconfig-2003-20261216    clang-24
nios2           randconfig-2200-20261215    gcc-9.5.0  smatch
nios2           randconfig-2200-20261216    gcc-8.5.0  smatch
nios2           randconfig-2200-20261217    gcc-8.5.0  smatch
nios2          randconfig-r2104-20261215    clang-17   cocci
nios2          randconfig-r2106-20261215    gcc-15.3.0 cocci
nios2          randconfig-r2109-20261216    gcc-11.5.0 cocci
nios2          randconfig-r2303-20261215    gcc-12.5.0 sparse
nios2          randconfig-r2305-20261216    clang-22   sparse
nios2          randconfig-r2307-20261215    gcc-16.2.0 sparse
openrisc              de0_nano_defconfig    gcc-16.2.0
openrisc    de0_nano_multicore_defconfig    clang-24
openrisc    de0_nano_multicore_defconfig    gcc-16.2.0
openrisc                       defconfig    gcc-16.2.0
openrisc        randconfig-2000-20261215    gcc-8.5.0
openrisc        randconfig-2000-20261216    clang-24
openrisc        randconfig-2001-20261215    gcc-8.5.0
openrisc        randconfig-2001-20261216    clang-24
openrisc        randconfig-2002-20261215    gcc-8.5.0
openrisc        randconfig-2002-20261216    clang-24
openrisc        randconfig-2200-20261215    gcc-9.5.0  smatch
openrisc        randconfig-2200-20261216    gcc-16.2.0 smatch
openrisc        randconfig-2200-20261217    gcc-15.3.0 smatch
openrisc       randconfig-r2100-20261216    gcc-16.2.0 cocci
openrisc       randconfig-r2101-20261215    clang-17   cocci
openrisc       randconfig-r2105-20261215    clang-17   cocci
openrisc       randconfig-r2105-20261216    gcc-16.2.0 cocci
openrisc       randconfig-r2106-20261215    gcc-10.5.0 cocci
openrisc       randconfig-r2110-20261215    gcc-10.5.0 cocci
openrisc       randconfig-r2110-20261216    clang-19   cocci
openrisc       randconfig-r2300-20261215    gcc-14.4.0 sparse
openrisc       randconfig-r2301-20261215    gcc-13.5.0 sparse
openrisc       randconfig-r2301-20261216    gcc-13.5.0 sparse
openrisc       randconfig-r2302-20261215    gcc-16.2.0 sparse
openrisc       randconfig-r2307-20261216    gcc-8.5.0  sparse
openrisc       randconfig-r2309-20261216    gcc-8.5.0  sparse
parisc                         defconfig    gcc-16.2.0
parisc          randconfig-2000-20261215    gcc-9.5.0
parisc          randconfig-2000-20261216    gcc-10.5.0
parisc          randconfig-2001-20261215    gcc-9.5.0
parisc          randconfig-2001-20261216    gcc-10.5.0
parisc          randconfig-2002-20261215    gcc-10.5.0
parisc          randconfig-2002-20261216    gcc-13.5.0
parisc          randconfig-2003-20261215    gcc-10.5.0
parisc          randconfig-2003-20261216    gcc-13.5.0
parisc          randconfig-2200-20261215    gcc-11.5.0 smatch
parisc          randconfig-2200-20261216    gcc-8.5.0  smatch
parisc          randconfig-2200-20261217    gcc-13.5.0 smatch
parisc         randconfig-r2100-20261216    gcc-13.5.0 cocci
parisc         randconfig-r2101-20261215    gcc-13     cocci
parisc         randconfig-r2103-20261216    gcc-8.5.0  cocci
parisc         randconfig-r2105-20261216    gcc-12     cocci
parisc         randconfig-r2108-20261216    gcc-10.5.0 cocci
parisc         randconfig-r2109-20261216    gcc-8.5.0  cocci
parisc         randconfig-r2110-20261216    gcc-13.5.0 cocci
parisc         randconfig-r2111-20261215    gcc-15.3.0 cocci
parisc         randconfig-r2111-20261215    gcc-9.5.0  cocci
parisc         randconfig-r2300-20261216    gcc-11.5.0 sparse
parisc         randconfig-r2303-20261216    clang-24   sparse
parisc         randconfig-r2304-20261215    clang-21   sparse
parisc         randconfig-r2304-20261216    clang-22   sparse
parisc         randconfig-r2305-20261215    gcc-14.4.0 sparse
parisc         randconfig-r2306-20261216    gcc-14.4.0 sparse
parisc         randconfig-r2307-20261215    gcc-8.5.0  sparse
parisc         randconfig-r2308-20261216    gcc-15.3.0 sparse
parisc         randconfig-r2311-20261215    gcc-16.2.0 sparse
parisc64                       defconfig    clang-22
powerpc                 arches_defconfig    gcc-16.2.0
powerpc              bluestone_defconfig    clang-21
powerpc                  ebony_defconfig    clang-22
powerpc                 ep88xc_defconfig    clang-24
powerpc                 ep88xc_defconfig    gcc-16.2.0
powerpc                   fsp2_defconfig    gcc-16.2.0
powerpc               gamecube_defconfig    gcc-16.2.0
powerpc                   icon_defconfig    gcc-16.2.0
powerpc             iss476-smp_defconfig    gcc-16.2.0
powerpc                ksi8560_defconfig    gcc-16.2.0
powerpc              lite5200b_defconfig    clang-17
powerpc              lite5200b_defconfig    gcc-16.2.0
powerpc              microwatt_defconfig    gcc-16.2.0
powerpc                mpc5200_defconfig    gcc-16.2.0
powerpc            mpc8315_rdb_defconfig    gcc-16.2.0
powerpc            mpc836x_rdk_defconfig    clang-24
powerpc            mpc837x_rdb_defconfig    clang-24
powerpc             mpc885_ads_defconfig    clang-24
powerpc             mpc885_ads_defconfig    gcc-16.2.0
powerpc                 pcm030_defconfig    clang-24
powerpc                powernv_defconfig    gcc-16.2.0
powerpc                ppa8548_defconfig    gcc-16.2.0
powerpc                 ppc44x_defconfig    gcc-16.2.0
powerpc                 ppc6xx_defconfig    gcc-16.2.0
powerpc                    ps3_defconfig    gcc-16.2.0
powerpc         randconfig-2000-20261215    clang-23
powerpc         randconfig-2000-20261216    gcc-11.5.0
powerpc         randconfig-2001-20261215    clang-23
powerpc         randconfig-2001-20261216    gcc-11.5.0
powerpc         randconfig-2002-20261215    clang-23
powerpc         randconfig-2002-20261216    gcc-11.5.0
powerpc         randconfig-2003-20261215    gcc-10.5.0
powerpc         randconfig-2003-20261216    gcc-13.5.0
powerpc         randconfig-2004-20261215    gcc-10.5.0
powerpc         randconfig-2004-20261216    gcc-13.5.0
powerpc         randconfig-2200-20261215    gcc-12.5.0 smatch
powerpc         randconfig-2200-20261216    clang-24   smatch
powerpc        randconfig-r2100-20261215    clang-17   cocci
powerpc        randconfig-r2101-20261216    gcc-16.2.0 cocci
powerpc        randconfig-r2102-20261216    gcc-13.5.0 cocci
powerpc        randconfig-r2104-20261216    clang-20   cocci
powerpc        randconfig-r2104-20261216    gcc-16.2.0 cocci
powerpc        randconfig-r2105-20261216    gcc-13.5.0 cocci
powerpc        randconfig-r2106-20261216    gcc-10.5.0 cocci
powerpc        randconfig-r2108-20261216    clang-18   cocci
powerpc        randconfig-r2108-20261216    clang-24   cocci
powerpc        randconfig-r2300-20261215    clang-21   sparse
powerpc        randconfig-r2305-20261216    gcc-11.5.0 sparse
powerpc        randconfig-r2307-20261216    gcc-15.3.0 sparse
powerpc        randconfig-r2308-20261215    gcc-15.3.0 sparse
powerpc        randconfig-r2310-20261216    gcc-8.5.0  sparse
powerpc                sequoia_defconfig    gcc-16.2.0
powerpc             storcenter_defconfig    clang-24
powerpc                taishan_defconfig    gcc-16.2.0
powerpc                tqm5200_defconfig    gcc-16.2.0
powerpc            xes_mpc85xx_defconfig    clang-24
powerpc64                   alldefconfig    clang-24
powerpc64       randconfig-2000-20261215    clang-23
powerpc64       randconfig-2000-20261216    gcc-11.5.0
powerpc64       randconfig-2001-20261215    clang-23
powerpc64       randconfig-2001-20261216    gcc-11.5.0
powerpc64       randconfig-2002-20261215    clang-23
powerpc64       randconfig-2002-20261216    gcc-11.5.0
powerpc64       randconfig-2003-20261215    gcc-10.5.0
powerpc64       randconfig-2003-20261216    gcc-13.5.0
powerpc64       randconfig-2004-20261215    gcc-10.5.0
powerpc64       randconfig-2004-20261216    gcc-13.5.0
powerpc64       randconfig-2200-20261215    clang-17   smatch
powerpc64       randconfig-2200-20261216    gcc-8.5.0  smatch
powerpc64      randconfig-r2102-20261216    gcc-10.5.0 cocci
powerpc64      randconfig-r2102-20261216    gcc-12     cocci
powerpc64      randconfig-r2103-20261215    gcc-13     cocci
powerpc64      randconfig-r2107-20261215    clang-21   cocci
powerpc64      randconfig-r2302-20261216    gcc-8.5.0  sparse
powerpc64      randconfig-r2303-20261215    clang-21   sparse
powerpc64      randconfig-r2306-20261215    clang-24   sparse
powerpc64      randconfig-r2306-20261216    gcc-15.3.0 sparse
powerpc64      randconfig-r2309-20261216    gcc-15.3.0 sparse
riscv                       alldefconfig    clang-22
riscv                          defconfig    gcc-16.2.0
riscv           randconfig-2000-20261215    clang-24
riscv           randconfig-2000-20261216    gcc-15.3.0
riscv           randconfig-2000-20261217    gcc-8.5.0
riscv           randconfig-2001-20261215    clang-24
riscv           randconfig-2001-20261216    gcc-15.3.0
riscv           randconfig-2001-20261217    gcc-8.5.0
riscv           randconfig-2002-20261215    clang-24
riscv           randconfig-2002-20261216    gcc-15.3.0
riscv           randconfig-2002-20261217    gcc-8.5.0
riscv           randconfig-2003-20261215    clang-24
riscv           randconfig-2003-20261216    gcc-15.3.0
riscv           randconfig-2003-20261217    gcc-8.5.0
riscv           randconfig-2004-20261215    clang-24
riscv           randconfig-2004-20261216    gcc-15.3.0
riscv           randconfig-2004-20261217    gcc-8.5.0
riscv           randconfig-2005-20261215    clang-24
riscv           randconfig-2005-20261216    gcc-15.3.0
riscv           randconfig-2005-20261217    gcc-8.5.0
riscv           randconfig-2006-20261215    gcc-8.5.0
riscv           randconfig-2006-20261216    gcc-8.5.0
riscv           randconfig-2007-20261215    gcc-8.5.0
riscv           randconfig-2007-20261216    gcc-8.5.0
riscv           randconfig-2200-20261215    gcc-12.5.0 smatch
riscv           randconfig-2200-20261216    gcc-8.5.0  smatch
riscv          randconfig-r2100-20261215    clang-19   cocci
riscv          randconfig-r2102-20261216    gcc-8.5.0  cocci
riscv          randconfig-r2104-20261215    clang-19   cocci
riscv          randconfig-r2105-20261215    clang-17   cocci
riscv          randconfig-r2107-20261215    clang-24   cocci
riscv          randconfig-r2107-20261216    gcc-9.5.0  cocci
riscv          randconfig-r2108-20261215    clang-24   cocci
riscv          randconfig-r2108-20261216    clang-19   cocci
riscv          randconfig-r2302-20261215    gcc-12.5.0 sparse
riscv          randconfig-r2303-20261215    gcc-14.4.0 sparse
riscv          randconfig-r2305-20261216    clang-24   sparse
s390                           defconfig    gcc-16.2.0
s390            randconfig-2000-20261215    gcc-10.5.0
s390            randconfig-2000-20261216    clang-20
s390            randconfig-2000-20261217    gcc-8.5.0
s390            randconfig-2001-20261215    gcc-10.5.0
s390            randconfig-2001-20261216    clang-20
s390            randconfig-2001-20261217    gcc-8.5.0
s390            randconfig-2002-20261215    gcc-10.5.0
s390            randconfig-2002-20261216    clang-20
s390            randconfig-2002-20261217    gcc-8.5.0
s390            randconfig-2003-20261215    gcc-10.5.0
s390            randconfig-2003-20261216    clang-20
s390            randconfig-2003-20261217    gcc-8.5.0
s390            randconfig-2004-20261215    gcc-10.5.0
s390            randconfig-2004-20261216    clang-20
s390            randconfig-2004-20261217    gcc-8.5.0
s390            randconfig-2005-20261215    gcc-10.5.0
s390            randconfig-2005-20261216    clang-20
s390            randconfig-2005-20261217    gcc-8.5.0
s390            randconfig-2006-20261215    gcc-8.5.0
s390            randconfig-2006-20261216    gcc-8.5.0
s390            randconfig-2007-20261215    gcc-8.5.0
s390            randconfig-2007-20261216    gcc-8.5.0
s390            randconfig-2200-20261215    gcc-8.5.0  smatch
s390            randconfig-2200-20261216    gcc-11.5.0 smatch
s390           randconfig-r2100-20261216    clang-20   cocci
s390           randconfig-r2102-20261215    clang-24   cocci
s390           randconfig-r2109-20261216    gcc-13.5.0 cocci
s390           randconfig-r2111-20261215    gcc-10.5.0 cocci
s390           randconfig-r2111-20261215    gcc-8.5.0  cocci
s390           randconfig-r2300-20261216    gcc-8.5.0  sparse
s390           randconfig-r2301-20261215    gcc-14.4.0 sparse
sh                             defconfig    gcc-14
sh                     landisk_defconfig    clang-24
sh                     lboxre2_defconfig    gcc-16.2.0
sh                       migor_defconfig    clang-21
sh              randconfig-2000-20261215    gcc-15.3.0
sh              randconfig-2000-20261216    gcc-16.2.0
sh              randconfig-2001-20261215    gcc-15.3.0
sh              randconfig-2001-20261216    gcc-16.2.0
sh              randconfig-2002-20261215    gcc-15.3.0
sh              randconfig-2002-20261216    gcc-16.2.0
sh              randconfig-2003-20261215    gcc-15.3.0
sh              randconfig-2003-20261216    gcc-16.2.0
sh              randconfig-2004-20261215    gcc-15.3.0
sh              randconfig-2004-20261216    gcc-16.2.0
sh              randconfig-2005-20261215    gcc-15.3.0
sh              randconfig-2005-20261216    gcc-16.2.0
sh              randconfig-2006-20261215    gcc-8.5.0
sh              randconfig-2006-20261216    gcc-8.5.0
sh              randconfig-2007-20261215    gcc-8.5.0
sh              randconfig-2007-20261216    gcc-8.5.0
sh              randconfig-2200-20261215    gcc-13.5.0 smatch
sh              randconfig-2200-20261216    gcc-10.5.0 smatch
sh             randconfig-r2101-20261216    gcc-12     cocci
sh             randconfig-r2105-20261216    gcc-12     cocci
sh             randconfig-r2108-20261216    gcc-11.5.0 cocci
sh             randconfig-r2110-20261216    clang-18   cocci
sh             randconfig-r2300-20261216    gcc-8.5.0  sparse
sh             randconfig-r2301-20261215    clang-23   sparse
sh             randconfig-r2301-20261215    gcc-13     sparse
sh             randconfig-r2301-20261215    gcc-16.2.0 sparse
sh             randconfig-r2304-20261215    clang-23   sparse
sh             randconfig-r2305-20261215    gcc-16.2.0 sparse
sh             randconfig-r2309-20261216    gcc-16.2.0 sparse
sh                     rsk7203_defconfig    gcc-16.2.0
sh                      se7722_defconfig    gcc-16.2.0
sh                        shx3_defconfig    gcc-16.2.0
sh                       titan_defconfig    clang-24
sparc                       alldefconfig    gcc-16.2.0
sparc                          defconfig    gcc-16.2.0
sparc           randconfig-2000-20261215    clang-21
sparc           randconfig-2000-20261216    clang-24
sparc           randconfig-2001-20261215    clang-21
sparc           randconfig-2001-20261216    clang-24
sparc           randconfig-2002-20261215    gcc-14
sparc           randconfig-2002-20261216    clang-24
sparc           randconfig-2002-20261217    gcc-14
sparc           randconfig-2003-20261215    gcc-14
sparc           randconfig-2003-20261216    clang-24
sparc           randconfig-2003-20261217    gcc-14
sparc           randconfig-2200-20261215    gcc-8.5.0  smatch
sparc           randconfig-2200-20261216    gcc-16.2.0 smatch
sparc          randconfig-r2100-20261215    clang-17   cocci
sparc          randconfig-r2102-20261216    clang-20   cocci
sparc          randconfig-r2102-20261216    gcc-13.5.0 cocci
sparc          randconfig-r2106-20261215    clang-24   cocci
sparc          randconfig-r2106-20261216    gcc-8.5.0  cocci
sparc          randconfig-r2108-20261216    gcc-8.5.0  cocci
sparc          randconfig-r2109-20261215    clang-21   cocci
sparc          randconfig-r2109-20261215    clang-24   cocci
sparc          randconfig-r2110-20261215    clang-24   cocci
sparc          randconfig-r2302-20261216    gcc-13.5.0 sparse
sparc          randconfig-r2306-20261216    gcc-15.3.0 sparse
sparc          randconfig-r2308-20261216    gcc-14.4.0 sparse
sparc          randconfig-r2309-20261216    gcc-15.3.0 sparse
sparc          randconfig-r2310-20261216    gcc-15.3.0 sparse
sparc          randconfig-r2311-20261216    gcc-15.3.0 sparse
sparc64                        defconfig    gcc-14
sparc64         randconfig-2000-20261215    clang-21
sparc64         randconfig-2000-20261216    clang-24
sparc64         randconfig-2001-20261215    clang-21
sparc64         randconfig-2001-20261216    clang-24
sparc64         randconfig-2002-20261215    gcc-14
sparc64         randconfig-2002-20261216    clang-24
sparc64         randconfig-2002-20261217    gcc-14
sparc64         randconfig-2003-20261215    gcc-14
sparc64         randconfig-2003-20261216    clang-24
sparc64         randconfig-2003-20261217    gcc-14
sparc64         randconfig-2200-20261215    gcc-16.2.0 smatch
sparc64         randconfig-2200-20261216    gcc-15.3.0 smatch
sparc64        randconfig-r2102-20261215    gcc-13     cocci
sparc64        randconfig-r2106-20261215    clang-21   cocci
sparc64        randconfig-r2107-20261215    gcc-15.3.0 cocci
sparc64        randconfig-r2107-20261216    clang-24   cocci
sparc64        randconfig-r2110-20261215    gcc-9.5.0  cocci
sparc64        randconfig-r2110-20261216    gcc-8.5.0  cocci
sparc64        randconfig-r2111-20261216    gcc-10.5.0 cocci
sparc64        randconfig-r2304-20261215    gcc-12.5.0 sparse
sparc64        randconfig-r2304-20261216    clang-24   sparse
sparc64        randconfig-r2305-20261216    clang-24   sparse
sparc64        randconfig-r2310-20261215    gcc-15.3.0 sparse
sparc64        randconfig-r2310-20261215    gcc-16.2.0 sparse
um                             defconfig    gcc-14
um                        i386_defconfig    gcc-14
um                        i386_defconfig    gcc-16.2.0
um              randconfig-2000-20261215    clang-21
um              randconfig-2000-20261216    clang-24
um              randconfig-2001-20261215    clang-21
um              randconfig-2001-20261216    clang-24
um              randconfig-2002-20261215    gcc-14
um              randconfig-2002-20261216    clang-24
um              randconfig-2002-20261217    gcc-14
um              randconfig-2003-20261215    gcc-14
um              randconfig-2003-20261216    clang-24
um              randconfig-2003-20261217    gcc-14
um              randconfig-2200-20261215    gcc-14     smatch
um              randconfig-2200-20261216    clang-24   smatch
um              randconfig-2200-20261217    gcc-14     smatch
um             randconfig-r2103-20261216    gcc-13.5.0 cocci
um             randconfig-r2104-20261215    gcc-16.2.0 cocci
um             randconfig-r2104-20261216    gcc-13.5.0 cocci
um             randconfig-r2105-20261215    gcc-13     cocci
um             randconfig-r2105-20261216    clang-20   cocci
um             randconfig-r2107-20261216    clang-18   cocci
um             randconfig-r2107-20261216    gcc-10.5.0 cocci
um             randconfig-r2107-20261216    gcc-8.5.0  cocci
um             randconfig-r2108-20261215    clang-19   cocci
um             randconfig-r2109-20261216    clang-18   cocci
um             randconfig-r2111-20261216    clang-18   cocci
um             randconfig-r2302-20261216    clang-22   sparse
um             randconfig-r2302-20261216    gcc-11.5.0 sparse
um             randconfig-r2304-20261216    clang-24   sparse
um             randconfig-r2305-20261215    clang-21   sparse
um             randconfig-r2306-20261216    gcc-15.3.0 sparse
um             randconfig-r2308-20261215    clang-23   sparse
um                      x86_64_defconfig    clang-24
um                      x86_64_defconfig    gcc-14
um                      x86_64_defconfig    gcc-16.2.0
x86_64                         defconfig    gcc-14
x86_64                             kexec    clang-23
x86_64          randconfig-2000-20261215    gcc-14
x86_64          randconfig-2000-20261216    gcc-14
x86_64          randconfig-2001-20261215    gcc-14
x86_64          randconfig-2001-20261216    gcc-14
x86_64          randconfig-2002-20261215    gcc-14
x86_64          randconfig-2002-20261216    gcc-14
x86_64          randconfig-2003-20261215    gcc-14
x86_64          randconfig-2003-20261216    gcc-14
x86_64          randconfig-2004-20261215    gcc-14
x86_64          randconfig-2004-20261216    gcc-14
x86_64          randconfig-2005-20261215    gcc-14
x86_64          randconfig-2005-20261216    gcc-14
x86_64          randconfig-2006-20261215    gcc-14
x86_64          randconfig-2006-20261216    clang-23
x86_64          randconfig-2006-20261216    gcc-14
x86_64          randconfig-2007-20261215    gcc-14
x86_64          randconfig-2007-20261216    clang-23
x86_64          randconfig-2008-20261215    gcc-14
x86_64          randconfig-2008-20261216    clang-23
x86_64          randconfig-2008-20261216    gcc-12
x86_64          randconfig-2009-20261215    gcc-14
x86_64          randconfig-2009-20261216    clang-23
x86_64          randconfig-2009-20261216    gcc-14
x86_64          randconfig-2010-20261215    gcc-14
x86_64          randconfig-2010-20261216    clang-23
x86_64          randconfig-2011-20261215    gcc-14
x86_64          randconfig-2011-20261216    clang-23
x86_64          randconfig-2011-20261216    gcc-14
x86_64          randconfig-2100-20261215    gcc-14     cocci
x86_64          randconfig-2100-20261216    gcc-13     cocci
x86_64          randconfig-2101-20261215    gcc-14     cocci
x86_64          randconfig-2101-20261216    gcc-13     cocci
x86_64          randconfig-2102-20261215    gcc-14     cocci
x86_64          randconfig-2102-20261216    gcc-13     cocci
x86_64          randconfig-2103-20261215    gcc-14     cocci
x86_64          randconfig-2103-20261216    gcc-13     cocci
x86_64          randconfig-2104-20261215    gcc-14     cocci
x86_64          randconfig-2104-20261216    gcc-13     cocci
x86_64          randconfig-2105-20261215    gcc-14     cocci
x86_64          randconfig-2105-20261216    gcc-13     cocci
x86_64          randconfig-2200-20261215    clang-23   smatch
x86_64          randconfig-2200-20261216    clang-23   smatch
x86_64          randconfig-2300-20261215    clang-23   sparse
x86_64          randconfig-2300-20261216    gcc-14     sparse
x86_64          randconfig-2301-20261215    clang-23   sparse
x86_64          randconfig-2301-20261216    gcc-14     sparse
x86_64          randconfig-2302-20261215    clang-23   sparse
x86_64          randconfig-2302-20261216    gcc-14     sparse
x86_64         randconfig-r2102-20261216    gcc-16.2.0 cocci
x86_64         randconfig-r2103-20261215    gcc-16.2.0 cocci
x86_64         randconfig-r2104-20261215    clang-17   cocci
x86_64         randconfig-r2105-20261215    clang-19   cocci
x86_64         randconfig-r2105-20261216    gcc-13.5.0 cocci
x86_64         randconfig-r2109-20261216    clang-19   cocci
x86_64         randconfig-r2301-20261216    clang-24   sparse
x86_64         randconfig-r2302-20261215    clang-23   sparse
x86_64         randconfig-r2302-20261216    gcc-8.5.0  sparse
x86_64         randconfig-r2304-20261215    gcc-13     sparse
x86_64         randconfig-r2304-20261215    gcc-16.2.0 sparse
x86_64         randconfig-r2305-20261216    gcc-8.5.0  sparse
x86_64         randconfig-r2308-20261216    gcc-16.2.0 sparse
x86_64         randconfig-r2310-20261216    gcc-15.3.0 sparse
x86_64         randconfig-r2311-20261215    gcc-15.3.0 sparse
x86_64                          rhel-9.4    clang-23
x86_64                      rhel-9.4-bpf    clang-23
x86_64                     rhel-9.4-func    clang-23
x86_64               rhel-9.4-kselftests    clang-23
x86_64                    rhel-9.4-kunit    clang-23
x86_64                      rhel-9.4-ltp    clang-23
x86_64                     rhel-9.4-rust    clang-23
xtensa             cadence_csp_defconfig    clang-22
xtensa             cadence_csp_defconfig    clang-24
xtensa                  common_defconfig    gcc-16.2.0
xtensa          randconfig-2000-20261215    gcc-15.3.0
xtensa          randconfig-2000-20261216    gcc-12.5.0
xtensa          randconfig-2001-20261215    gcc-15.3.0
xtensa          randconfig-2001-20261216    gcc-12.5.0
xtensa          randconfig-2002-20261215    gcc-14
xtensa          randconfig-2002-20261216    clang-24
xtensa          randconfig-2002-20261217    gcc-14
xtensa          randconfig-2003-20261215    gcc-14
xtensa          randconfig-2003-20261216    clang-24
xtensa          randconfig-2003-20261217    gcc-14
xtensa          randconfig-2200-20261215    gcc-11.5.0 smatch
xtensa          randconfig-2200-20261216    gcc-16.2.0 smatch
xtensa         randconfig-r2100-20261215    gcc-13     cocci
xtensa         randconfig-r2101-20261216    gcc-10.5.0 cocci
xtensa         randconfig-r2104-20261215    clang-24   cocci
xtensa         randconfig-r2104-20261216    gcc-12     cocci
xtensa         randconfig-r2105-20261216    gcc-10.5.0 cocci
xtensa         randconfig-r2108-20261215    gcc-10.5.0 cocci
xtensa         randconfig-r2110-20261215    gcc-15.3.0 cocci
xtensa         randconfig-r2111-20261216    gcc-8.5.0  cocci
xtensa         randconfig-r2300-20261215    clang-23   sparse
xtensa         randconfig-r2305-20261215    gcc-12.5.0 sparse
xtensa         randconfig-r2305-20261215    gcc-13.5.0 sparse
xtensa         randconfig-r2307-20261215    clang-24   sparse
xtensa         randconfig-r2307-20261215    gcc-15.3.0 sparse
xtensa         randconfig-r2308-20261215    gcc-8.5.0  sparse
xtensa         randconfig-r2308-20261216    gcc-8.5.0  sparse
xtensa         randconfig-r2311-20261215    gcc-16.2.0 sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

