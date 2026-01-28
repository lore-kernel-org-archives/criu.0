Received: from mail-pl1-f194.google.com (mail-pl1-f194.google.com [209.85.214.194])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63C1F1D5ADE
	for <criu@lists.linux.dev>; Wed, 28 Jan 2026 14:01:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=209.85.214.194
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1769608888; cv=none; b=lrmuEKBBaQAVmAOL8cOKWG0vlWxENKn/u+meoQ+DFHxp0nqaQyesse+ejpzjxuLwW1pGXcO60i6hpGmRq35XGqDOY9517ivt04CZ+pkVFUfmLW0+xaCNrAL3lJi1g2l68MmdrOVZd5GsFnkhVEp4fzPX+CavcbRBUTzGGKcPz0g=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1769608888; c=relaxed/simple;
	bh=sNJusb1hUxA0F552+RRFASfLENYHkPUU0aPkC5KEP8s=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=j2tsABG1YoyCXvlN9YpxE4Ql1dVMTwm/yUz8w5EoK7qEMLDoKq4Mxptv5DYx2p1sQCrVQ2xikyvyeyInMqr5Pl/e23kHiik0MimXHA9cpc5UyJi0cX2uKQRm2fVCT1bbhWysazlf0FbArRhYSk1AW4MvjhsVJDshgnSKrp9k+mQ=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=QiibrHZa; arc=none smtp.client-ip=209.85.214.194
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="QiibrHZa"
Received: by mail-pl1-f194.google.com with SMTP id d9443c01a7336-2a0d67f1877so45305695ad.2
        for <criu@lists.linux.dev>; Wed, 28 Jan 2026 06:01:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20230601; t=1769608887; x=1770213687; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to;
        bh=NtzWiuc9GZlA7GB+9T5how2yhPVj70LVs+Nu7Fe4K4g=;
        b=QiibrHZa97EtTSk8mEYeeHNgBwWz7cbs9GAmx6xORsDvynA6GYxfZ1zN5Y+usafGT1
         YhKunU+bLJHzowbc9BodziBwDIpgWZzWfb9D9aCnTJJKtxsfCKjJljFYM6k8Jjx+2Bs/
         GzR5xs7UIHndT93lnwRxo8kA+yKx8a8av6FGDymgbVtwjVjxAuSfrw9sK75KQnb5URIX
         uB2bh6/tj2DZT/15O41Urtzo7KkjwY1oTEqHla5JQVHBOgJmIuCCMGmBZu5g0mj2NQ7B
         p5nRheH3paR8v+OE7VeQbLti0H4dCBaA+uFV8mmsP8VX4hkiqznX+6Q7Z8H+q91hAUTg
         iUKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20230601; t=1769608887; x=1770213687;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to;
        bh=NtzWiuc9GZlA7GB+9T5how2yhPVj70LVs+Nu7Fe4K4g=;
        b=PvV0+tMdp/anpxjmyrveh4GdKvdRFdq1KOQ832/590jj80zt0D5S/Dlrsny6Ldm5wL
         gIVlQqUPVqRMzWVtT5KCw/xGswxOnPTEaecJBhDBceAJPc3p2Idy/zLqibeB7RJvOiOQ
         527k/02oyUVNik6FUKEtY4MB1XPkvI7jfJwpuWxHrxJgQr1pk3Qr9KszWKHpfg3Dx2aq
         V3+Mt9tqwpsE2HWyE5MBH4A5hlJ9XsrCZDcHGSkH8conAHKjBtK+TD326NodSAGkR0fh
         aVRJPPSu5WQxEVriD/5uPxZ96XsrghL6WJN06zQJ+XVwdBMTNIclksEXLOLiYT1z8Rm2
         n2Xg==
X-Forwarded-Encrypted: i=1; AJvYcCUzvK/gVSfIz2B+uwBDnA5BHKTL8+74ttb67RQlhDnXH+GVFO8dLZsLRu2FoKM2IJQ6xnfW@lists.linux.dev
X-Gm-Message-State: AOJu0YxYz53tN2PWyNfhLoPJSnFKURwo2YvG2ySD6FCiBSu7KXZHBf0C
	Mk8gGHR81fxvccbqdXigRV9MDcjk0+Q/pm7RHgfxP6vQsqqF12H9zff8XcCr9Gq5CDw=
