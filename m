Received: from mail-pg1-f196.google.com (mail-pg1-f196.google.com [209.85.215.196])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7654E30E843
	for <criu@lists.linux.dev>; Mon,  9 Feb 2026 21:22:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=209.85.215.196
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1770672160; cv=none; b=Y0f0OrmvcGAh4m2B0PV7hycPZ96FqHtada1S2pA+1Zm7hhNke6e0kzDPjI/GHNKC0zq55wDMe1Q1HhJB3IluhRd9x1+RQnC1ZbEDOVSECYyU6aQ28UJdETYmDBZHSBWLU+Vm7+o2MJNRQ5YwwIllf3lxNuV+pBSGDbiHPW7mEYQ=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1770672160; c=relaxed/simple;
	bh=6hCf3Jh7K/PGBb/2woH4QWZ5M09YdaKSAxDhwGPtSF4=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=fdmXj6lhfYoTpfL4PfjjToXBPiegLpob2Yg5xV3/ThlMqXH10veG7jioX7/S6mRkuy8vopPvOgmsiFM2wETv6CkA4r4/yzKgNxFZkIXmgOICs3ad2N/uWAvgBxbEA7v2rz6p4vB7G/4+6970LB7K3ZtUEDdTwgpRHLpTBnoy9UI=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=PednAjKX; arc=none smtp.client-ip=209.85.215.196
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="PednAjKX"
Received: by mail-pg1-f196.google.com with SMTP id 41be03b00d2f7-c551edc745eso68325a12.2
        for <criu@lists.linux.dev>; Mon, 09 Feb 2026 13:22:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20230601; t=1770672159; x=1771276959; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to;
        bh=dSr16urW7sZdRHTMQrPcIuzpWLm+7n7bzNhLG935N98=;
        b=PednAjKXUyiRY01NUaCxZEhA+e+tDXGQ+RX29te/dY4HobNn8LUm7Kj7x2nmeiFNzX
         FmaQ9RAPgZVDjwTxRitwungZwRkB2MchOZ4ohZ3rNmsq7LHh73Pa9QPnLf9ssyL3t7BC
         y6kzcrJaznXfj3eoi4aqBpMHuPSVX3L1i3gyxOIz+xwX2oPSjBRxLDj5WFvgP5i9mmUQ
         z+vD7l3Y81CkRjiVKp2Bz8+KM+lMGMaMw1uKsz6CBrF/rLa+0ebCIFZN3Nx716YGePxG
         HVaKQ7nNPQyFgfK+qDmDQwr71ki7qVcxA9Ovgh7k8c6Joq9Lm1rA3LY4+GcnIcYPOae2
         BcdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20230601; t=1770672159; x=1771276959;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to;
        bh=dSr16urW7sZdRHTMQrPcIuzpWLm+7n7bzNhLG935N98=;
        b=qqxWr915Rjyl1GboCJdTMXKsSAwLhL0YQIkl2bVGhoxNy4EpIl7w1Gf4DfWBKWCnZH
         PCiH9g9+URr09Q4vf/XYH1QfODBg66MDNi0tsNW1EehmE8B8iP4G84slcuZ32TGky39k
         ng4qTRbbKY4OokILu8eSb6aLP/IjtOH4SaUIZnowsSdU/hp+dC1P/ZR8kTHBuq3OW8rN
         KoNxf5dFh8byRuekxpQdybOohHC7P7Ns8HbiRcr/knZd5sXRdsuFxGPu9fVS6/oIepxw
         xAWJhBvlAhaQP00XrQkOi1uQ0eWiINHCzQ/v9narMa4jzGI0RSZGlbQNg5csxYrtmX5j
         5dKA==
X-Forwarded-Encrypted: i=1; AJvYcCWZ8o7256OiLy0tzSES2Leo3CzuO4JUL+evViEqnAQjMSxh25A3Z7F4m3y52qUtf+10lbxE@lists.linux.dev
X-Gm-Message-State: AOJu0YxUYQB+5iDaIJpy61P52M8W9DZ5XzC+7+PRH30b8z//AF+KxcTZ
	VErbA8PH8bN++qJ1mOxL14PhiQ/KP67QDzm3DS61y1lrJD12PxLJ+U0/
