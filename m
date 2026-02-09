Received: from mail-pl1-f196.google.com (mail-pl1-f196.google.com [209.85.214.196])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 335D430C60D
	for <criu@lists.linux.dev>; Mon,  9 Feb 2026 21:21:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=209.85.214.196
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1770672113; cv=none; b=cv9Mh0Mm9ELo0XZAe/mLsX18R4zGd7BJ+bVSS9fkvHe2qQO7SYGGKx3GrR9oxoOCXNZJaXvMmm2bYBJFB/Ohd9EWpNxlnn44vv5Z8Ezo4BgLJcrvN9jDLjWZNdaJIZi0Oqn0CpcHjXGMfsI/mFvIVFcuqN+/HswmTF3FmDB5i3k=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1770672113; c=relaxed/simple;
	bh=Z9X/6fx1iQr7hXqXcpEp0IJO6CZESduZOnDLz7fhcAk=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=dYZMTd5ckp0gCBHhBqbW5j4PaRwfq9tYEy+cWLoii41PenxFVfr7zZ8g3VjYhPL2YTWROn9Czjlf6ycBKyUOWo/ay7fz8SSMMjXkal/G9bTmHbIqqb01wICt/7ogJL0u8EbztnYf906V2JWVrL5okBnlF+okNxWzDO9WJUeNU28=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=OiJ1pyKi; arc=none smtp.client-ip=209.85.214.196
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="OiJ1pyKi"
Received: by mail-pl1-f196.google.com with SMTP id d9443c01a7336-2aaf59c4f7cso555255ad.1
        for <criu@lists.linux.dev>; Mon, 09 Feb 2026 13:21:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20230601; t=1770672111; x=1771276911; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to;
        bh=sG/qQmoq1CdJJfJtXVsTBW+1id/8+QyYUwM6nNDLPjg=;
        b=OiJ1pyKi9uqM83k8k5hPtr/8a8wEQtDR4fwO6rLvILyYUiQiZ0GDSYgc+/Qy1kYzBr
         yp0r5UVyBgkeEnhpDlZKRMgqndPWaqMslao/CjO1tu8RnrNI9g4GD/Y6Wj2j5mHx1pE6
         NCI+mxdVyoS1v8mKTF9ofqenSy1T8C4OnUQ5/lWLtLOQlYe4TH4vNjH4IzSaTBUqqGCP
         RVIe/ZWunuXYnkXqGkz5mI+jy0mA+ZA4oD+u6Z7xWIeY37dEV1mfr5Lk50Pnj3VysRhD
         d48bPd4whjfwPHzwDMNxAyCZDRSlw8M6sUt2/RXeebBrtH3XbkPAU6vG+bFyge/K0Nhi
         GcVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20230601; t=1770672111; x=1771276911;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to;
        bh=sG/qQmoq1CdJJfJtXVsTBW+1id/8+QyYUwM6nNDLPjg=;
        b=T64j1CZsWA7CxhnM2Qkl4HfyGgLzxC0I2mZMVqpNiiPt/Hn43uGiuPyBTeFVYsyrrD
         Q2Qj4r02UskJfvQQRRsRuUYMveW1DGcxtNT0C+2zOdcMCXrKPi9utDggOVqprdT0jqW6
         jMaA2jk+Up7RlBi72KH7OwXxRGpMP8mCM1+1EfZePc5wbfhNt53jNprvFDZQR6o8yyvC
         FuxYGqJl6ZET0PSrBfsK7+Rl48GaU05c4dnooHB5E5AEeQl+5WnJ27xKXiFWxCJKLvFh
         rfr9IJZv8HKIRZ5XUz2mXQodqXY23ZS4o2rDLxa3H8yvenlFoQa2V5V8JrUCdp1qhCMU
         Dlfw==
X-Forwarded-Encrypted: i=1; AJvYcCX/7lYi8osnNIPpvhScZEO8Hkj1lr/+89jsDcMnVMN12RuwPy4Cfef8pR1QGLZJFDCRaNcz@lists.linux.dev
X-Gm-Message-State: AOJu0Yy3KkVgBEm57yS6qX3n5BwOQHVvp5Zm1eh34/nXoV4RDlAnCT8j
	xmTTtAsnaYVFReM0znjVv7JfOLnWKLMz0zO9hrEo5m+Nf/F+0pIq73F9
X-Gm-Gg: AZuq6aJTMLQbFuVpyXOQQQ88isGU/YMBkpRy0rPHPv8WLRUdFj5PG/MseldOTNo1Ryc
	hQwGfaHSu8Z2MvP0Ht9nSCqXyB8qFyYBAtdLVml8om3wRBIN1ipMjGYwSpx/SKHjwfyVpggdq+2
	tjekphi8JaZ/8AAdXJpiYKmGrl6gRSFXmnzSqZ/kav8JvCkG5DEu0QFu0E3Jfi+EqreZeuHyoGD
	UN06mT3UM5GzAM5PGcoS2E1DQG5rTX7s98trVzlfUdqxg6IR5z8K03dpU7KRORoXLK9JpZIPzqx
	WfaCHdnQdmbSxlAkV4R/7G+KHSwzfHf/Rq6U75wWNVIibigRRz7KtAsLEpC/34mZJJZ0giOP9cf
	wbxs/sZ8HI9kiQu5fOvVgrwOuY8/dXqxueRukIg3BCd8noFNjVBHt+LXGCNgdNPHZjWl71UiiPS
	6ikdUk0Rnd57dn4VRZZV6xuKRnwMVSXXRQUnKOeRzVbdQ=
X-Received: by 2002:a17:902:f611:b0:2aa:d29f:1441 with SMTP id d9443c01a7336-2aad29f16f3mr64402955ad.2.1770672111230;
        Mon, 09 Feb 2026 13:21:51 -0800 (PST)
Received: from fedora ([2405:201:3017:184:52f5:ed80:f874:1efc])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2a9521f8a50sm121346305ad.80.2026.02.09.13.21.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 09 Feb 2026 13:21:50 -0800 (PST)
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
Subject: [PATCH v1 00/10] man/man2/statmount.2: Document New Features
Date: Tue, 10 Feb 2026 02:47:33 +0530
Message-ID: <cover.1770671863.git.b.sachdev1904@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Changes from RFC to v1:

- Document req.mnt_ns_fd as well.
- Fix all lint errors generated by running
`make -R lint-man man/man2/statmount.2`.

Link [1]: https://github.com/bsach64/man-pages/tree/man.2.statmount.v1

Thanks,
bhavik

Bhavik Sachdev (10):
  man/man2/statmount.2: Document req.mnt_ns_id and STATMOUNT_MNT_NS_ID
  man/man2/statmount.2: Document STATMOUNT_MNT_OPTS
  man/man2/statmount.2: Document STATMOUNT_FS_SUBTYPE
  man/man2/statmount.2: Document STATMOUNT_SB_SOURCE
  man/man2/statmount.2: Document STATMOUNT_OPT_ARRAY
  man/man2/statmount.2: Document STATMOUNT_OPT_SEC_ARRAY
  man/man2/statmount.2: Document STATMOUNT_{UIDMAP,GIDMAP}
  man/man2/statmount.2: Document STATMOUNT_SUPPORTED_MASK
  man/man2/statmount.2: Document req.mnt_ns_fd
  man/man2/statmount.2: Document STATMOUNT_BY_FD

 man/man2/statmount.2 | 166 +++++++++++++++++++++++++++++++++++++++++--
 1 file changed, 162 insertions(+), 4 deletions(-)

-- 
2.53.0