X-Gm-Gg: AZuq6aJsnCTGxyQ2lm8GOIUT1d5nt+hWwaSK3CATE8qSHWPrkYufDlmGTXJFMwgrKUa
	mUpaJWgiL/qxA3yYL82+2eq+IPercSvnegRcLq54D0c6nZnNbboQncOF/Tlx/udDBCIa8EpEbA2
	sGs0xyQyhKlh0/OdKjrH/tRyJJEvY5la8mzZTD9aiRrzperoI4mgoTdhKhze3twzHuZZFPJUZm3
	4rzSEVE4p+ZAP7K+PPgOOLpt/739SoUmLPejN7auw0/jnsjEzKevrFxEX6e4sLQmiCkkqUsdi/4
	8bvob3vOPr5mnzv1zZ8IX3E47N2qT2Gptdb/2CfMC/IMVF0MuXO1rBa8oRbJ7TdoewPkpU/hufR
	imV0NnT7k89ItGzcpSm99/qNG4G8SX87RYk53Jn8zSyFBh/qELJ26SkQOElvbkvtSoeeaZ9PViV
	OFNZiljh9o+ZwuJn/D1UZlPl9Ed2iBFG2uFaswhmw5kP4SFsxRKB+qYg==
X-Received: by 2002:a17:903:4b07:b0:2a0:993b:d72a with SMTP id d9443c01a7336-2a870da13fcmr39586725ad.4.1769608886470;
        Wed, 28 Jan 2026 06:01:26 -0800 (PST)
Received: from fedora ([2405:201:3017:184:6222:99fc:e57b:efec])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2a88b426a64sm24182115ad.45.2026.01.28.06.01.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 28 Jan 2026 06:01:25 -0800 (PST)
From: Bhavik Sachdev <b.sachdev1904@gmail.com>
To: Alejandro Colomar <alx@kernel.org>
Cc: Bhavik Sachdev <b.sachdev1904@gmail.com>,
	linux-man@vger.kernel.org,
	criu@lists.linux.dev,
	Andrei Vagin <avagin@gmail.com>,
	Pavel Tikhomirov <ptikhomirov@virtuozzo.com>,
	Jeff Layton <jlayton@kernel.org>,
	Miklos Szeredi <miklos@szeredi.hu>,
	Josef Bacik <josef@toxicpanda.com>,
	Christian Brauner <brauner@kernel.org>
Subject: [RFC PATCH 0/9] man/man2/statmount.2: Document New Features
Date: Wed, 28 Jan 2026 19:27:29 +0530
Message-ID: <cover.1769608658.git.b.sachdev1904@gmail.com>
X-Mailer: git-send-email 2.52.0
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hello Everyone!

This patchset documents all the new features added to statmount() since
the syscall was first introduced.

I did work on the STATMOUNT_BY_FD changes and I have tried my best to
understand rest of the features and document them.

I have cc'ed the authors of all these new features, please let me know
your thoughts.

This patchset is also available on github [1].

Link [1]: https://github.com/bsach64/man-pages/tree/man.2.statmount

Thanks,
bhavik

Bhavik Sachdev (9):
  man/man2/statmount.2: Document req.mnt_ns_id and STATMOUNT_MNT_NS_ID
  man/man2/statmount.2: Document STATMOUNT_MNT_OPTS
  man/man2/statmount.2: Document STATMOUNT_FS_SUBTYPE
  man/man2/statmount.2: Document STATMOUNT_SB_SOURCE
  man/man2/statmount.2: Document STATMOUNT_OPT_ARRAY
  man/man2/statmount.2: Document STATMOUNT_OPT_SEC_ARRAY
  man/man2/statmount.2: Document STATMOUNT_{UIDMAP,GIDMAP}
  man/man2/statmount.2: Document STATMOUNT_SUPPORTED_MASK
  man/man2/statmount.2: Document STATMOUNT_BY_FD

 man/man2/statmount.2 | 156 +++++++++++++++++++++++++++++++++++++++++--
 1 file changed, 152 insertions(+), 4 deletions(-)

-- 
2.52.0