X-Gm-Gg: AZuq6aIlfPtlZioX8WHNS6pG5Hx6PWOHfl8jXzcqiA/N7ZB/WSTWNVzPg59hQCyrkZ+
	4l+44IE0t1a67PlOgha0Rh53q1/Rv37neDyBKIfhdNLXDnHeQM8GUfTU/9Z6oWt7pPYm66Tbm5P
	WAK5O5t8BqamZytos2Svzf+HaQ3rOEyc5y7nbxXUKCErZfgDhjjCyBvT8SeHwlml0r1E6ZYAdmr
	fJkMH+ZdX1cpsimCxcBsBomfeVVD6AQS73EPo5RoBiu+7fx8uUS3SHrIjBM+h7DLxormD8A+22a
	J9vPWKkGfxudtc/WZ38p4unQ8A11m4382hiXYUr35HHCn39xvkfceNuxqMotHwwbwzvfvxV/ubw
	pxlda5ebgOUJrOGP+v3KkfSCUsWKErFnXtjd77zqM7o+/i/VQ1myjnV8ValEZg6S1klhLT8ixL+
	WxoChuGTl/ZncDKdH89SmWsqylNu86Nun/E3OiozT9+kk=
X-Received: by 2002:a17:902:fc86:b0:2a0:e532:242e with SMTP id d9443c01a7336-2a951607ae3mr122088855ad.11.1770672158693;
        Mon, 09 Feb 2026 13:22:38 -0800 (PST)
Received: from fedora ([2405:201:3017:184:52f5:ed80:f874:1efc])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2a9521f8a50sm121346305ad.80.2026.02.09.13.22.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 09 Feb 2026 13:22:38 -0800 (PST)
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
Subject: [PATCH v1 08/10] man/man2/statmount.2: Document STATMOUNT_SUPPORTED_MASK
Date: Tue, 10 Feb 2026 02:47:41 +0530
Message-ID: <8e4837fd0c7d5869a430b7567ce8d6f090cc7a3c.1770671863.git.b.sachdev1904@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1770671863.git.b.sachdev1904@gmail.com>
References: <cover.1770671863.git.b.sachdev1904@gmail.com>
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Document STATMOUNT_SUPPORTED_MASK flag and the corresponding field
introduced by it. It is used to determine the flags supported by the
current kernel. The text is based on this commit message [1].

Link [1]:
<https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?id=8f6116b5b77b0536d2ad7482ee42bfe58b8fac01>

Signed-off-by: Bhavik Sachdev <b.sachdev1904@gmail.com>
---
 man/man2/statmount.2 | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/man/man2/statmount.2 b/man/man2/statmount.2
index 4da55eb38..0b906a334 100644
--- a/man/man2/statmount.2
+++ b/man/man2/statmount.2
@@ -60,6 +60,7 @@ .SH SYNOPSIS
 .B "    __u32  mnt_uidmap;"
 .B "    __u32  mnt_gidmap_num;"
 .B "    __u32  mnt_gidmap;"
+.B "    __u64  supported_mask;"
 .B "    char   str[];"
 .B };
 .EE
@@ -126,6 +127,7 @@ .SS The mnt_id_req structure
 STATMOUNT_OPT_SEC_ARRAY	/* Want/got opt_sec... */
 STATMOUNT_MNT_UIDMAP	/* Want/got uidmap... */
 STATMOUNT_MNT_GIDMAP	/* Want/got gidmap... */
+STATMOUNT_SUPPORTED_MASK	/* Want/got supported mask flags */
 .TE
 .in
 .P
@@ -333,6 +335,11 @@ .SS The returned information
 .IR smbuf.mnt_gidmap_num .
 The whole range of gid mappings must be resolvable in the caller's user
 namespace.
+.TP
+.I smbuf.supported_mask
+The ORed combination of
+.BI STATMOUNT_ *
+flags supported by the current kernel.
 .SH RETURN VALUE
 On success, zero is returned.
 On error, \-1 is returned, and
-- 
2.53.0

